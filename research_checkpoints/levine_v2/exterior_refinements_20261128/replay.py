"""Check release hashes and reproduce the exterior or price-interval certificates."""

import argparse
import hashlib
import json
from pathlib import Path
import subprocess
import sys


ROOT = Path(__file__).resolve().parent
PACKETS = {"exterior": "Levine_exterior_bound_v1", "price": "Levine_price_interval_v1"}


def verify_files():
    manifest = json.loads((ROOT/"SHA256SUMS.json").read_text(encoding="utf-8"))
    for name, expected in manifest.items():
        actual = hashlib.sha256((ROOT/name).read_bytes()).hexdigest()
        if actual != expected:
            raise SystemExit(f"SHA-256 mismatch for {name}")
    print(f"Verified {len(manifest)} checkpoint files.", flush=True)


def replay(name):
    folder = ROOT/"sources_by_packet"/PACKETS[name]
    result = subprocess.run([sys.executable, "-I", "-B", "experiments/verify.py"],
                            cwd=folder, stdout=subprocess.PIPE, check=True)
    if result.stdout != (folder/"EVIDENCE"/"replay.log").read_bytes():
        raise SystemExit(f"{name} replay differs from the archived transcript.")
    print(result.stdout.decode(), end="", flush=True)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    actions = parser.add_subparsers(dest="action", required=True)
    actions.add_parser("verify")
    run = actions.add_parser("run")
    run.add_argument("--packet", choices=PACKETS)
    args = parser.parse_args()
    verify_files()
    if args.action == "run":
        for name in ([args.packet] if args.packet else PACKETS):
            replay(name)


if __name__ == "__main__":
    main()
