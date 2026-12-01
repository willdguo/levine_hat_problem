"""Optional adjacent-box simplex bases for native full-dual discovery.

HiGHS bases are proposals. The original archived certify routine prices every
returned integer dual on the original, unpruned matrix.
"""
from collections import Counter
from contextlib import contextmanager
import gzip
import hashlib
import importlib.util
import json
from pathlib import Path
from types import SimpleNamespace
from unittest.mock import patch

import numpy as np
from scipy import sparse
import scipy.optimize
import pruned_discovery as pruned

FAR_WARM = Path(__file__).resolve().parent.parents[1] / "far" / "upper_delegated" / "warm_lp.py"
FAR_SHA = "792d765b1da59526036abd804498d540978867e118683639fb01e57ac474f2a7"


def _far_backend():
    if hashlib.sha256(FAR_WARM.read_bytes()).hexdigest() != FAR_SHA:
        raise RuntimeError("The shared HiGHS model source changed")
    spec = importlib.util.spec_from_file_location("_levine_far_warm", FAR_WARM)
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module.WarmLP


def _pattern(matrix, active_rows, basic_columns):
    # After the basic row slacks are eliminated, this is the structural
    # submatrix that must be invertible. Preserve its ordered signs/support.
    part = matrix[active_rows][:, basic_columns].tocsr()
    h = hashlib.sha256()
    for values in (part.indptr, part.indices):
        h.update(np.asarray(values, dtype="<i8").tobytes())
    h.update(np.sign(part.data).astype(np.int8).tobytes())
    return h.hexdigest()


def _layout(system, chart):
    g, _, blocks, tags = system[:4]
    info = [chart, g.shape[1], [a.shape[1] for a in blocks], tags,
            system[5] if len(system) > 5 else 0, len(system) > 4]
    encoded = json.dumps(info, separators=(",", ":"), default=lambda obj: obj.item())
    return hashlib.sha256(encoded.encode()).hexdigest()


class RowIds:
    """Track original row identities despite local pruning or new box rows."""

    def __init__(self, system, kept, n_eq):
        self.parts = {}
        offset = 0
        streams = [(-1, np.arange(len(system[0]))), *enumerate(kept)]
        if len(system) > 4:
            streams.append((-2, np.arange(len(system[4][1]))))
        streams.append((-3, np.arange(n_eq)))
        for section, ids in streams:
            self.parts[section] = (offset, ids)
            offset += len(ids)
        self.count = offset

    def pack(self, statuses, basic):
        entries = []
        for section, (offset, ids) in self.parts.items():
            group = statuses[offset:offset+len(ids)]
            for pos in np.flatnonzero(group != basic):
                entries.append([section, int(ids[pos]), int(group[pos])])
        return entries

    def restore(self, entries, basic):
        grouped = {}
        for i, (section, original, status) in enumerate(entries):
            grouped.setdefault(section, []).append((i, original, status))
        active = np.empty(len(entries), dtype=np.intp)
        new = np.full(self.count, basic, dtype=np.int8)
        for section, rows in grouped.items():
            if section not in self.parts:
                return None
            offset, ids = self.parts[section]
            source = np.array([r[1] for r in rows], dtype=np.intp)
            at = np.searchsorted(ids, source)
            if np.any(at >= len(ids)) or np.any(ids[at] != source):
                return None
            pos = offset + at
            new[pos] = [r[2] for r in rows]
            active[[r[0] for r in rows]] = pos
        return active, new


class WarmDiscovery:
    """Reuse the most recent compatible primary and elastic bases.

    chart should identify a stable native variable family (e.g. level/width
    and kernel partition convention). Row and pivot structure are checked
    independently even for repeated chart labels. A cache is single-worker.
    """

    def __init__(self, *, verbose=True, prune_local=False):
        self.prune_local = prune_local
        try:
            self.backend = _far_backend()
        except ImportError:
            self.backend = None
        self.bases = {}
        self.verbose = verbose
        self.last_stats = {}

    def _log(self, *msg):
        if self.verbose:
            print(*msg, flush=True)

    def save(self, path):
        path = Path(path)
        pending = path.with_suffix(path.suffix + ".pending")
        data = json.dumps(self.bases, separators=(",", ":")).encode()
        pending.write_bytes(gzip.compress(data, mtime=0))
        pending.replace(path)

    def load(self, path):
        data = json.loads(gzip.decompress(Path(path).read_bytes()))
        if not isinstance(data, dict) or not set(data) <= {"primary", "elastic"}:
            raise ValueError("Expected a native discovery basis cache")
        self.bases = data

    def discover(self, system, *, chart, native_discover=None, native_certify=None):
        import r26_conditional_verify as base

        original = native_discover or base.discover
        certify = native_certify or base.certify
        fingerprint = _layout(system, chart)
        if self.prune_local:
            reduced, kept, stats = pruned.prune(system)
        else:
            reduced = system
            kept = [np.arange(len(a), dtype=np.intp) for a in system[2]]
            stats = {"input": sum(map(len, kept))}
        # Keep any still-existing local donor rows with nonbasic slacks.
        # This prevents a harmless change of proportional representatives
        # in the pruner from losing a previously named basis row.
        extra = [set() for _ in kept]
        for donor in self.bases.values():
            if self.prune_local and donor["layout"] == fingerprint:
                for group, row, _ in donor["rows"]:
                    if 0 <= group < len(extra) and 0 <= row < len(system[2][group]):
                        extra[group].add(row)
        kept = [np.union1d(ids, sorted(add)).astype(np.intp)
                if add else ids for ids, add in zip(kept, extra)]
        blocks = [b if len(ids) == len(b) else b[ids] for b, ids in zip(system[2], kept)]
        reduced = (*reduced[:2], blocks, *reduced[3:])
        ordinary_linprog = scipy.optimize.linprog
        counters = Counter()
        try:
            from scipy.optimize._highspy import _core as core
        except ImportError:
            core = None

        def linprog(cost, *, A_ub, b_ub, A_eq, b_eq, bounds):
            arguments = dict(A_ub=A_ub, b_ub=b_ub, A_eq=A_eq, b_eq=b_eq, bounds=bounds)
            if self.backend is not None and core is not None and bounds == (0, None):
                try:
                    return self._solve(core, system, kept, fingerprint, counters, cost,
                                       A_ub, b_ub, A_eq, b_eq)
                except (RuntimeError, AttributeError, ValueError, TypeError, IndexError, OverflowError) as exc:
                    self._log("Warm discovery fell back to SciPy linprog:", str(exc))
            counters["scipy_fallback"] += 1
            return ordinary_linprog(cost, **arguments)

        with pruned.nonzero_block_diagonal(), patch.object(scipy.optimize, "linprog", linprog):
            candidate = original(reduced)
        lifted = pruned.lift(candidate, kept)
        value = certify(system, lifted)
        if certify(reduced, candidate) != value:
            raise ArithmeticError("Original matrix and retained rows priced the lifted dual differently")
        self.last_stats = dict(counters, input_local_rows=stats["input"],
                               retained_local_rows=sum(map(len, kept)), exact_upper=str(value))
        self._log("Warm full-dual discovery", self.last_stats)
        return lifted

    def _solve(self, h, system, kept, fingerprint, stats, cost, aub, bub, aeq, beq):
        matrix = sparse.vstack((aub, aeq), format="csr")
        matrix.sum_duplicates()
        matrix.eliminate_zeros()
        matrix.sort_indices()
        nrow, ncol = matrix.shape
        expected = system[0].shape[1] + sum(a.shape[1] for a in system[2])
        if ncol not in (expected, expected+1):
            raise ValueError("Native LP column layout changed")
        which = "primary" if ncol == expected else "elastic"
        row_ids = RowIds(system, kept, len(beq))
        if row_ids.count != nrow:
            raise ValueError("Native LP row ordering changed")
        if max(nrow, ncol, matrix.nnz) >= 2**31:
            raise OverflowError("The installed HiGHS binding uses int32 indices")
        oracle = self.backend(aub, bub, [(0,None)] * ncol, aeq, beq)
        solver = oracle.highs
        basic = int(h.HighsBasisStatus.kBasic)
        donor = self.bases.get(which)
        warm = False
        if (donor and donor["layout"] == fingerprint and donor["highs"] == solver.version()
                and len(donor["columns"]) == ncol):
            restored = row_ids.restore(donor["rows"], basic)
            columns = np.array(donor["columns"], dtype=np.int8)
            basic_cols = np.flatnonzero(columns == basic)
            if restored is not None:
                active, rows = restored
                if len(active) == len(basic_cols) and _pattern(matrix, active, basic_cols) == donor["pattern"]:
                    basis = h.HighsBasis()
                    conversion = {int(v): v for v in h.HighsBasisStatus.__members__.values()}
                    basis.col_status = [conversion[int(v)] for v in columns]
                    basis.row_status = [conversion[int(v)] for v in rows]
                    basis.valid = True
                    warm = solver.setBasis(basis) == h.HighsStatus.kOk
        result = oracle.solve(cost)
        if warm and not result.success and result.status != 2:
            solver.setBasis()
            result = oracle.solve(cost)
            stats["warm_retries"] += 1
            warm = False
        stats[f"{which}_{'warm' if warm else 'cold'}"] += 1
        if not result.success:
            if result.status == 2:
                return SimpleNamespace(success=False, message="HiGHS reported infeasible")
            raise RuntimeError(solver.modelStatusToString(solver.getModelStatus()))
        solution = solver.getSolution()
        if not solution.dual_valid:
            raise RuntimeError("HiGHS did not return dual prices")
        witness = solver.getBasis()
        if witness.valid:
            sr = np.asarray(witness.row_status, dtype=np.int8)
            sc = np.asarray(witness.col_status, dtype=np.int8)
            active = np.flatnonzero(sr != basic)
            bc = np.flatnonzero(sc == basic)
            if len(active) == len(bc):
                self.bases[which] = dict(layout=fingerprint, highs=solver.version(),
                    columns=sc.tolist(), rows=row_ids.pack(sr,basic),
                    pattern=_pattern(matrix,active,bc))
        stats["simplex_iterations"] += solver.getInfo().simplex_iteration_count
        dual = np.asarray(solution.row_dual)
        if len(dual) != nrow or not np.isfinite(dual).all():
            raise RuntimeError("Unexpected HiGHS row marginals")
        # Rounding a tiny wrong-sign numerical multiplier to zero only changes
        # a proposal. The archived native residual calculation remains exact.
        return SimpleNamespace(success=True, message="Optimal",
            ineqlin=SimpleNamespace(marginals=np.minimum(dual[:len(bub)],0.)),
            eqlin=SimpleNamespace(marginals=dual[len(bub):]))

    @contextmanager
    def installed(self, base, *, chart):
        ordinary = base.discover
        with patch.object(base, "discover",
                          lambda system: self.discover(system, chart=chart,
                                                       native_discover=ordinary,
                                                       native_certify=base.certify)):
            yield

def main():
    """Pass all immutable raw-grid search options through unchanged."""
    import argparse
    import runpy
    import sys
    import run_slab as proof

    options=argparse.ArgumentParser(add_help=False)
    options.add_argument("--warm-cache",type=Path)
    options.add_argument("--warm-prune",action="store_true")
    own,forward=options.parse_known_args()
    pre=argparse.ArgumentParser(description=__doc__)
    pre.add_argument("--work",type=Path,required=True)
    args,_=pre.parse_known_args(forward)
    if not forward or forward[0]!="search" or "--full-lp" not in forward:
        pre.error("Forward search --work WORKDIR --full-lp and the usual raw-grid options")
    experiments=proof.verified_experiments(args.work)
    sys.path.insert(0,str(experiments))
    import r26_conditional_verify as base
    if Path(base.__file__).resolve().parent!=experiments.resolve():
        raise RuntimeError("Native checker lies outside the verified experiment tree")
    cache=WarmDiscovery(prune_local=own.warm_prune)
    if own.warm_cache and own.warm_cache.exists():cache.load(own.warm_cache)
    driver=Path(__file__).resolve().parent/"raw_grid"/"rescue.py"
    print("Warm search",hashlib.sha256(Path(__file__).read_bytes()).hexdigest(),
          "shared far backend",FAR_SHA,flush=True)
    sys.argv=[str(driver),*forward]
    # Reuse one cache during all cells of this invocation.
    try:
        with cache.installed(base,chart="raw-grid-default"):
            runpy.run_path(str(driver),run_name="__main__")
    finally:
        if own.warm_cache and cache.bases:cache.save(own.warm_cache)


if __name__=="__main__":
    main()
