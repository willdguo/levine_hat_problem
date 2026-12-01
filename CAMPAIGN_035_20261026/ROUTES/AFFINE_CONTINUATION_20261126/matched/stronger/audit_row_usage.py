"""Exact row-family ablations on the matrices of the final union replay."""

import argparse
from collections import Counter
from contextlib import ExitStack, contextmanager
import fcntl
from fractions import Fraction
from functools import wraps
import gzip
import hashlib
import json
import os
from pathlib import Path
import sys
from unittest.mock import patch

HERE = Path(__file__).resolve().parent
TARGET = Fraction(1571, 2500)
PAID = "analytic.paid_high"
MATCH_LOCAL = ("matched.local.paid_high", "matched.local.structural_surcharge",
               "matched.local.structural_count")
MATCH_CROSS = ("matched.cross.unrestricted_thinning", "matched.cross.rooted_high",
               "matched.cross.rooted_low", "matched.cross.rooted_deficit")
KERNEL_GLOBAL = ("kernel.global.deficit", "kernel.global.complement")
KERNEL_LOCAL = ("kernel.group.deficit", "kernel.group.complement")
LEX = ("lex.quadruple_count", "lex.rooted_high", "lex.rooted_high_complement",
       "lex.rooted_low", "lex.rooted_low_complement")
RAW = ("raw.rooted_unsigned", "raw.rooted_unsigned_complement",
       "raw.rooted_signed_correction", "raw.rooted_signed_correction_complement")
FAMILIES = (*MATCH_LOCAL, *MATCH_CROSS, *KERNEL_GLOBAL, *KERNEL_LOCAL, *LEX, *RAW)
LAYERS = ("raw", "lex", "kernel", "matched")


def sha(data):
    return hashlib.sha256(data).hexdigest()


def encode(item):
    return (json.dumps(item, sort_keys=True, separators=(",", ":")) + "\n").encode()


def save(path, data):
    path.parent.mkdir(parents=True, exist_ok=True)
    temp = path.with_name(f".{path.name}.{os.getpid()}.pending")
    with temp.open("wb") as out:
        out.write(data)
        out.flush()
        os.fsync(out.fileno())
    os.replace(temp, path)


def dimensions(system):
    blocks, limits = system[2], system[4][1]
    assert len(system[0]) == len(system[1])
    assert len(blocks) == len(system[4][0])
    assert all(len(cross) == len(limits) for cross in system[4][0])
    # cert[1] prices link equalities; augmenters never append any.
    return (len(system[0]), 0, *(len(block) for block in blocks), len(limits))


class RowLayout:
    """Track only appended indices. The underlying matrices remain untouched."""

    def __init__(self, system):
        self.rows = [{} for _ in dimensions(system)]
        self.layers = []

    def append(self, name, before, after):
        old, new = dimensions(before), dimensions(after)
        assert len(old) == len(new) == len(self.rows)
        assert all(a <= b for a, b in zip(old, new))
        assert before[0].shape[1] == after[0].shape[1]
        assert all(a.shape[1] == b.shape[1] for a, b in zip(before[2], after[2]))
        self.layers.append(name)
        if name == "matched":
            global_rows = []
            local = MATCH_LOCAL
            cross = MATCH_CROSS * 9
        elif name == "kernel":
            size = new[0] - old[0]
            assert size in (16, 32)
            global_rows = [KERNEL_GLOBAL[i // 16] for i in range(size)]
            local = [KERNEL_LOCAL[i // 2] for i in range(size // 8)]
            cross = []
        elif name == "lex":
            global_rows = [LEX[0], LEX[0], LEX[1], LEX[2], LEX[1], LEX[2],
                           LEX[3], LEX[4], LEX[3], LEX[4]]
            local = cross = []
        elif name == "raw":
            global_rows = local = []
            cross = [] if new[-1] == old[-1] else RAW * 2
        else:
            raise ValueError(name)
        labels = [global_rows, [], *[local for _ in before[2]], cross]
        for start, end, names, indexed in zip(old, new, labels, self.rows):
            assert end - start == len(names), (name, start, end, names)
            indexed.update(enumerate(names, start))


class Audit:
    def __init__(self, output, *, target=TARGET, root=HERE):
        self.output = Path(output)
        self.root = Path(root)
        self.target = target
        self.current = None
        self.layout = None
        self.results = []

    @contextmanager
    def observe_builders(self, builders):
        """builders maps layer names to (module, builder attribute)."""
        with ExitStack() as stack:
            for layer, (module, attribute) in builders.items():
                original = getattr(module, attribute)

                def wrap(fn, name):
                    @wraps(fn)
                    def append(system, *args, **kwargs):
                        layout = self.layout if self.current is system else RowLayout(system)
                        out = fn(system, *args, **kwargs)
                        layout.append(name, system, out)
                        self.current, self.layout = out, layout
                        return out
                    return append
                stack.enter_context(patch.object(module, attribute, wrap(original, layer)))
            yield self

    def leaf(self, receipt_path, *, box, method, bound, system, certificate, native_certify):
        """Called after the original replay has checked bound and threshold."""
        path = Path(receipt_path)
        source = path.read_bytes()
        h = json.loads(source)
        assert h["method"] == method and Fraction(h["upper"]) == bound <= self.target
        rel = str(path.resolve().relative_to(self.root.resolve()))
        row = dict(receipt=rel, receipt_sha256=sha(source), method=method,
                   box=[int(box[0]), int(box[1]), str(box[2]), str(box[3])],
                   original_upper=str(bound), reduced_upper=str(bound),
                   positive={}, kept=[], tests={}, removed=[])
        expected = {"archive": [], "native": [], "paid": [], "matched": ["matched"],
                    "kernel": ["matched", "kernel", "lex"],
                    "raw-grid": ["matched", "kernel", "lex", "raw"]}[method]
        if not expected:
            assert self.current is None and self.layout is None
            if method == "paid":
                assert system is certificate is None
                row["fixed_analytic_input"] = PAID
        else:
            assert self.current is system and self.layout.layers == expected
            assert len(self.layout.rows) == len(certificate)
            tagged = []
            positive = Counter()
            for part, indices in zip(certificate, self.layout.rows):
                labels = [indices.get(i) for i, _ in part]
                for label, (_, z) in zip(labels, part):
                    if label is not None:
                        assert z >= 0
                        if z > 0:
                            positive[label] += 1
                tagged.append(labels)
            row["positive"] = dict(positive)
            if positive:
                self._ablate(row, certificate, tagged, system, native_certify, bound)
            self.current = self.layout = None
        name = sha(rel.encode()) + ".json"
        save(self.output / "leaves" / name, encode(row))
        self.results.append(row)

    def _ablate(self, row, cert, labels, system, certify, original_bound):
        active = frozenset(row["positive"])
        bounds = {frozenset(): original_bound}

        def filtered(omit):
            return [[entry for entry, family in zip(part, names) if family not in omit]
                    for part, names in zip(cert, labels)]

        def test(omit):
            key = frozenset(omit) & active
            if key not in bounds:
                bounds[key] = certify(system, filtered(key))
            return bounds[key]

        stages = {name: {family for family in active if family.split(".")[0] == name}
                  for name in LAYERS}
        groups = {"all_extra": active, **stages,
                  **{family: {family} for family in sorted(active)}}
        for name, families in groups.items():
            if families:
                row["tests"][name] = str(test(families))

        # Keep successful joint deletions; after a pass changes the witness,
        # revisit earlier families because residual prices need not be monotone.
        omitted = set()
        while True:
            count = len(omitted)
            for families in groups.values():
                if families - omitted and test(omitted | families) <= self.target:
                    omitted.update(families)
            if len(omitted) == count:
                break
        final = filtered(omitted)
        upper = test(omitted)
        assert upper <= self.target
        row.update(kept=sorted(active - omitted), removed=sorted(omitted), reduced_upper=str(upper))
        if omitted:
            data = gzip.compress(encode(final), mtime=0)
            digest = sha(data)
            path = self.output / "duals" / (digest + ".json.gz")
            if not path.exists():
                save(path, data)
            reread = path.read_bytes()
            assert sha(reread) == digest
            assert certify(system, json.loads(gzip.decompress(reread))) == upper
            row["reduced_dual"] = str(path.relative_to(self.output))
            row["reduced_dual_sha256"] = digest

    def finish(self, *, key=None):
        rows = self.results
        sources = [r["receipt"] for r in rows]
        assert len(set(sources)) == len(sources)
        complete = covers(rows)
        exact_tests = {}
        family_sets = {f: {f} for f in FAMILIES}
        family_sets.update({stage: {f for f in FAMILIES if f.startswith(stage + ".")}
                            for stage in LAYERS})
        family_sets["all_extra"] = set(FAMILIES)
        family_sets[PAID] = {PAID}
        for name, families in family_sets.items():
            positive = kept = 0
            admissible = []
            for row in rows:
                if name == PAID:
                    used = row.get("fixed_analytic_input") == PAID
                    positive += used
                    kept += used
                    if not used:
                        admissible.append(row)
                    continue
                active = families.intersection(row["positive"])
                positive += bool(active)
                present = bool(families.intersection(row["kept"]))
                kept += present
                single = row["tests"].get(name)
                # Use either the jointly minimized witness or the independently
                # tested deletion on the original witness, on this same leaf.
                if not present or single is not None and Fraction(single) <= self.target:
                    admissible.append(row)
            exact_tests[name] = dict(original_positive_leaves=positive,
                                     greedy_retained_leaves=kept,
                                     certified_leaves_omitting=len(admissible),
                                     full_band_omitting=covers(admissible))
        leaf_hashes = {sha(r["receipt"].encode()) + ".json": sha(encode(r)) for r in rows}
        result = dict(target=str(self.target), key_filter=key, leaves=len(rows),
                      methods=dict(Counter(r["method"] for r in rows)),
                      full_band_verified=complete, family_tests=exact_tests,
                      leaf_reports_sha256=leaf_hashes, audit_sha256=sha(Path(__file__).read_bytes()))
        save(self.output / "summary.json", encode(result))
        return result


def covers(rows):
    """Check [8500,8650] x [1/2,1] by closed rational slabs."""
    boxes = [(l, r, Fraction(p), Fraction(q)) for l, r, p, q in (x["box"] for x in rows)]
    edges = sorted({8500, 8650} | {v for l, r, _, _ in boxes for v in (l, r) if 8500 < v < 8650})
    for left, right in zip(edges, edges[1:]):
        upto = Fraction(1, 2)
        for lo, hi in sorted((p, q) for l, r, p, q in boxes if l <= left and right <= r):
            if lo > upto:
                break
            upto = max(upto, hi)
        if upto < 1:
            return False
    return True


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--work", type=Path, required=True)
    parser.add_argument("--key")
    parser.add_argument("--output", type=Path)
    parser.add_argument("--require-complete", action="store_true")
    args = parser.parse_args()
    if args.require_complete and args.key:
        parser.error("--require-complete is for the whole band")
    if not __debug__:
        raise RuntimeError("The native verifier requires Python assertions")
    output = args.output or (HERE / "row-usage" /
                             (sha(args.key.encode())[:16] if args.key else "full-band"))
    output = output.resolve()
    if output == HERE or HERE in output.parents and output.relative_to(HERE).parts[0] != "row-usage":
        parser.error("Choose a new audit output directory outside the existing proof folders")
    sys.dont_write_bytecode = True
    for name in ("OMP_NUM_THREADS", "OPENBLAS_NUM_THREADS", "VECLIB_MAXIMUM_THREADS", "HIGHS_THREADS"):
        os.environ[name] = "1"
    from raw_grid import rescue
    sys.path[:0] = [str(HERE.parent), str(rescue.previous.SOURCES["lex"][0].parent)]
    import matched_rows
    import kernel_count_rows
    import lex_counts
    import raw_rooted
    builders = {"matched": (matched_rows, "augment_native"), "kernel": (kernel_count_rows, "augment_native"),
                "lex": (lex_counts, "augment"), "raw": (raw_rooted, "augment")}
    audit = Audit(output)
    replay_args = argparse.Namespace(stage="verify-union", key=args.key, work=args.work,
                                     require_complete=args.require_complete)
    with (HERE / "worker.lock").open("a") as lock:
        fcntl.flock(lock, fcntl.LOCK_EX | fcntl.LOCK_NB)
        with audit.observe_builders(builders):
            rescue.run(replay_args, hook=audit)
        result = audit.finish(key=args.key)
        assert not args.require_complete or result["full_band_verified"]
    print(f"Audited {result['leaves']} verified leaves. Full band: {result['full_band_verified']}.")
    print(output / "summary.json")


if __name__ == "__main__":
    main()
