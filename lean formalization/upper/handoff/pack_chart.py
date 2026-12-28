"""Join the private parts of one archived chart for a single Lean run.

Chart parts are included in dependency order. The eleven rank-six charts
with shared literal checks keep the original imports for those checks. Only the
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


def case(name):
    """Map an archive name to rank, index, source module and theorem."""
    entry = re.fullmatch(r"(?:SignedPivot[3456]|Mixed5|ForcedK4|Unsigned4)_(\d+)", name)
    if not entry:
        raise ValueError(f"unrecognized archive chart {name}")
    rank, key = int(name.split("_")[0][-1]), int(entry[1])
    if name.startswith("Unsigned4_"):
        family = f"Levine.RankFourUnsigned.Chart{key}"
        return rank, key, family + ".Checked", family + ".checked"
    return rank, key, "Levine.ChartWalshData." + name, "Levine.ChartWalshPrice." + name + ".checked"


def expand(name):
    _, _, root, _ = case(name)
    # These charts use literal checks that import some earlier chart parts.
    # Keep support imports intact when replaying their final declarations.
    split = name in {f"SignedPivot6_{k}" for k in
                     [8, 22, 37, 67, 110, 177, 210, 239, 240, 241, 440]}
    if name.startswith("Unsigned4_"):
        private = (root.removesuffix("Checked"),)
    else:
        private = tuple(root + suffix for suffix in ("Parts.", "Batched.", "CompactParts."))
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
            if target.startswith(private) and (not split or module == root):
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
    file = (ROOT / ".lake" / "packed").joinpath(*case(name)[2].split(".")).with_suffix(".lean")
    file.parent.mkdir(parents=True, exist_ok=True)
    file.write_text(text)
    return file, count


def replay_index():
    """Check that every replayed entry imports its original proof module."""
    source = (ROOT / "Levine" / "GraphBatchReplayed.lean").read_text()
    imports = re.findall(r"^import (Levine\.(?:ChartWalshData\.\w+|RankFourUnsigned\.Chart\d+\.Checked))$", source, re.M)
    entries = re.findall(r"⟨(\d+), (\w+|RankFourUnsigned\.Chart\d+)\.checked⟩", source)
    found = {}
    for key, term in entries:
        name = term.replace("RankFourUnsigned.Chart", "Unsigned4_")
        rank, suffix, _, _ = case(name)
        item = (rank, suffix)
        if item in found or suffix != int(key):
            raise ValueError(f"inconsistent replayed case {name}")
        found[item] = name
    if not found or len(found) != source.count(".checked⟩"):
        raise ValueError("unrecognized replayed entry")
    if sorted(imports) != sorted(case(name)[2] for name in found.values()):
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
