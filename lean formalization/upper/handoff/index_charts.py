"""Build the Lean index from the named Walsh and graph modules.

Without arguments, check the active index byte for byte. Use --commands
to list the exact regeneration commands for the registered proofs. To add more
proofs, pass --add and a list of module stems, such as Pivot5_2502 or
PivotBatch5_4106. Use Chart5674 for a rank-four unsigned proof. Lean
infers every index bit from the type of the checked theorem.
"""
from argparse import ArgumentParser
from pathlib import Path
from collections import defaultdict
import re

ROOT = Path(__file__).resolve().parents[1] / "Levine"
FILE = ROOT / "ChartWalshData" / "PivotSelection.lean"


def source(name):
    if re.fullmatch(r"Chart[0-9]+", name):
        return f"RankFourUnsigned.{name}.Checked"
    if not re.fullmatch(r"(?:Pivot|Mixed|Polar|SignedPivot|(?:Stream)?(?:Compact|LinearPivot|WeightedPivot))(?:Batch)?[456]_[0-9]+", name):
        raise ValueError(f"unknown module {name}")
    return f"ChartWalshData.{name}"


def registered():
    text = FILE.read_text() if FILE.exists() else ""
    for path in re.findall(r"^import Levine\.(.+)$", text, re.M):
        if path != "MiddleRankIndex":
            yield path.split(".")[1]


def commands(names):
    calls = defaultdict(list)
    packed = []
    parallel = []
    quick = []
    for name in sorted(set(names)):
        src = source(name)
        if src.startswith("RankFourUnsigned."):
            calls["unsigned_charts"].append(name.removeprefix("Chart"))
            continue
        text = ROOT.joinpath(*src.split(".")).with_suffix(".lean").read_text()
        if text.startswith("import Levine.ChartWalshPackedTrees\n"):
            packed.append(name)
        if text.startswith("import Levine.ChartWalshParallelSearch\n"):
            parallel.append(name)
        if text.startswith("import Levine.ChartWalshSingleton\n"):
            parallel.append(name)
            quick.append(name)
        rows = re.findall(r"^namespace Levine\.ChartWalshPrice\.(Pivot|Mixed|Polar|SignedPivot|(?:Stream)?(?:Compact|LinearPivot|WeightedPivot))([456])_(\d+)$", text, re.M)
        kind, rank, _ = rows[0]
        key = rank + "/" + ",".join(k for _, _, k in rows)
        stream = kind.startswith("Stream")
        kind = kind.removeprefix("Stream")
        suffix = " --stream" if stream else ""
        sections = " --packed" if "import Levine.PolarSectionBatch\n" in text else ""
        if "import Levine.PolarSectionRates\n" in text:
            sections = " --packed-rates"
        if "import Levine.PolarSectionFast\n" in text:
            sections = " --fast-packets"
        if "import Levine.PolarSectionScores\n" in text:
            sections = " --priced-packets"
        if "import Levine.FixedSpaces." in text:
            sections += " --fixed"
        if "import Levine.LocalDoubleFiveFrame\n" in text:
            sections += " --five-frames"
        if "import Levine.ChartWalshPartialPrices\n" in text:
            sections += " --partial-prices"
        if "import Levine.LocalDoubleRosterSearch\n" in text:
            sections += " --sparse-occupancy"
        if "import Levine.LocalDoubleStackedSearch\n" in text:
            sections += " --stacked-occupancy"
        if "private theorem shared" in text:
            sections += " --share"
        if "import Levine.ChartWalshSymmetry\n" in text:
            sections += " --orbit"
        if "-- Generated with --small-sections." in text:
            sections += " --small-sections"
        if "import Levine.ChartWalshImageCases\n" in text:
            sections += " --image-orbits"
        if "import Levine.ChartWalshOrbitClosure\n" in text:
            sections += " --lift-orbits"
        if text.startswith("import Levine.ChartWalshPieces.R6K251Image"):
            calls["orbit_six"].append(key)
        elif text.startswith("import Levine.ChartWalshPageChoice\n"):
            calls["paged_walsh"].append(key)
        elif text.startswith("import Levine.ChartWalshPageEither\n"):
            calls["paged_walsh --guarded"].append(key)
        elif text.startswith("import Levine.LocalDoubleFrameSearch\n"):
            calls["star_walsh --frames" + sections].append(key)
        elif text.startswith("import Levine.LocalDoubleSixPage\n"):
            calls["star_walsh --six-pages" + sections].append(key)
        elif text.startswith("import Levine.LocalDoubleSix\n"):
            calls["star_walsh --six" + sections].append(key)
        elif text.startswith("import Levine.LocalDoubleFivePage\n"):
            calls["star_walsh --five" + sections].append(key)
        elif text.startswith("import Levine.LocalDoubleFive\n"):
            calls["star_walsh --contracted" + sections].append(key)
        elif text.startswith("import Levine.LocalDoubleFull\n"):
            calls["star_walsh --graphic" + sections].append(key)
        elif text.startswith(("import Levine.ChartWalshStarPacked\n", "import Levine.ChartWalshStarPages\n")):
            calls["star_walsh" + sections].append(key)
        elif text.startswith("import Levine.PolarBatchData\n"):
            wide = " --wide-intervals" if "private theorem wide0" in text else ""
            if "Pivot.Vertex.checked_of_split" in text:
                calls["batch_polar --vertex --vertex-split" + wide].append(key)
            elif "import Levine.ChartWalshVertexPrices\n" in text:
                calls["batch_polar --vertex --vertex-prices" + wide].append(key)
            elif "import Levine.ChartWalshVertexPlanes" in text:
                calls["batch_polar --vertex --planes"].append(key)
            elif "import Levine.ChartWalshVertex" in text:
                calls["batch_polar --vertex"].append(key)
            else:
                calls["batch_polar --signed" if kind == "SignedPivot" else "batch_polar"].append(key)
        elif text.startswith("import Levine.ChartWalshCombined\n"):
            calls["bundle_walsh"].append(key)
        elif text.startswith("import Levine.ChartWalshHybrid\n"):
            tag = {"Compact": "c", "LinearPivot": "l", "WeightedPivot": "w"}[kind]
            calls["bundle_walsh"].append(tag + key)
        elif "Batch" in name or "import Levine.ChartWalshIntervals" in text:
            cmd = "pivot_groups" if "Batch" in name else "pivot_intervals"
            calls[cmd + suffix].append({"Mixed": "m", "Compact": "c", "LinearPivot": "l", "WeightedPivot": "w", "Pivot": ""}[kind] + key)
        elif kind == "WeightedPivot":
            calls["compact_walsh --weighted" + suffix].append(key)
        elif kind == "LinearPivot":
            calls["compact_walsh --linear" + suffix].append(key)
        elif kind == "SignedPivot":
            calls["polar_walsh --signed"].append(key)
        else:
            calls[kind.lower() + "_walsh" + suffix].append(key)
    for cmd, keys in sorted(calls.items()):
        script, *arguments = cmd.split()
        print(f"python3 -B handoff/{script}.py", *arguments, *keys)
    if packed:
        print("python3 -B handoff/packed_pivot.py", *packed)
    if parallel:
        print("python3 -B handoff/parallel_pivot.py", *parallel)
    if quick:
        print("python3 -B handoff/quick_pivot.py", *quick)
    print("python3 -B handoff/index_charts.py")


def generate(names):
    inputs = sorted({source(name) for name in names})
    lines = ["import Levine.MiddleRankIndex"] + [f"import Levine.{path}" for path in inputs]
    lines.extend(["", "namespace Levine.MiddleRankIndex", "",
                  "def pivot : (r : ℕ) → Verified r"])
    proofs = {4: [], 5: [], 6: []}
    for path in inputs:
        body = ROOT.joinpath(*path.split(".")).with_suffix(".lean").read_text()
        if path.startswith("RankFourUnsigned."):
            proofs[4].append(path.removesuffix("Checked") + "checked")
            continue
        rows = re.findall(r"^namespace Levine\.ChartWalshPrice\.((?:Pivot|Mixed|Polar|SignedPivot|(?:Stream)?(?:Compact|LinearPivot|WeightedPivot))([456])_\d+)$",
                          body, re.M)
        if not rows:
            raise ValueError(f"no checked charts in {path}")
        for name, r in rows:
            proofs[int(r)].append("ChartWalshPrice." + name + ".checked")
    for r, entries in proofs.items():
        if entries:
            lines.append(f"  | {r} => Verified.ofList [")
            lines.append(",\n".join(f"      Verified.single {name}" for name in entries) + "]")
    lines.extend(["  | r => Verified.empty r", "", "end Levine.MiddleRankIndex", ""])
    return "\n".join(lines)


if __name__ == "__main__":
    cli = ArgumentParser(description=__doc__)
    cli.add_argument("--add", nargs="+", metavar="MODULE")
    cli.add_argument("--commands", action="store_true")
    args = cli.parse_args()
    names = list(registered()) + (args.add or [])
    text = generate(names)
    if args.add:
        FILE.write_text(text)
    elif not FILE.exists() or FILE.read_text() != text:
        raise SystemExit("index does not match registered modules")
    if args.commands:
        commands(names)
    else:
        print("Indexed", text.count("Verified.single"), "proofs")
