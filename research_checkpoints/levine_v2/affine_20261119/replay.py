"""Verify the checkpoint file hashes or run the original mathematical verifier."""
import argparse
import hashlib
import json
import subprocess
import sys
from pathlib import Path


ROOT = Path(__file__).resolve().parent
PACKET = ROOT / "sources_by_packet" / "Levine_affine_upper_bound_v1"


def verify_files():
    records = json.loads((ROOT / "SHA256SUMS.json").read_text(encoding="utf-8"))
    for name, expected in records.items():
        path = ROOT / name
        with path.open("rb") as stream:
            digest = hashlib.sha256()
            for block in iter(lambda: stream.read(1024 * 1024), b""):
                digest.update(block)
        if digest.hexdigest() != expected:
            raise SystemExit(f"SHA-256 mismatch for {name}")
    print(f"Verified SHA-256 for {len(records)} checkpoint files.", flush=True)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    commands = parser.add_subparsers(dest="action", required=True)
    commands.add_parser("verify", help="check the archived bytes")
    run = commands.add_parser("run", help="verify the files and run the exact score comparison")
    run.add_argument("--part", nargs="+", help="select components of the original verifier")
    run.add_argument("--shard", type=int, nargs=2, metavar=("INDEX", "COUNT"),
                     help="select a zero-based shard of the requested central components")
    args = parser.parse_args()
    verify_files()
    if args.action == "verify":
        return
    cmd = [sys.executable, "-E", "-B", str(PACKET / "experiments/r32_unrestricted.py")]
    if args.part:
        cmd.extend(["--part", *args.part])
    if args.shard:
        cmd.extend(["--shard", *(str(n) for n in args.shard)])
    subprocess.run(cmd, cwd=PACKET, check=True)


if __name__ == "__main__":
    main()
