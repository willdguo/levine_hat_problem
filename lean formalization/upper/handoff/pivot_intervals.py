"""Subdivide the lift proof into intervals of the 67 syndrome images.

The estimate of interval size is a heuristic. The Lean theorem checks
coverage of the whole interval, including the images dismissed by the
mass test. For example, use python3 -B handoff/pivot_intervals.py m5/3545
"""
from argparse import ArgumentParser
import re

from adaptive_walsh import OUT, data
import compact_walsh
import mixed_walsh
import pivot_walsh


def ranges(text, limit):
    top = text.split("private def hints : Guide := #[", 1)[1].split("]", 1)[0]
    words = [int(s, 16) for s in top.split(",")]
    masks = (OUT.parent / "FourSubspaceData.lean").read_text().split("#[", 1)[1]
    masks = list(map(int, masks.split("]", 1)[0].split(",")))
    assert len(masks) == 67

    def size(i, degree):
        entry = (words[i//256] >> (32*(i%256))) & 0xffffffff
        if entry < 256 or entry % 256 == 0:
            return 1
        return 1 + sum(size(entry//256 + j, degree) for j in range(degree))

    a = total = 0
    for i, mask in enumerate(masks):
        cost = size(i, mask.bit_count())
        if i > a and total + cost > limit:
            yield a, i
            a = i
            total = 0
        total += cost
    yield a, 67


def combine(parts):
    if len(parts) == 1:
        return parts[0]
    m = len(parts)//2
    return f"(combine {combine(parts[:m])} {combine(parts[m:])})"


def split(text, limit):
    trial = re.search(r"private theorem all_lifts : (Pivot(?:\.(?:Mixed|Spaces))?)\.check (.+?) = true := by kernel_check_true", text)
    if not trial:
        raise ValueError("expected a single lift check")
    check, params = trial.groups()
    statements = ["open GraphCutSpan.Kernel ChartWalsh.Intervals", "",
                  f"private def testImage := atIndex ({check}.test {params})", ""]
    parts = []
    for a, b in ranges(text, limit):
        parts.append(f"part{a}")
        statements.extend([f"private theorem part{a} : Segment testImage {a} {b} :=",
                           f"  @segment _ {a} {b-a} (by kernel_check_true)"])
    statements.extend(["", f"private theorem all_lifts (p : FourSubspaces.Index) : {check}.test {params} p = true :=",
                       f"  ChartWalsh.Intervals.all {combine(parts)} p"])
    text = text[:trial.start()] + "\n".join(statements) + text[trial.end():]
    text = text.replace(f"  {check}.checked (", f"  {check}.checked_of_tests (")
    text = text.replace(" valid_minors all_lifts", " (List.all_eq_true.mp valid_minors) all_lifts")
    return "import Levine.ChartWalshIntervals\n" + text


if __name__ == "__main__":
    parser = ArgumentParser(description=__doc__)
    parser.add_argument("keys", nargs="+", metavar="[m|c|l|w]rank/index")
    parser.add_argument("--max-nodes", type=int)
    parser.add_argument("--stream", action="store_true")
    args = parser.parse_args()
    if args.max_nodes is None:
        args.max_nodes = 420 if args.stream else 1650
    rows, weights = data()
    for key in args.keys:
        tag = key[:1] if key.startswith(("m", "c", "l", "w")) else ""
        rank, k = map(int, key.removeprefix(tag).split("/"))
        kind, generate = {"m": ("Mixed", mixed_walsh.emit),
                          "c": ("Compact", compact_walsh.emit),
                          "l": ("LinearPivot", compact_walsh.emit),
                          "w": ("WeightedPivot", compact_walsh.emit),
                          "": ("Pivot", pivot_walsh.emit)}[tag]
        options = {"l": {"linear": True}, "w": {"weighted": True}}.get(tag, {})
        if args.stream:
            if tag not in ("c", "l", "w"):
                parser.error("--stream needs a compact, linear or weighted certificate")
            options["stream"] = True
            kind = "Stream" + kind
        generate(rows, weights, rank, k, **options)
        f = OUT / f"{kind}{rank}_{k}.lean"
        f.write_text(split(f.read_text(), args.max_nodes))
