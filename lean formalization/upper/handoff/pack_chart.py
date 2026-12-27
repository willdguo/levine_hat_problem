"""Join the private parts of one archived Walsh chart for a single Lean run.

The generated file retains all declarations, in dependency order. Only the
import lines change. Check it with the same Lean version as the project.
Use --index to pack all the charts named in GraphBatchReplayed.lean.
No file in Levine is modified. Example from the upper project

    python3 -B handoff/pack_chart.py SignedPivot4_5857
    lake env lean -s131072 -j1 -R .lake/packed .lake/packed/Levine/ChartWalshData/SignedPivot4_5857.lean
"""
import argparse
from pathlib import Path
import re

ROOT = Path(__file__).resolve().parents[1]


def expand(name):
    if not re.fullmatch(r"SignedPivot[3456]_\d+", name):
        raise ValueError("expected SignedPivotR_K")
    root = "Levine.ChartWalshData." + name
    imports, sections, visited, visiting = {}, [], set(), set()

    def visit(module):
        if module in visited:
            return
        if module in visiting:
            raise ValueError(f"cycle through {module}")
        visiting.add(module)
        text = ROOT.joinpath(*module.split(".")).with_suffix(".lean").read_text()
        body = []
        for line in text.splitlines(keepends=True):
            header = re.fullmatch(r"import (Levine\.[\w.]+)", line.strip())
            if not header:
                if line.lstrip().startswith("import "):
                    raise ValueError(f"unexpected import in {module}")
                body.append(line)
                continue
            target = header[1]
            if target.startswith((root + "Parts.", root + "Batched.")):
                visit(target)
            else:
                imports[target] = None
        if "".join(body).strip():
            sections.append(f"-- {module}\n" + "".join(body))
        visited.add(module)
        visiting.remove(module)

    visit(root)
    prefix = "".join(f"import {i}\n" for i in imports)
    return prefix + "\n" + "\n".join(sections), len(visited)


def write_chart(name):
    text, count = expand(name)
    file = ROOT / ".lake" / "packed" / "Levine" / "ChartWalshData" / (name + ".lean")
    file.parent.mkdir(parents=True, exist_ok=True)
    file.write_text(text)
    return file, count


def replay_index():
    """Check that every replayed entry imports its original proof module."""
    source = (ROOT / "Levine" / "GraphBatchReplayed.lean").read_text()
    imports = re.findall(r"^import Levine\.ChartWalshData\.(\w+)$", source, re.M)
    entries = re.findall(r"⟨(\d+), (SignedPivot(\d+)_(\d+))\.checked⟩", source)
    found = {}
    for key, name, rank, suffix in entries:
        item = (int(rank), int(key))
        if item in found or suffix != key:
            raise ValueError(f"inconsistent replayed case {name}")
        found[item] = name
    if not found or len(found) != source.count(".checked⟩"):
        raise ValueError("unrecognized replayed entry")
    if sorted(imports) != sorted(found.values()):
        raise ValueError("replayed imports differ from the proof index")
    return found


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--index", action="store_true")
    parser.add_argument("name", nargs="*")
    args = parser.parse_args()
    if args.index == bool(args.name):
        parser.error("supply a list of names or --index")
    keys = replay_index().values() if args.index else args.name
    for key in keys:
        dest, n = write_chart(key)
        print(f"{n} source files -> {dest.relative_to(ROOT)}")
