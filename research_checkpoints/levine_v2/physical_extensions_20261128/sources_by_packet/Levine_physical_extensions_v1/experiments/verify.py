"""Recompute the catalogue, physical compatibility checks and probability bound."""

from pathlib import Path
import subprocess
import sys

HERE = Path(__file__).resolve().parent
PREVIOUS = (HERE.parents[3] / "exterior_refinements_20261128" / "sources_by_packet"
            / "Levine_exterior_bound_v1" / "experiments")


def main():
    for name in ("oriented_shapes.json", "raw_weights.txt", "verify_shapes.py"):
        if (HERE / "catalogue_reference" / name).read_bytes() != (PREVIOUS / name).read_bytes():
            raise SystemExit(f"Catalogue input differs from the pinned exterior checkpoint: {name}")
    for script in (HERE / "verify_catalogue.py", PREVIOUS / "verify_triangle.py",
                   PREVIOUS / "verify_projected.py", HERE / "verify_anchors.py",
                   HERE / "verify_cycles.py", HERE / "verify_book.py", HERE / "verify_bound.py"):
        subprocess.run([sys.executable, "-I", "-B", str(script)], check=True)


if __name__ == "__main__":
    main()
