"""Group Walsh pilot proofs without changing their individual statements.

Run python3 -B handoff/pivot_groups.py 5/4106,3453,3979 from the upper
project. Prefix a group with m to include forbidden minor witnesses, or c for
compact binary equations and signed losses.
"""
from argparse import ArgumentParser
from pathlib import Path
from tempfile import TemporaryDirectory

from adaptive_walsh import OUT, data
import mixed_walsh
import compact_walsh
import pivot_walsh


def combine(rows, weights, group, out=OUT, stream=False):
    tag = group[:1] if group.startswith(("m", "c")) else ""
    rank, keys = group.removeprefix(tag).split("/")
    rank = int(rank)
    keys = list(map(int, keys.split(",")))
    if len(set(keys)) != len(keys) or rank not in (4, 5, 6):
        raise ValueError(group)
    kind, generate = {"m": ("Mixed", mixed_walsh.emit),
                      "c": ("Compact", compact_walsh.emit),
                      "": ("Pivot", pivot_walsh.emit)}[tag]
    if stream:
        if tag != "c":
            raise ValueError("only compact groups can use --stream")
        kind = "Stream" + kind
    options = {"stream": True} if stream else {}
    imports, entries = [], []
    with TemporaryDirectory() as tmp:
        for k in keys:
            generate(rows, weights, rank, k, Path(tmp), **options)
            src = (Path(tmp) / f"{kind}{rank}_{k}.lean").read_text()
            header, body = src.split("\n\n", 1)
            if not imports:
                imports.append(header)
            elif imports[0] != header:
                raise ValueError("inconsistent imports")
            entries.append(body.rstrip())
    name = f"{kind}Batch{rank}_{keys[0]}"
    (out / (name + ".lean")).write_text("\n\n".join(imports + entries) + "\n")


if __name__ == "__main__":
    parser = ArgumentParser(description=__doc__)
    parser.add_argument("groups", nargs="+", metavar="[m|c]rank/id,id,...")
    parser.add_argument("--stream", action="store_true")
    args = parser.parse_args()
    rows, weights = data()
    for group in args.groups:
        combine(rows, weights, group, stream=args.stream)
