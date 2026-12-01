"""Discovery-only pruning for the pinned native homogeneous local inequality blocks.

Call discover(system) in place of base.discover(system). The returned dual
always has the original row indices. Existing receipt formats work unchanged.
"""
from collections import Counter
from contextlib import contextmanager
from functools import wraps
import time
from unittest.mock import patch

import numpy as np


def forced_columns(rows):
    """Retain original witnesses proving that each forced coordinate is zero."""
    width = rows.shape[1]
    forced = np.zeros(width, dtype=bool)
    pivots = []
    negative = rows < 0
    positive = rows > 0
    while True:
        candidates = np.flatnonzero(~np.any(negative[:, ~forced], axis=1))
        count = len(pivots)
        for i in candidates:
            additions = positive[i] & ~forced
            if additions.any():
                pivots.append(int(i))
                forced |= additions
        if count == len(pivots):
            return forced, pivots


def magnitudes(values):
    # Unsigned magnitudes include abs(INT64_MIN) as exactly 2**63.
    return np.abs(values).view(np.uint64)


def _pareto(entries):
    """Rows share the same normalized non-count coefficients.

    The first five physical count coefficients are stored as (numerators,
    positive common denominator). Componentwise greater coefficients yield the
    stronger inequality because the count variables are nonnegative.
    """
    maxima = []
    for i, mass, denominator in entries:
        dominated = False
        remove = []
        for position, (_, other, divisor) in enumerate(maxima):
            # Use Python integers for the exact products.
            signs = [a * divisor - b * denominator for a, b in zip(mass, other)]
            if max(signs) <= 0:
                dominated = True
                break
            if min(signs) >= 0:
                remove.append(position)
        if not dominated:
            for j in reversed(remove):
                del maxima[j]
            maxima.append((i, mass, denominator))
    return [i for i, _, _ in maxima]


def retained_rows(block, *, propagate=True, dominance=True):
    """Return original indices and diagnostics for one dense native block."""
    a = np.asarray(block)
    if a.ndim != 2 or a.shape[1] < 5 or not np.issubdtype(a.dtype, np.signedinteger):
        raise ValueError("Expected a two-dimensional native signed-integer local block")
    a = a.astype(np.int64, copy=False)
    width = a.shape[1]
    forced, pivots = forced_columns(a) if propagate else (np.zeros(width, bool), [])
    projected = a.copy() if forced.any() else a
    if forced.any():
        projected[:, forced] = 0
    candidates = np.flatnonzero(np.any(projected > 0, axis=1))
    stats = Counter(input=len(block), forced_coordinates=int(forced.sum()),
                    retained_zero_witnesses=len(pivots),
                    inactive=len(block) - len(pivots) - len(candidates))
    representatives = []
    if len(candidates):
        rows = projected[candidates]
        divisors = np.gcd.reduce(magnitudes(rows), axis=1)
        # Every candidate has a strictly positive signed-int64 coordinate.
        assert (divisors > 0).all() and (divisors <= np.iinfo(np.int64).max).all()
        primitive = rows // divisors.astype(np.int64)[:, None]
        seen = set()
        tails = {}
        for i, ray in zip(candidates, primitive):
            key = ray.tobytes()
            if key in seen:
                stats["positive_ray_duplicates"] += 1
                continue
            seen.add(key)
            tail = ray[5:]
            # For count-only rays retain all distinct exact directions.
            if not dominance or not np.any(tail):
                representatives.append(int(i))
                continue
            divisor = int(np.gcd.reduce(magnitudes(tail)))
            if divisor == 1:
                tail_key = tail.tobytes()
            elif divisor <= np.iinfo(np.int64).max:
                tail_key = (tail // divisor).tobytes()
            else:
                tail_key = np.array([int(x) // divisor for x in tail], dtype=np.int64).tobytes()
            tails.setdefault(tail_key, []).append((int(i), tuple(map(int, ray[:5])), divisor))
        for entries in tails.values():
            winners = _pareto(entries) if len(entries) > 1 else [entries[0][0]]
            stats["dominated_count_rows"] += len(entries) - len(winners)
            representatives.extend(winners)

    selected = np.asarray(sorted(pivots + representatives), dtype=np.intp)
    stats["retained"] = len(selected)
    assert len(selected) + stats["inactive"] + stats["positive_ray_duplicates"] + stats["dominated_count_rows"] == len(a)
    return selected, stats


def prune(system, *, propagate=True, dominance=True):
    """Preserve globals, cross-group inequalities, columns, and linking prices."""
    reduced = []
    row_ids = []
    stats = Counter()
    for block in system[2]:
        indices, local_stats = retained_rows(block, propagate=propagate, dominance=dominance)
        row_ids.append(indices)
        reduced.append(block if len(indices) == len(block) else block[indices])
        stats.update(local_stats)
    return (*system[:2], reduced, *system[3:]), row_ids, stats


def lift(certificate, row_ids):
    assert len(certificate) in (len(row_ids) + 2, len(row_ids) + 3)
    local = []
    for part, indices in zip(certificate[2:], row_ids):
        remapped = []
        for j, weight in part:
            assert 0 <= j < len(indices) and weight >= 0
            remapped.append([int(indices[j]), weight])
        local.append(remapped)
    return [*certificate[:2], *local, *certificate[2 + len(row_ids):]]


@contextmanager
def nonzero_block_diagonal():
    """Avoid SciPy materializing an explicit coordinate for every dense zero."""
    import scipy.sparse as sparse

    ordinary = sparse.block_diag

    @wraps(ordinary)
    def build(blocks, *args, **kwargs):
        return ordinary([sparse.csr_matrix(a) if isinstance(a, np.ndarray) else a
                         for a in blocks], *args, **kwargs)

    with patch.object(sparse, "block_diag", build):
        yield


def discover_with_stats(system, *, native_discover=None, native_certify=None,
                        propagate=True, dominance=True, verbose=True):
    if native_discover is None or native_certify is None:
        import r26_conditional_verify as base
        native_discover = native_discover or base.discover
        native_certify = native_certify or base.certify
    started = time.monotonic()
    reduced, indices, counts = prune(system, propagate=propagate, dominance=dominance)
    counts = dict(counts)
    counts["prune_seconds"] = round(time.monotonic() - started, 3)
    if verbose:
        print(f"Pruned local LP rows {counts['input']} -> {counts['retained']}; "
              f"original zero witnesses {counts['retained_zero_witnesses']}; "
              f"preparation {counts['prune_seconds']} s", flush=True)
    with nonzero_block_diagonal():
        certificate = native_discover(reduced)
    expected = native_certify(reduced, certificate)
    remapped = lift(certificate, indices)
    upper = native_certify(system, remapped)
    if upper != expected:
        raise ArithmeticError("The local-row lift changed the exact native bound")
    counts["total_seconds"] = round(time.monotonic() - started, 3)
    return upper, remapped, counts


def discover(system, **kwargs):
    return discover_with_stats(system, **kwargs)[1]


@contextmanager
def installed(base, **kwargs):
    """Replace only fresh full-dual discovery within a single-threaded driver."""
    ordinary = base.discover
    with patch.object(base, "discover",
                      lambda system: discover(system, native_discover=ordinary,
                                              native_certify=base.certify, **kwargs)):
        yield


def main():
    """Forward the normal immutable search CLI, changing only full discovery."""
    import argparse
    import hashlib
    from pathlib import Path
    import runpy
    import sys
    import run_slab as proof

    parser = argparse.ArgumentParser(description="Prefix the original raw_grid/rescue.py "
                                                 "search arguments with this discovery wrapper")
    parser.add_argument("--work", type=Path, required=True)
    args, _ = parser.parse_known_args()
    if len(sys.argv) < 2 or sys.argv[1] != "search" or "--full-lp" not in sys.argv:
        parser.error("Use search --work WORKDIR --full-lp with the regular rescue options")
    sys.dont_write_bytecode = True
    experiments = proof.verified_experiments(args.work)
    sys.path.insert(0, str(experiments))
    import r26_conditional_verify as base
    if Path(base.__file__).resolve().parent != experiments.resolve():
        raise RuntimeError("The imported native checker is outside the verified tree")
    driver = Path(__file__).resolve().parent / "raw_grid" / "rescue.py"
    print("Pruning discovery source", hashlib.sha256(Path(__file__).read_bytes()).hexdigest(),
          "immutable search driver", hashlib.sha256(driver.read_bytes()).hexdigest(), flush=True)
    with installed(base):
        runpy.run_path(str(driver), run_name="__main__")


if __name__ == "__main__":
    main()
