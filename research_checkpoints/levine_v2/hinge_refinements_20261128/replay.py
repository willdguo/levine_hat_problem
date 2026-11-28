"""Check the release hashes and replay the two Walsh refinements."""

import argparse
import hashlib
import json
from pathlib import Path
import subprocess
import sys


ROOT = Path(__file__).resolve().parent
PACKETS = {
    "concentration": "Levine_output_concentration_v1",
    "equality": "Levine_Walsh_hinge_equality_v1",
}


def verify_files():
    expected = json.loads((ROOT / "SHA256SUMS.json").read_text(encoding="utf-8"))
    for name, fingerprint in expected.items():
        actual = hashlib.sha256((ROOT / name).read_bytes()).hexdigest()
        if actual != fingerprint:
            raise SystemExit(f"SHA-256 mismatch for {name}")
    print(f"Verified {len(expected)} checkpoint files.", flush=True)


def run_packet(name):
    folder = ROOT / "sources_by_packet" / PACKETS[name]
    result = subprocess.run(
        [sys.executable, "-I", "experiments/verify.py"],
        cwd=folder, check=True, stdout=subprocess.PIPE, timeout=180,
    )
    if result.stdout != (folder / "EVIDENCE" / "replay.log").read_bytes():
        raise SystemExit(f"{name} replay differs from the archived transcript.")
    print(result.stdout.decode("utf-8"), end="", flush=True)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    actions = parser.add_subparsers(dest="action", required=True)
    actions.add_parser("verify", help="check the SHA-256 manifest")
    run = actions.add_parser("run", help="reproduce the exact finite calculations")
    run.add_argument("--packet", choices=PACKETS, help="run only the named verifier")
    args = parser.parse_args()
    verify_files()
    if args.action == "run":
        for name in ([args.packet] if args.packet else PACKETS):
            run_packet(name)


if __name__ == "__main__":
    main()
