"""Check the checkpoint and its fixed inputs, or replay the proof from source."""

import argparse
import hashlib
import json
from pathlib import Path
import subprocess
import sys


ROOT = Path(__file__).resolve().parent
PACKET = ROOT / "sources_by_packet" / "Levine_physical_extensions_v1"
DEPENDENCIES = {
    "walsh_hinge_20261128": "8631de2af65b5d291a48e5268ef82f64334dcfbb1dd1afa0ec704f504ce57125",
    "exterior_refinements_20261128": "ee36efd49083066920b86e6b166e298477ffb16fd75baa9cb4bd785c1b08c3eb",
}


def fingerprint(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def verify_manifest(folder):
    files = json.loads((folder / "SHA256SUMS.json").read_text())
    for name, expected in files.items():
        if fingerprint(folder / name) != expected:
            raise SystemExit(f"SHA-256 mismatch for {folder.name}/{name}")
    return len(files)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("action", choices=("verify", "run"))
    args = parser.parse_args()
    count = verify_manifest(ROOT)
    for name, expected in DEPENDENCIES.items():
        folder = ROOT.parent / name
        if fingerprint(folder / "SHA256SUMS.json") != expected:
            raise SystemExit(f"Pinned input manifest differs for {name}")
        verify_manifest(folder)
    print(f"Verified {count} checkpoint files and both pinned input manifests.", flush=True)
    if args.action == "run":
        result = subprocess.run([sys.executable, "-I", "-B", PACKET / "experiments" / "verify.py"],
                                cwd=PACKET, stdout=subprocess.PIPE, check=True)
        if result.stdout != (PACKET / "EVIDENCE" / "replay.log").read_bytes():
            raise SystemExit("Replay differs from the archived transcript.")
        print(result.stdout.decode(), end="")


if __name__ == "__main__":
    main()
