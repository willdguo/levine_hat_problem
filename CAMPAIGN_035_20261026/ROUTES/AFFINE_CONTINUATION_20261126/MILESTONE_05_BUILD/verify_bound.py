"""Verify the fifth Levine bound from the pinned original source and the four packaged bands."""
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
TARGET = Fraction(201, 320)
BANDS = ("central_bands", "low_bands", "high_bands", "far_bands")
DOMAINS = {
    "central_bands": ("17/20", "173/200"), "low_bands": ("173/200", "351/400"),
    "high_bands": ("351/400", "89/100"), "far_bands": ("89/100", "1"),
}


def digest(path):
    return sha256(path.read_bytes()).hexdigest()


def save_json(path, result):
    temp = path.with_name(path.name + ".pending")
    temp.write_text(json.dumps(result, default=str, sort_keys=True, indent=2) + "\n")
    os.replace(temp, path)


def prepare(repo, work):
    with TemporaryFile() as archive:
        subprocess.run(["git", "archive", PIN + ":" + CHECKPOINT], cwd=repo,
                       stdout=archive, check=True)
        archive.seek(0)
        subprocess.run(["tar", "-xf", "-", "-C", str(work)], stdin=archive, check=True)
    manifest = work / "SHA256SUMS.json"
    assert digest(manifest) == SOURCE_HASH
    source_files = json.loads(manifest.read_bytes())
    assert len(source_files) == 357
    for name, expected in source_files.items():
        assert digest(work / name) == expected, name
    sys.path.insert(0, str(work / EXPERIMENTS))
    import r26_conditional_verify as base
    import r26_dense_asymmetric as asymmetric
    raw, marks = base.global_lp.setup()
    profiles = (raw, marks, base.outer.profiles(), base.conditional.profiles(extended=True),
                asymmetric.profiles())
    profile_file = work / "profiles.tmp"
    profile_file.write_bytes(pickle.dumps(profiles, protocol=5))
    return digest(profile_file)


def check_band(name, work, profile_digest):
    assert name in BANDS
    experiments = work / EXPERIMENTS
    sys.path.insert(0, str(experiments))
    data = (work / "profiles.tmp").read_bytes()
    assert sha256(data).hexdigest() == profile_digest
    profiles = pickle.loads(data)
    spec = importlib.util.spec_from_file_location("packed_" + name, ROOT / name / "verify.py")
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    result = module.verify(experiments, profiles)
    assert result["pin"] == PIN and Fraction(result["target"]) == TARGET
    domain = result.get("closed_domain") or result.get("domain")
    assert domain is not None and tuple(map(Fraction,domain[:2])) == tuple(map(Fraction,DOMAINS[name]))
    return result


def main():
    if not __debug__:
        raise RuntimeError("Enable Python assertions for the exact comparisons.")
    for key in ("OPENBLAS_NUM_THREADS", "OMP_NUM_THREADS", "VECLIB_MAXIMUM_THREADS", "HIGHS_THREADS"):
        os.environ[key] = "1"
    sys.dont_write_bytecode = True
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument("--repo", type=Path, default=Path.cwd())
    ap.add_argument("--jobs", type=int, choices=(1,2,3,4), default=1)
    ap.add_argument("--receipt", type=Path, help="Write the exact component results after full success.")
    ap.add_argument("--band", choices=BANDS, help=argparse.SUPPRESS)
    ap.add_argument("--work", type=Path, help=argparse.SUPPRESS)
    ap.add_argument("--profile-sha256", help=argparse.SUPPRESS)
    args = ap.parse_args()
    if args.band:
        if args.work is None or args.profile_sha256 is None:ap.error("A component child needs the shared profiles and their digest.")
        result = check_band(args.band, args.work, args.profile_sha256)
        if args.receipt:
            save_json(args.receipt, result)
        print(args.band, json.dumps(result, default=str), flush=True)
        return
    manifest_path = ROOT / "MANIFEST.json"
    manifest = json.loads(manifest_path.read_bytes())
    for name, expected in manifest.items():
        assert digest(ROOT / name) == expected, name
    selection = json.loads((ROOT / "selection.json").read_bytes())
    assert selection["pin"] == PIN and Fraction(selection["target"]) == TARGET
    assert set(selection["component_manifests"]) == set(BANDS)
    for band in BANDS:
        assert digest(ROOT / band / "MANIFEST.json") == selection["component_manifests"][band]
    with TemporaryDirectory(prefix="levine-201-320-") as temp:
        work = Path(temp)
        profile_digest = prepare(args.repo.resolve(), work)
        print("Verified 357 checkpoint files and rebuilt profiles", profile_digest, flush=True)
        def launch(band):
            path = work / (band + "-result.json")
            subprocess.run([sys.executable, "-B", str(Path(__file__).resolve()), "--band", band,
                            "--work", str(work), "--profile-sha256", profile_digest, "--receipt", str(path)],
                           check=True)
            return json.loads(path.read_bytes())
        with ThreadPoolExecutor(max_workers=args.jobs) as pool:
            results = dict(zip(BANDS, pool.map(launch, BANDS)))
    counts = {
        "central": results["central_bands"]["bands"]["central"]["leaf_count"],
        "west": results["low_bands"]["leaf_count"], "east": results["high_bands"]["leaf_count"],
        "middle_far": results["far_bands"]["bands"]["middle"]["rows"],
        "far": results["far_bands"]["bands"]["far"]["rows"],
    }
    assert counts == selection["leaf_counts"], (counts, selection["leaf_counts"])
    assert results["far_bands"]["analytic_tail"]=="19/20"
    upper = (5 + TARGET) / 16
    assert upper == Fraction(1801, 5120)
    report = dict(complete=True, pin=PIN, target=str(TARGET), probability_upper=str(upper),
                  archive_manifest_sha256=digest(manifest_path), profile_sha256=profile_digest,
                  component_manifests=selection["component_manifests"], leaf_counts=counts,
                  total_leaves=sum(counts.values()), results=results)
    if args.receipt:save_json(args.receipt, report)
    print("All closed bands passed;", sum(counts.values()), "leaves. Probability upper", upper, flush=True)


if __name__ == "__main__":
    main()
