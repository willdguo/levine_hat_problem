"""Rebuild the pinned physical profiles and replay the signed-score certificate."""
import argparse
from concurrent.futures import ThreadPoolExecutor
from fractions import Fraction
from hashlib import sha256
import importlib.util
import json
import os
from pathlib import Path
import pickle
import subprocess
import sys
from tempfile import TemporaryDirectory, TemporaryFile


ROOT = Path(__file__).resolve().parent
PIN = "51b697fce5d26401c8dc0ab347434a75cc94a484"
CHECKPOINT = "research_checkpoints/levine_v2/affine_20261119"
EXPERIMENTS = "sources_by_packet/Levine_affine_upper_bound_v1/experiments"
SOURCE_HASH = "109e299149be35d64968617a02e2919507fc5816ee4d4ceb9f8685d8574754d0"
TARGET = Fraction(62839999, 100000000)
BANDS = ("central_bands", "upper_bands", "far_bands")


def digest(path):
    return sha256(path.read_bytes()).hexdigest()


def prepare(repo, work):
    with TemporaryFile() as archive:
        subprocess.run(["git", "archive", PIN + ":" + CHECKPOINT], cwd=repo,
                       stdout=archive, check=True)
        archive.seek(0)
        subprocess.run(["tar", "-xf", "-", "-C", str(work)], stdin=archive, check=True)
    manifest = work / "SHA256SUMS.json"
    assert digest(manifest) == SOURCE_HASH
    entries = json.loads(manifest.read_bytes())
    assert len(entries) == 357
    for name, expected in entries.items():
        assert digest(work / name) == expected, name
    sys.path.insert(0, str(work / EXPERIMENTS))
    import r26_conditional_verify as base
    import r26_dense_asymmetric as asymmetric
    raw, marks = base.global_lp.setup()
    profiles = (raw, marks, base.outer.profiles(), base.conditional.profiles(extended=True),
                asymmetric.profiles())
    path = work / "profiles.tmp"
    path.write_bytes(pickle.dumps(profiles, protocol=5))
    return digest(path)


def check_band(name, work, profile_digest):
    experiments = work / EXPERIMENTS
    sys.path.insert(0, str(experiments))
    path = work / "profiles.tmp"
    assert digest(path) == profile_digest
    profiles = pickle.loads(path.read_bytes())
    spec = importlib.util.spec_from_file_location(name + "_checker", ROOT / name / "verify.py")
    checker = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(checker)
    result = checker.verify(experiments, profiles)
    assert Fraction(result["target"]) == TARGET
    print(name, json.dumps(result, default=str), flush=True)


def main():
    if not __debug__:
        raise RuntimeError("Run with assertions enabled.")
    for name in ("OPENBLAS_NUM_THREADS", "OMP_NUM_THREADS", "VECLIB_MAXIMUM_THREADS"):
        os.environ[name] = "1"
    sys.dont_write_bytecode = True
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--repo", type=Path, default=Path.cwd())
    parser.add_argument("--jobs", type=int, choices=(1, 2, 3), default=1)
    parser.add_argument("--band", choices=BANDS)
    parser.add_argument("--work", type=Path)
    parser.add_argument("--profile-sha256")
    args = parser.parse_args()
    if args.band:
        check_band(args.band, args.work, args.profile_sha256)
        return
    manifest = json.loads((ROOT / "MANIFEST.json").read_bytes())
    for name, expected in manifest.items():
        assert digest(ROOT / name) == expected, name
    with TemporaryDirectory(prefix="levine-bridge-") as dirname:
        work = Path(dirname)
        profile_digest = prepare(args.repo.resolve(), work)
        print("Pinned source files verified; rebuilt profiles", profile_digest, flush=True)
        def launch(band):
            subprocess.run([sys.executable, "-B", str(Path(__file__).resolve()),
                            "--band", band, "--work", str(work),
                            "--profile-sha256", profile_digest], check=True)
        with ThreadPoolExecutor(max_workers=args.jobs) as pool:
            list(pool.map(launch, BANDS))
    upper = (5 + TARGET) / 16
    assert upper == Fraction(562839999, 1600000000)
    print("All closed band comparisons passed. Probability upper bound", upper)


if __name__ == "__main__":
    main()
