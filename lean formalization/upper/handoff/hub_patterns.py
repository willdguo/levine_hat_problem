"""Propose the hub stars of the four remaining masks over rank-six chart 251.

Lean checks the chart words, the cover of every noncentral slot, and the
indivisibility of each leaf in the subspace with central bit zero.
"""

from argparse import ArgumentParser
from collections import defaultdict
from pathlib import Path
from textwrap import fill

from fixed_space import space

OUTPUT = Path(__file__).resolve().parents[1] / "Levine" / "RankSixSigned" / "HubData.lean"
NORMALS = [0, 36, 52, 136]


def data(d):
    cuts = space(6, 251, (d,) if d else ())
    quiet = [w for w in cuts if not w & 2]
    classes = defaultdict(int)
    for edge in range(15):
        key = tuple((w >> edge) & 1 for w in quiet)
        classes[key] |= 1 << edge
    assert classes.pop((0,) * len(quiet)) == 2
    leaves = sorted(classes.values())
    choices = [w for w in cuts if w & 2 and not w & 16384]
    return sum(1 << i for i in cuts.values()), leaves, choices


def render():
    entries = {d: data(d) for d in NORMALS}
    body = """/-! Four explicit cut spaces, the proposed stars of their nonhub hats,
and the allowable first-hub stars in order of chart address. -/
namespace Levine.RankSixSigned

"""
    for j, name in enumerate(["hubMask", "hubLeaves", "hubChoices"]):
        typ = "Nat" if j == 0 else "List Nat"
        body += f"def {name} : Nat → {typ}\n"
        for d in NORMALS:
            value = entries[d][j]
            text = hex(value) if j == 0 else fill(str(value), width=96, subsequent_indent="      ")
            body += f"  | {d} => {text}\n"
        body += "  | _ => " + ("0" if j == 0 else "[]") + "\n\n"
    return body + "end Levine.RankSixSigned\n"


if __name__ == "__main__":
    parser = ArgumentParser(description=__doc__)
    parser.add_argument("--write", action="store_true")
    args = parser.parse_args()
    text = render()
    if args.write:
        OUTPUT.write_text(text)
    elif OUTPUT.read_text() != text:
        raise SystemExit(f"Mismatch at {OUTPUT}")
