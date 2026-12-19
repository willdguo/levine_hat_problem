"""Evaluate price bounds on every syndrome in the same packed table.

Run this after the ordinary chart generator. The original prices, branch
directions and every non-price witness are retained. Any price outside
the numerical range of the parallel test will cause Lean to reject it.
"""
from argparse import ArgumentParser
from pathlib import Path
import re

HEADER = "import Levine.ChartWalshParallelSearch\n"
OUT = Path(__file__).resolve().parents[1] / "Levine" / "ChartWalshData"


def parallel(text):
    if text.startswith(HEADER):
        return text
    if "import Levine.ChartWalshPackedTrees" in text:
        raise ValueError("regenerate the ordinary witness first")
    ranks = set(re.findall(r"^private theorem valid_prices : fastValid ([456]) ", text, re.M))
    if len(ranks) != 1:
        raise ValueError("one rank per generated module is required")
    rank, = ranks
    if "Pivot.Mixed.check" in text:
        family = "Pivot.Mixed"
        old = "plan minors hints"
        new = "plan (.minors minors) hints"
        text = text.replace("(List.all_eq_true.mp valid_minors)", "valid_minors")
    elif "Pivot.Spaces.check" in text:
        family = "Pivot.Spaces"
        old, new = None, None
    elif "Pivot.check" in text:
        family = "Pivot"
        old, new = "plan hints", "plan .none hints"
        text = text.replace("valid_prices all_lifts", "valid_prices True.intro all_lifts")
    else:
        raise ValueError("unrecognized lift proof")

    if old:
        for method in ("check", "test"):
            args = old if family == "Pivot.Mixed" else rank + " " + old
            text = text.replace(f"{family}.{method} {args}", f"Pivot.Parallel.{method} {rank} {new}")
        text = text.replace(f"patterns{rank} {old} valid_prices", f"patterns{rank} {new} valid_prices")
    else:
        text = re.sub(r"Pivot\.Spaces\.(check|test) ([456]) plan (.+?) hints",
                      r"Pivot.Parallel.\1 \2 plan (.spaces \3) hints", text)
        text = re.sub(r"patterns([456]) plan (.+?) hints valid_prices",
                      r"patterns\1 plan (.spaces \2) hints valid_prices", text)
    text = text.replace(f"{family}.checked", "Pivot.Parallel.checked")
    if "Pivot.Parallel.check" not in text or family + ".check" in text:
        raise ValueError("incomplete conversion")
    return HEADER + text


if __name__ == "__main__":
    cli = ArgumentParser(description=__doc__)
    cli.add_argument("names", nargs="+", metavar="MODULE")
    for name in cli.parse_args().names:
        if not re.fullmatch(r"[A-Za-z0-9]+_[0-9]+", name):
            cli.error(f"invalid chart module {name!r}")
        path = OUT / (name + ".lean")
        path.write_text(parallel(path.read_text()))
