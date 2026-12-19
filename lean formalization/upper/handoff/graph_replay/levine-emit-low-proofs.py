"""Regenerate exhaustive star searches using the archived chart data.

Run either beside assemble_low.py or from the repository root after staging
the discovery scripts. The active rows and terminal tests come directly from
the 55 Lean data pages. The assembly separately proves archive coverage.
"""
from pathlib import Path
import re

ROOT = Path(__file__).resolve().parents[2] / "Levine" / "RankThreeLowCharts"
if not ROOT.is_dir():
    ROOT = Path("lean formalization/upper/Levine/RankThreeLowCharts")
NAMESPACE = "Levine.RankThreeLowCharts"
OPTIONS = [f"namespace {NAMESPACE}", "open GraphCutSpan.Kernel",
           "set_option maxRecDepth 65536", "set_option maxHeartbeats 0",
           "set_option Elab.async false", ""]


def combined(names):
    if len(names) == 1:
        return names[0]
    q = len(names) // 2
    return f"(combine {combined(names[:q])} {combined(names[q:])})"


def chart_data():
    entries = []
    for path in sorted(ROOT.glob("Data[0-9][0-9].lean")):
        src = path.read_text()
        ids = re.findall(r"^def row(\d+) : Kernel.Table 3", src, re.M)
        entries.extend((int(k), path.stem, f"def index{k} :" in src) for k in ids)
    keys = [k for k, _, _ in entries]
    if keys != sorted(set(keys)) or len(keys) != 656 or sum(e[2] for e in entries) != 419:
        raise ValueError("Check chart data and the number of indexed rows")
    return entries


def generate(k, page, indexed):
    imports = ["import Levine.GraphSpanFlatGrow", "import Levine.Quotient.CensusBoolean",
               f"import {NAMESPACE}.{page}"]
    if indexed:
        imports.extend(["import Levine.RankThreeLowData", "import Levine.GraphSpanIndex"])
        terminal = f"(s : List Nat) := index{k}.lookupStars (RankThreeLowData.stars {k}) s"
    else:
        terminal = "(_ : List Nat) := false"
    lines = imports + [""] + OPTIONS + [
        f"def terminal{k} (_ : Nat) {terminal}", "",
        f"theorem tags{k} : row{k}.agrees = true := by kernel_check_true", "",
    ]
    parts = []
    for start in range(0, 64, 4):
        name = f"part{k}_{start}"
        parts.append(name)
        visibility = "" if (k, start) == (17, 0) else "private "
        lines.extend([
            f"{visibility}theorem {name} : Segment (row{k}.fastSlot terminal{k}) {start} {start+4} :=",
            f"  @segment _ {start} 4 (by kernel_check_true)"
        ])
        # Retain this small target to measure the first four root choices.
        if (k, start) == (17, 0):
            (ROOT / "First17.lean").write_text("\n".join(lines + ["", f"end {NAMESPACE}", ""]))
            lines = [f"import {NAMESPACE}.First17", ""] + OPTIONS
    lines.extend([
        "", f"theorem replay{k} : row{k}.run terminal{k} = true :=",
        f"  row{k}.run_of_fast_segment (by decide) terminal{k} (n:=64) (by decide) (by kernel_check_true) {combined(parts)}",
        "", f"end {NAMESPACE}", ""
    ])
    (ROOT / f"Replay{k:04}.lean").write_text("\n".join(lines))


if __name__ == "__main__":
    for entry in chart_data():
        generate(*entry)
