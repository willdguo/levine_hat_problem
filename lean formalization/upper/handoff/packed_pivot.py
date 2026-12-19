"""Use the proved packed transform in generated Pivot proof modules.

After running the usual chart generator, pass each module stem here.
Only the evaluation of the price tree changes. The statements used by
the geometric proof and the witness data are left intact.
"""
from argparse import ArgumentParser
from pathlib import Path
import re

HEADER = "import Levine.ChartWalshPackedTrees\n"
NAMES = {"Pivot": "check", "Pivot.Mixed": "mixedCheck", "Pivot.Spaces": "spaceCheck"}
OUT = Path(__file__).resolve().parents[1] / "Levine" / "ChartWalshData"


def packed(text):
    if text.startswith(HEADER):
        return text

    def whole(m):
        name = NAMES[m[1]]
        return (f"private theorem all_lifts : {m[1]}.check {m[2]} = true := by\n"
                f"  rw [← Pivot.PackedSearch.{name}_eq]\n"
                "  kernel_check_true")

    def interval(m):
        name = NAMES[m[1]].replace("Check", "Test").replace("check", "test")
        return f"private def testImage := atIndex (Pivot.PackedSearch.{name} {m[2]})"

    def join(m):
        name = NAMES[m[1]].replace("Check", "Test").replace("check", "test")
        return (m[0] + f" by\n  rw [← Pivot.PackedSearch.{name}_eq]\n  exact")

    prefix = r"(Pivot(?:\.(?:Mixed|Spaces))?)"
    text, groups = re.subn(r"private theorem all_lifts : " + prefix +
                           r"\.check (.+) = true := by kernel_check_true", whole, text)
    text, pieces = re.subn(r"private def testImage := atIndex \(" + prefix +
                           r"\.test (.+)\)", interval, text)
    text, joins = re.subn(r"private theorem all_lifts \(p : FourSubspaces.Index\) : " +
                          prefix + r"\.test (.+) p = true :=", join, text)
    if pieces != joins or not groups + pieces:
        raise ValueError("expected an ordinary or interval Pivot proof")
    return HEADER + text.replace("  exact\n  ChartWalsh.Intervals.all", "  exact ChartWalsh.Intervals.all")


if __name__ == "__main__":
    cli = ArgumentParser(description=__doc__)
    cli.add_argument("names", nargs="+", metavar="MODULE")
    for name in cli.parse_args().names:
        if not re.fullmatch(r"[A-Za-z0-9]+_[0-9]+", name):
            cli.error(f"invalid chart module {name!r}")
        path = OUT / (name + ".lean")
        path.write_text(packed(path.read_text()))
