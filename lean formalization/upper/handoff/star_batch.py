"""Regenerate a group of Walsh proofs, sharing the Lean imports.

For example, from the upper project run
    python3 -B handoff/star_batch.py 4/3357 2362 3544 3095
to compare the proposals to the checked-in module. Use --write for a new
group. This is discovery only. Check the resulting Lean module and the
axioms of its index before counting any of the cases.
"""
from argparse import ArgumentParser
from pathlib import Path
from tempfile import TemporaryDirectory

from adaptive_walsh import OUT, data
from star_walsh import emit


def propose(rank, keys):
    rows, weights = data()
    imports = ["import Levine.MiddleRankIndex"]
    bodies = []
    with TemporaryDirectory() as tmp:
        for key in keys:
            count = len(rows[rank, key][2])
            if count != 51 and (rank != 4 or count != 66):
                raise ValueError(f"unsupported image count {count} in {rank}/{key}")
            emit(rows, weights, rank, key, Path(tmp),
                 frames=count == 66, stacked_occupancy=count == 66,
                 priced_packets=True, share=True, orbit=True, image_orbits=True)
            path = Path(tmp) / f"SignedPivot{rank}_{key}.lean"
            namespace = "namespace Levine.ChartWalshPrice."
            header, body = path.read_text().split(namespace, 1)
            for line in header.splitlines():
                if line.strip() and line not in imports:
                    if not line.startswith("import "):
                        raise ValueError(f"unexpected header in {path}")
                    imports.append(line)
            bodies.append(namespace + body.strip())

    name = f"StarBatch{rank}_{keys[0]}"
    title = f"Levine.ChartWalshPrice.{name}"
    entries = ",\n  ".join(
        f"Verified.single (r := {rank}) (k := {k}) SignedPivot{rank}_{k}.checked"
        for k in keys
    )
    index = f"""namespace {title}
open MiddleRankIndex
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

def index : Verified {rank} := Verified.ofList [
  {entries}]

end {title}
"""
    return OUT / f"{name}.lean", "\n\n".join(["\n".join(imports), *bodies, index])


def main():
    parser = ArgumentParser(description=__doc__)
    parser.add_argument("first", metavar="RANK/ID")
    parser.add_argument("others", metavar="ID", type=int, nargs="*")
    parser.add_argument("--write", action="store_true")
    args = parser.parse_args()
    rank, first = map(int, args.first.split("/"))
    keys = [first, *args.others]
    if len(keys) != len(set(keys)):
        parser.error("duplicate ID")
    path, text = propose(rank, keys)
    if args.write:
        path.write_text(text)
    elif path.read_text() != text:
        raise SystemExit(f"proposal differs from {path.name}")
    print(path.name)


if __name__ == "__main__":
    main()
