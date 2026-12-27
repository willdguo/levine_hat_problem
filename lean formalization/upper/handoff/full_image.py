"""Prepare rank-four and rank-five charts with all 67 images.

From the upper project, print a suggested order or generate an example:

    python3 -B handoff/full_image.py --queue .lake/list-pending
    python3 -B handoff/full_image.py 4/29 5/2728 --chunk-kib 256

Output goes under .lake/full-image by default. For a split chart the
top-level SignedPivot module imports the last part. Each part imports
the preceding one. Check each module in order using Lean, then check
the axioms of Levine.ChartWalshPrice.SignedPivotR_K.checked. Generation
and --compare only check the packaging, never a mathematical claim.
"""
import argparse
from contextlib import redirect_stdout
from io import StringIO
from pathlib import Path
import re
from tempfile import TemporaryDirectory

from adaptive_walsh import data
from image_walsh import schedule
from star_walsh import emit


def priority(rows, line):
    """Prefer fewer three-dimensional images after symmetry reduction."""
    r, k = map(int, line.split("/"))
    if r in (4, 5) and len(rows[r, k][2]) == 67:
        with redirect_stdout(StringIO()):
            omit = schedule(r, k, 67)
        return r, 15 - sum(51 <= j < 66 for j in omit), 67 - len(omit), -rows[r, k][0], k


def split(text, byte_limit, page_limit):
    """Split only at declaration boundaries and restore the surrounding scopes.

    All declarations stay inside their chart namespace. Local helpers must
    be visible to the next module, as in the archived SignedPivot parts.
    """
    def closing(frame):
        return "end" if frame[0] == "section" else "end " + frame[0].split()[1]

    scope, heads, batch, chunks = [], [], [], []
    size = pages = 0
    for block in re.split(r"(?m)^(?=\S)", text):
        if not block.strip():
            continue
        line = block.splitlines()[0]
        if line.startswith("import "):
            heads.append(line)
            continue
        if line.startswith("namespace ") or line == "section":
            scope.append([line])
        elif line.startswith(("open ", "set_option ")):
            scope[-1].append(line)
        elif line == "end" or line.startswith("end "):
            if not scope or line != closing(scope.pop()):
                raise ValueError(f"scope mismatch at {line}")
        elif line.startswith(("private def ", "private noncomputable def ", "private theorem ", "theorem ")):
            page = re.match(r"private theorem page\d+ :", line) is not None
            length = len(block.encode())
            if size and (size + length > byte_limit or (page and pages >= page_limit)):
                batch.extend(map(closing, reversed(scope)))
                chunks.append("\n".join(batch) + "\n")
                batch = [cmd for frame in scope for cmd in frame]
                size = pages = 0
            size += length
            pages += page
            block = block.removeprefix("private ")
        elif not line.startswith("--"):
            raise ValueError(f"unexpected generated command {line[:80]}")
        batch.append(block.rstrip())
    if scope or not size or not heads:
        raise ValueError("incomplete chart")
    chunks.append("\n".join(batch) + "\n")
    chunks[0] = "\n".join(dict.fromkeys(heads)) + "\n\n" + chunks[0]
    return chunks


def modules(source, name, kib, pages):
    """Yield each source module in build order, including the chart wrapper."""
    base = "Levine.ChartWalshData." + name
    if not kib:
        yield base, source
        return
    prefix = ""
    for i, chunk in enumerate(split(source, kib * 1024, pages)):
        part = f"{base}Parts.Part{i:03d}"
        yield part, prefix + chunk
        prefix = f"import {part}\n"
    yield base, prefix


def generate(rows, weights, r, k, fixed=False):
    if r not in (4, 5) or len(rows[r, k][2]) != 67:
        raise ValueError(f"expected a rank-four or rank-five full image, got {r}/{k}")
    with TemporaryDirectory() as tmp:
        emit(rows, weights, r, k, Path(tmp), frames=r == 4, five_frames=r == 5,
             priced_packets=True, stacked_occupancy=True, share=True, orbit=True,
             image_orbits=True, lift_orbits=r == 4, fixed=fixed)
        source = (Path(tmp) / f"SignedPivot{r}_{k}.lean").read_text()
    if f"theorem checked : PhysicalChartRanks.Checked (Archive.basis {r} {k})" not in source:
        raise ValueError("missing chart theorem")
    return source


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("charts", nargs="*", metavar="RANK/ID")
    parser.add_argument("--queue", type=Path, help="list the full-image subset of GraphQueue output")
    parser.add_argument("--root", type=Path, default=Path(".lake/full-image"))
    parser.add_argument("--chunk-kib", type=int, default=0, help="target part size, zero keeps one file")
    parser.add_argument("--pages", type=int, default=2, help="maximum page checks per split module")
    parser.add_argument("--fixed", action="store_true", help="requires separate FixedSpaces proofs")
    parser.add_argument("--compare", action="store_true", help="compare to existing sources instead of writing")
    args = parser.parse_args()
    if bool(args.queue) == bool(args.charts):
        parser.error("supply --queue or one or more charts")
    if args.chunk_kib < 0 or args.pages < 1:
        parser.error("invalid chunk or page bound")
    rows, weights = data()
    if args.queue:
        order = (priority(rows, line) for line in args.queue.read_text().splitlines() if line.strip())
        for r, _, _, _, k in sorted(filter(None, order)):
            print(f"{r}/{k}")
        return
    for chart in args.charts:
        r, k = map(int, chart.split("/"))
        source = generate(rows, weights, r, k, args.fixed)
        files = [(args.root.joinpath(*mod.split(".")).with_suffix(".lean"), text)
                 for mod, text in modules(source, f"SignedPivot{r}_{k}", args.chunk_kib, args.pages)]
        if not args.compare and any(path.exists() for path, _ in files):
            parser.error(f"existing files for {chart}, use --compare or a fresh --root")
        for path, text in files:
            if args.compare:
                if path.read_text() != text:
                    raise ValueError(f"changed source {path}")
            else:
                path.parent.mkdir(parents=True, exist_ok=True)
                with path.open("x") as out:
                    out.write(text)
        print(f"{chart} {len(files)} files under {args.root}", flush=True)


if __name__ == "__main__":
    main()
