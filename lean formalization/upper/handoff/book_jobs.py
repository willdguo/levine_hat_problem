"""Partition the expensive checks in the 43 regenerated book ledgers.

Run from the upper project or any other working directory. By default this
reports assignments only. Use --run in one checkout per independent worker.
The final theorem still requires a single coherent Lake build.
"""
import argparse
from pathlib import Path
import re
import subprocess
import sys

ROOT = Path(__file__).resolve().parents[1]


def read(module):
    return ROOT.joinpath(*module.split(".")).with_suffix(".lean").read_text()


def jobs():
    """Give each independent page, endpoint tree or small check one owner."""
    base = "Levine.ResidualTransfers."
    rows = re.findall(r"^import Levine\.ResidualTransfers\.Row(\d+)$", read(base + "Complete"), re.M)
    if not rows or len(set(rows)) != len(rows):
        raise ValueError("missing or repeated residual rows")
    for row in rows:
        prices = base + "OrbitPrices" + row
        search = base + "OrbitSearch" + row
        if f"import {prices}\n" in read(base + "Row" + row):
            # The group is a shared dependency. The remaining numerical and
            # endpoint checks can be replayed in either order.
            dimension = int(re.search(r"last := (\d+)", read(base + "Data" + row))[1]) + 1
            total = int(re.search(r"theorem paid0to(\d+) :", read(prices))[1])
            packed = read(base + "OrbitData" + row).split("  routes := ", 1)[1]
            packets = [int(x, 16) for x in re.findall(r"\.leaf (0x[0-9a-f]+)", packed)]
            pages = re.findall(r"^import (Levine\.ResidualTransfers\.OrbitWindow\w+)$",
                               read(prices), re.M)
            first = 0
            for page in pages or [prices]:
                start, stop = map(int, re.search(r"theorem paid(\d+)to(\d+) :", read(page)).groups())
                if first != start or stop <= start or stop > total:
                    raise ValueError(f"nonconsecutive orbit window in {page}")
                first = stop
                direct = sum((packets[j // 128] >> (26 * (j % 128))) % (1 << 26) == 0
                             for j in range(start, stop))
                yield page, weight(dimension, direct) + stop - start - direct
            if first != total:
                raise ValueError(f"missing final window in {prices}")
            yield search, 256 * read(search).count("private def entry")
            continue
        check = base + "Check" + row
        source = read(check)
        pages = re.findall(r"^import (Levine\.BookPriceWindows\.\w+)$", source, re.M)
        if pages:
            for page in pages:
                statement = re.search(
                    r"check_(?:cached|tagged)_range \w+ \((\d+), \d+, base, ledger\) (\d+) \d+ (\d+)",
                    read(page),
                )
                if not statement:
                    raise ValueError(f"unrecognized window command in {page}")
                dimension, step, count = map(int, statement.groups())
                yield page, weight(dimension, step * count)
            tree = base + "Tree" + row
            if f"import {tree}\n" in source:
                # The number of saved positions approximates search volume.
                yield tree, 256 * read(tree).count("private def pos")
        else:
            statement = re.search(
                r"check_(?:cached_range|price_windows) arithmetic "
                r"\((\d+), \d+, base, ledger\) (\d+) (?:0 )?(\d+)",
                source,
            )
            if not statement:
                raise ValueError(f"unrecognized inline check in {check}")
            dimension, step, count = map(int, statement.groups())
            yield check, weight(dimension, step * count)


def weight(dimension, tickets):
    # Packed planes double with each extra dimension. A fixed component
    # represents the decoding and search work independent of plane width.
    return tickets * (2 + 2 ** max(dimension - 9, 0))


def partitions(n):
    if n < 1:
        raise ValueError("a positive number of workers is required")
    work = sorted(jobs(), key=lambda item: (-item[1], item[0]))
    if len({name for name, _ in work}) != len(work):
        raise ValueError("a page is imported by multiple residual ledgers")
    if n > len(work):
        raise ValueError(f"only {len(work)} independent jobs")
    loads = [0] * n
    groups = [[] for _ in range(n)]
    for name, cost in work:
        index = min(range(n), key=loads.__getitem__)
        loads[index] += cost
        groups[index].append(name)
    return groups


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--parts", type=int, required=True, help="number of independent workers")
    parser.add_argument("--part", type=int, help="select a worker, numbering from 1")
    parser.add_argument("--memory", type=int, default=2100, help="Lean memory limit in MiB")
    parser.add_argument("--run", action="store_true", help="run the selected part via serial_lean.py")
    args = parser.parse_args()
    if args.run and args.part is None:
        parser.error("--run requires --part")
    if args.part is not None and not 1 <= args.part <= args.parts:
        parser.error("--part must be between 1 and --parts")
    if args.memory < 1:
        parser.error("--memory must be positive")
    try:
        groups = partitions(args.parts)
    except ValueError as exc:
        parser.error(str(exc))
    for number, modules in enumerate(groups, 1):
        if args.part is not None and number != args.part:
            continue
        print(f"Worker {number}/{args.parts} receives {len(modules)} jobs", flush=True)
        if args.run:
            subprocess.run(
                [sys.executable, str(ROOT / "handoff" / "serial_lean.py"),
                 "--memory", str(args.memory), *modules],
                cwd=ROOT, check=True,
            )
        else:
            print(*modules, sep="\n")


if __name__ == "__main__":
    main()
