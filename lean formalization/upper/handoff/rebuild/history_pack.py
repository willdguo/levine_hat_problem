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
