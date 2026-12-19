"""Connect rank-three replay modules to the signed classification.

Run after the low chart and replay generators. The kernel checks each
chart, every index lookup, and the exact list of indices against the
archive. Python only writes applications of those theorems.
"""
from pathlib import Path
import re


ROOT = Path(__file__).resolve().parents[2] / "Levine" / "RankThreeLowCharts"
NAMESPACE = "Levine.RankThreeLowCharts"


def balanced(parts, op):
    if len(parts) == 1:
        return parts[0]
    mid = len(parts) // 2
    left = balanced(parts[:mid], op)
    right = balanced(parts[mid:], op)
    return f"({op} {left} {right})"


def write(module, imports, body):
    lines = [f"import {NAMESPACE}.{source}" for source in imports]
    lines += ["", f"namespace {NAMESPACE}", "", "set_option maxHeartbeats 0",
              "set_option maxRecDepth 65536", "set_option Elab.async false", ""]
    lines += body + ["", f"end {NAMESPACE}", ""]
    target = ROOT / f"{module}.lean"
    text = "\n".join(lines)
    if not target.exists() or target.read_text() != text:
        target.write_text(text)


def main():
    pages, keys = [], []
    signed = 0
    for src in sorted(ROOT.glob("Data[0-9][0-9].lean")):
        page = src.stem[-2:]
        data = src.read_text()
        ids = [int(s) for s in re.findall(r"^def row(\d+) : Kernel.Table 3", data, re.M)]
        if not ids:
            raise ValueError(src)
        pages.append(page)
        keys.extend(ids)
        imports = ["Bridge"]
        proofs = []
        for k in ids:
            name = f"Replay{k:04d}"
            source = (ROOT / f"{name}.lean").read_text()
            if k == 17:
                source += (ROOT / "First17.lean").read_text()
            imports.append(name)
            indexed = f"def index{k} :" in data
            direct = f"index{k}.lookupStars" in source
            smaller = f"index{k}.findStars" in source
            if indexed != (direct or smaller) or (direct and smaller):
                raise ValueError(f"mismatched leaf test for row {k}")
            signed += indexed
            if smaller:
                imports[0] = "Insert"
                bridge = "of_insert"
                index = f"index{k}"
            else:
                bridge = "of_replay"
                index = f"(some index{k})" if indexed else "none"
            proofs.extend([
                f"private theorem result{k} : Row {k} :=",
                f"  {bridge} {k} (by decide) row{k} {index} (by kernel_check_true) tags{k} replay{k}",
                "",
            ])
        cases = "empty"
        for k in reversed(ids):
            cases = f"(cons result{k} {cases})"
        proofs.extend([f"def keys{page} : List ℕ := {ids}", "",
                       f"theorem rows{page} : Rows keys{page} :=", f"  {cases}"])
        write("Checked" + page, imports, proofs)
    if keys != sorted(set(keys)) or len(keys) != 656 or signed != 419:
        raise ValueError("unexpected chart census")
    indices = balanced(["keys" + p for p in pages], "List.append")
    assembled = balanced(["rows" + p for p in pages], "append")
    write("Registry", ["Checked" + p for p in pages],
          ["def indices : List ℕ :=", f"  {indices}", "",
           "theorem registry : Rows indices :=", f"  {assembled}"])
    print(f"{len(keys)} charts, {signed} with indexed leaves, {len(pages)} pages")


if __name__ == "__main__":
    main()
