"""Use the verified singleton and column shortcuts on a split space proof.

The input is the output of pivot_intervals.py with the parallel price
test. This transformation leaves every price and endpoint equation intact.
"""
from argparse import ArgumentParser
import re

from parallel_pivot import OUT, HEADER as PARALLEL

HEADER = "import Levine.ChartWalshSingleton\nimport Levine.ChartWalshStripes\n"


def quick(text):
    if text.startswith(HEADER):
        return text
    if not text.startswith(PARALLEL) or "import Levine.ChartWalshIntervals" not in text:
        raise ValueError("expected a parallel interval proof")
    if text.count("plan (.spaces ") != 3:
        raise ValueError("expected a single space proof")
    text = re.sub(r"plan \(\.spaces (.+?)\) hints", r"plan \1 hints", text)
    text = text.replace("Pivot.Parallel.", "Pivot.Parallel.Quick.")
    text = text.replace("evidence.fast scores", "evidence.cached scores")
    text = text.replace("Pivot.Stream.fast_safe", "Pivot.Stream.cached_safe")
    return HEADER + text.removeprefix(PARALLEL)


if __name__ == "__main__":
    cli = ArgumentParser(description=__doc__)
    cli.add_argument("names", nargs="+", metavar="MODULE")
    for name in cli.parse_args().names:
        if not re.fullmatch(r"[A-Za-z0-9]+_[0-9]+", name):
            cli.error(f"invalid chart module {name!r}")
        path = OUT / (name + ".lean")
        path.write_text(quick(path.read_text()))
