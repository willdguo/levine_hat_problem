#!/usr/bin/env python3
"""Write a complete Lean replay for a smaller book-pair ledger.

Every singleton and every pair remains available for covering cheap branches.
For longer prefixes only the entries used by a guided subtree are included.
The smaller table is a new candidate certificate. All of its prices, rank
checks, tail bounds and search branches are independently checked in Lean.
"""
import argparse
from pathlib import Path
import re
from tempfile import TemporaryDirectory

import book_orbits
import book_subtrees
from book_symmetry import ledger


def retained(row, root, dependencies):
    _, _, cells = ledger(row, raw_tickets=True)
    # A two-edge key consists of the leading 1 and two eleven-bit digits.
    needed = {key for key in cells if key < 2**23}

    def add(prefix):
        if len(prefix) < 2:
            return
        key = 1
        for u, a, b in reversed(prefix):
            key = 2048 * key + 256 * u + 16 * a + b
        needed.add(key)

    def record(node):
        add(node.pre)
        for child in node.children:
            record(child)
        for _, child, _ in node.moves:
            add(child)

    record(root)
    for node in dependencies.values():
        record(node)
    assert needed <= cells.keys()
    print(f"Row {row} keeps {len(needed)} of {len(cells)} joint entries")
    return {key: value for key, value in cells.items() if key in needed}


def proposal(row, cells, group_size):
    # No slot selectors are needed in the new table. Guided search supplies
    # those choices and checks each one belongs to the remaining slots.
    words = [(k << 35) + z for k, z in cells.items()]
    pages = [book_orbits.packet(words[j:j+16], 128) for j in range(0, len(words), 16)]
    headers, body = book_orbits.grouped(pages, "cutGroup", group_size)
    ns = f"Levine.BookPair.ResidualTransfers.Row{row:04d}"
    return f"""import Levine.ResidualTransfers.Data{row:04d}

namespace {ns}
open PriceSearch
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

{headers}def cutLedger : PriceLedger :=
  {{ ledger with
    jointCount := {len(words)}
    joints := #[]
    jointTree := some ({body}) }}

end {ns}
"""


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("row", type=int)
    parser.add_argument("--directory", type=Path, required=True)
    parser.add_argument("--minimum", type=int, default=16)
    parser.add_argument("--limit", type=int, default=320)
    parser.add_argument("--cap", type=int, default=1100)
    parser.add_argument("--page-size", type=int, default=8192)
    parser.add_argument("--group-size", type=int, help="maximum packets per named subtree")
    args = parser.parse_args()
    if args.group_size is not None and args.group_size < 2:
        parser.error("require at least two packets per group")
    row = args.row
    if args.minimum < 2 or args.limit < 2 or args.cap < args.limit or args.page_size < 1:
        parser.error("require minimum and limit ≥ 2, cap ≥ limit and positive page size")
    root = book_subtrees.tree(row, 1 << 60)
    replay = book_subtrees.regroup(row, root, args.minimum)
    cells = retained(row, *replay[:2])
    tag = f"{row:04d}"
    target = args.directory
    target.mkdir(parents=True, exist_ok=True)
    (target / f"CutData{tag}.lean").write_text(proposal(row, cells, args.group_size))

    with TemporaryDirectory() as temporary:
        stage = Path(temporary)
        single_count = sum(len(slot) for slot in ledger(row)[2])
        packed = ["--integer-pages"] if single_count <= args.page_size < single_count + len(cells) else []
        book_orbits.main([str(row), "--directory", str(stage), "--compact", "--fast",
                          *packed, "--page-size", str(args.page_size)], retained=cells)
        book_subtrees.main([str(row), "--reorder", "--minimum", str(args.minimum),
                            "--limit", str(args.limit), "--cap", str(args.cap),
                            "--guided", str(stage / f"GuideData{tag}.lean"),
                            "--out", str(stage / f"OrbitSearch{tag}.lean"),
                            "--row-proof", str(stage / f"Row{tag}.lean")],
                           replay=replay, retained_keys=cells, group_size=args.group_size)
        for path in sorted(stage.glob("*.lean")):
            text = path.read_text().replace(f"import Levine.ResidualTransfers.Data{tag}",
                                            f"import Levine.ResidualTransfers.CutData{tag}")
            # Preserve the field name of Packed.Route while changing its value.
            text = re.sub(r"\bledger\b(?! :=)", "cutLedger", text)
            (target / path.name).write_text(text)


if __name__ == "__main__":
    main()
