"""Exact proof-only replay of the 1571/2500 signed bound for 0.89 <= M <= 1."""
import argparse
from collections import Counter
from fractions import Fraction as F
from functools import lru_cache
import gzip
from hashlib import sha256
import importlib.util
import json
import os
from pathlib import Path
import subprocess
import sys
import tarfile
import tempfile


DIRECTORY = Path(__file__).resolve().parent
TARGET = F(1571, 2500)
PIN = "51b697fce5d26401c8dc0ab347434a75cc94a484"
CHECKPOINT = "research_checkpoints/levine_v2/affine_20261119"
MANIFEST = "109e299149be35d64968617a02e2919507fc5816ee4d4ceb9f8685d8574754d0"
ARCHIVES = {
    "middle": ("r29_signed_middle_wing.json.gz", 8900, 9120, 182,
               "d811feb58bf5bf20bb834216ed7beaf1c18ff5fb333830d7d4cda4a2fbb6382d"),
    "far": ("r28_signed_dense_wing.json.gz", 9120, 9440, 276,
            "41a68f130c13673ac488775e3afd2867871bbdea47b3f72309facddcce576386"),
}


def verify(experiments, profiles):
    """Use pinned native experiments and (raw,marks,outer,conditional,asymmetric)."""
    if not __debug__:
        raise RuntimeError("Run Python with assertions enabled.")
    experiments = Path(experiments).resolve()
    sys.path.insert(0, str(experiments))
    import numpy as np
    import r26_conditional_verify as base
    import r26_high_moments as geometry
    import r26_refined_dense as refined

    source = importlib.util.spec_from_file_location(
        "levine_far_matched_rows", DIRECTORY / "matched_rows.py")
    matched = importlib.util.module_from_spec(source)
    source.loader.exec_module(matched)
    package = json.loads((DIRECTORY / "certificates.json").read_bytes())
    assert package["pin"] == PIN and F(package["target"]) == TARGET
    assert len(profiles) == 5
    duals = package["duals"]
    used_duals = set()
    summary = {}

    @lru_cache(maxsize=3)
    def context(l, r, mode, width):
        return refined.prepare(*profiles, F(l, 10000), F(r, 10000), F(width), mode)

    def paid_blocks(system, m, n):
        global_rows, rhs, blocks, *rest = system
        prices = [base.lower_integer(min(k*z+(4-k)*(1-z)/2-F(5, 2)
                                        for z in (m, n))) for k in range(5)]
        result = []
        for block in blocks:
            row = np.zeros((1, block.shape[1]), dtype=np.int64)
            row[0, :5] = prices
            row[0, 15:20] = -base.COEFFICIENT
            result.append(np.vstack((block, row)))
        return global_rows, rhs, result, *rest

    def thin_global(system):
        global_rows, rhs, *rest = system
        row = np.zeros((1, global_rows.shape[1]), dtype=np.int64)
        row[0, :5] = [base.lower_integer(-F(k, 16)) for k in range(5)]
        row[0, 20] = base.COEFFICIENT
        return np.vstack((global_rows, row)), np.r_[rhs,base.upper_integer(F(501,1000))], *rest

    for band, (name, lo, old_hi, count, digest) in ARCHIVES.items():
        raw = (experiments / name).read_bytes()
        assert sha256(raw).hexdigest() == digest
        archive = json.loads(gzip.decompress(raw))
        assert len(archive) == count
        geometry.check_cover([geometry.rectangle(k) for k in archive], TARGET, lo, old_hi)
        hi = old_hi if band == "middle" else 9456
        rows = package["bands"][band]
        rectangles = [(row["l"],row["r"],F(row["p"]),F(row["q"])) for row in rows]
        assert all(lo <= l < r <= hi and F(1,2) <= p < q <= 1 for l,r,p,q in rectangles)
        geometry.check_cover(rectangles, TARGET, lo, hi, allow_overlaps=True)
        kinds = Counter()
        numeric = []
        ordered = sorted(rows, key=lambda row: (row["l"], row["r"], row.get("root",""), F(row["p"])))
        for row in ordered:
            l,r,p,q = row["l"],row["r"],F(row["p"]),F(row["q"])
            m,n = F(l,10000),F(r,10000)
            kind = row["kind"]
            kinds[kind] += 1
            if kind == "paid":
                bound = max(F(5,8), F(17,16)-(m+p)/4)
            elif kind == "thin":
                bound = max(F(5,8), F(313,500)+(q-F(1,2))/4)
            else:
                assert kind in ("archive","custom","paid-dual","thin-paid","matched")
                key = row["root"]
                (mode,width), node = archive[key]
                assert node[0] == "dual" and mode in (25,36)
                parts = refined.rows_at(context(l,r,mode,width), profiles[2], m,n,p,q,TARGET)
                system = refined.matrix(parts,m,n,p,q,TARGET)
                if kind in ("paid-dual", "thin-paid", "matched"):
                    system = paid_blocks(system,m,n)
                if kind in ("thin-paid","matched"):
                    system = thin_global(system)
                if kind == "matched":
                    system = matched.augment_native(system,mode,m,n,p,q,TARGET)
                if kind == "archive":
                    certificate = node[1]
                else:
                    key = row["dual"]
                    used_duals.add(key)
                    certificate = duals[key]
                bound = base.certify(system,certificate)
                numeric.append(bound)
            assert bound == F(row["upper"]) and bound <= TARGET, (band,row,bound)
        summary[band] = dict(rows=len(rows), numeric=len(numeric),
                             largest_numeric=str(max(numeric)), kinds=dict(kinds))
        print(band, summary[band], flush=True)
    assert used_duals == set(duals)
    assert summary["middle"]["numeric"] == 163 and summary["far"]["numeric"] == 98
    assert F(9456,10000) >= F(118,125)
    assert F(5,8)+(1-F(9456,10000))/16 == TARGET
    return dict(pin=PIN, target=str(TARGET), domain=["89/100","1"], bands=summary)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--repo", type=Path, default=Path.cwd())
    args = parser.parse_args()
    if not __debug__:
        raise RuntimeError("Run Python with assertions enabled.")
    for name in ("OPENBLAS_NUM_THREADS","OMP_NUM_THREADS","VECLIB_MAXIMUM_THREADS"):
        os.environ[name] = "1"
    with tempfile.TemporaryDirectory(prefix="levine-far-bands-") as temp:
        with tempfile.TemporaryFile() as buffer:
            subprocess.run(["git","-C",str(args.repo),"archive",PIN,CHECKPOINT],
                           stdout=buffer,check=True)
            buffer.seek(0)
            with tarfile.open(fileobj=buffer) as tar:
                tar.extractall(temp, filter="data")
        checkpoint = Path(temp) / CHECKPOINT
        manifest = (checkpoint / "SHA256SUMS.json").read_bytes()
        assert sha256(manifest).hexdigest() == MANIFEST
        for path, digest in json.loads(manifest).items():
            assert sha256((checkpoint/path).read_bytes()).hexdigest() == digest
        experiments = checkpoint / "sources_by_packet/Levine_affine_upper_bound_v1/experiments"
        sys.path.insert(0,str(experiments))
        import r26_conditional_verify as base
        import r26_dense_asymmetric as asymmetric
        profiles = (*base.global_lp.setup(), base.outer.profiles(),
                    base.conditional.profiles(extended=True), asymmetric.profiles())
        print(json.dumps(verify(experiments,profiles), sort_keys=True),flush=True)


if __name__ == "__main__":
    main()
