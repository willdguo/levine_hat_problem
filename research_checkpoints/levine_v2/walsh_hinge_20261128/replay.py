"""Verify the checkpoint and reproduce its integer exterior comparison."""

import argparse
import hashlib
import json
import os
from pathlib import Path
import subprocess
import tempfile


ROOT = Path(__file__).resolve().parent
SOURCE = ROOT / "sources_by_packet" / "Levine_Walsh_hinge_v1" / "experiments"


def digest(path):
    value = hashlib.sha256()
    with path.open("rb") as stream:
        for block in iter(lambda: stream.read(1024 * 1024), b""):
            value.update(block)
    return value.hexdigest()


def verify_files():
    expected = json.loads((ROOT / "SHA256SUMS.json").read_text(encoding="utf-8"))
    for name, fingerprint in expected.items():
        if digest(ROOT / name) != fingerprint:
            raise SystemExit(f"SHA-256 mismatch for {name}")
    print(f"Verified {len(expected)} checkpoint files.", flush=True)


def replay(args):
    first, last = args.orbits
    if not 0 <= first <= last < 5380:
        raise SystemExit("The orbit range must satisfy 0 <= FIRST <= LAST < 5380.")
    with tempfile.TemporaryDirectory(prefix="levine-walsh-") as temporary:
        build = Path(temporary)
        catalogue = build / "catalogue"
        verifier = build / "verifier"
        for binary, name in [(catalogue, "r36_bellman_walsh_four_catalogue"),
                             (verifier, "r36_bellman_walsh_four")]:
            subprocess.run([args.cxx, "-O3", "-std=c++17", str(SOURCE / (name + ".cpp")),
                            "-o", str(binary)], check=True)
        generated = build / "quotients.txt"
        with generated.open("wb") as output:
            subprocess.run([str(catalogue)], stdout=output, check=True)
        if generated.read_bytes() != (SOURCE / "quotients.txt").read_bytes():
            raise SystemExit("Regenerated orbit catalogue differs from the archived one.")
        print("Reproduced all 5,380 quotient representatives.", flush=True)
        prices = SOURCE / "r36_bellman_walsh_four_prices.txt"
        subprocess.run([str(verifier), str(generated), str(prices),
                        str(first), str(last), str(args.active_count or 0)], check=True)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    commands = parser.add_subparsers(dest="action", required=True)
    commands.add_parser("verify", help="check the SHA-256 manifest")
    run = commands.add_parser("run", help="regenerate the catalogue and check the graphs")
    run.add_argument("--orbits", type=int, nargs=2, metavar=("FIRST", "LAST"),
                     default=(0, 5379), help="inclusive zero-based quotient indices")
    run.add_argument("--active-count", type=int, choices=(14, 15),
                     help="check only this many paid positions")
    run.add_argument("--cxx", default=os.environ.get("CXX", "c++"),
                     help="C++17 compiler executable")
    args = parser.parse_args()
    verify_files()
    if args.action == "run":
        replay(args)


if __name__ == "__main__":
    main()
