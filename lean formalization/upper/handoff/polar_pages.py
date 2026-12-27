"""Divide large collections of parity certificates into smaller Lean files.

From the upper project use
    python3 -B handoff/polar_pages.py 6/65
to regenerate and compare the parity files. The original packed address i
goes to lane i // n of page i % n. Each use of Spaces.alternate consumes
one low address bit. Lean checks both the equations on each page and the
selection of the page from an address. Membership in the graph proof
index also requires a proof of the remainder of the chart.
"""
from argparse import ArgumentParser
from pathlib import Path
import re


def pages(source, log_size):
    """Return the original span and a reader for the interlaced pages."""
    match = re.search(r"private (?:noncomputable )?def fill := widen (\d+) (\d+) 0", source)
    if not match:
        raise ValueError("no packed parity system")
    w, old = map(int, match.groups())
    if not 0 <= log_size < old:
        raise ValueError("page sizes must be strictly below the original size")
    a = match.start()
    end = " casesByBlock noGraph\n"
    b = source.index(end, a) + len(end)
    batch = source[a:b]
    sig = re.search(r"private theorem (\w+)_ok : Pivot.Spaces.Safe (\d+) (\d+) \1 :=", batch)
    if not sig:
        raise ValueError("missing guard type")
    guard, r, k = sig.groups()
    n = 1 << (old - log_size)
    words = []

    def extract(m):
        raw = int(m[0], 16).to_bytes(2 << old, "little")
        words.append(raw)
        return f"@{len(words)-1}@"

    template = re.sub(r"0x[0-9a-f]+", extract, batch)
    for x, y in [(f"widen {w} {old} 0", f"widen {w} {log_size} 0"),
                 (f"masks {w} {old} [", f"masks {w} {log_size} ["),
                 (f"test {r} {k} {old} blocks", f"test {r} {k} {log_size} blocks"),
                 (f"a < {1 << old}", f"a < {1 << log_size}")]:
        if template.count(x) != 1:
            raise ValueError("unexpected packed proof format " + x)
        template = template.replace(x, y)

    def leaf(i):
        if not 0 <= i < n:
            raise IndexError(i)

        def read(m):
            raw = words[int(m[1])]
            here = bytearray(2 << log_size)
            here[::2] = raw[2*i::2*n]
            here[1::2] = raw[2*i + 1::2*n]
            return hex(int.from_bytes(here, "little"))

        return re.sub(r"@(\d+)@", read, template)

    return a, b, (int(r), int(k)), guard, n, leaf


def combine(rank, key, target, names):
    """Join the two halves first so the root inspects the low bit."""
    if len(names) < 2 or len(names) & (len(names) - 1):
        raise ValueError("expected at least two entries and a power of two")
    levels = []
    i = 0
    while len(names) > 1:
        half = len(names) // 2
        labels = []
        for x, y in zip(names[:half], names[half:], strict=True):
            label = target if half == 1 else f"half{i}"
            visibility = "" if half == 1 else "private "
            i += 1
            levels.append(f"""{visibility}noncomputable def {label} := Pivot.Spaces.alternate {x} {y}

{visibility}theorem {label}_ok : Pivot.Spaces.Safe {rank} {key} {label} :=
  Pivot.Spaces.Safe.alternate {x}_ok {y}_ok
""")
            labels.append(label)
        names = labels
    return "\n".join(levels)


HEADER = """open Adaptive SpaceCensus
open LocalDoubleCut.Polar.Batch
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

"""


def split(source, log_size=10, groups=16):
    """Return the chart importing its parity proof and the support files."""
    a, b, (r, k), guard, n, leaf = pages(source, log_size)
    if groups < 2 or n % groups or n // groups < 2:
        raise ValueError("need two or more groups and at least two pages per group")
    stem = f"Batch{r}_{k}"
    prefix = "Levine.ChartWalshPrice." + stem
    files, imports, names = {}, [], []
    for g in range(groups):
        tag = f"Part{g:02}"
        ns = prefix + "." + tag
        imports.append("import Levine.FixedSpaces." + stem + tag)
        names.append(tag + "." + guard)
        body, branches = [], []
        for i, ix in enumerate(range(g, n, groups)):
            name = f"Panel{i}"
            branches.append(name + "." + guard)
            body.append(f"namespace {name}\n\n{leaf(ix)}\nend {name}\n")
        body.append(combine(r, k, guard, branches))
        front = "import Levine.PolarBatchData\nimport Levine.ChartWalshLinear\n"
        files[stem + tag] = (front + f"\nnamespace {ns}\n" + HEADER
                             + "\n".join(body) + f"\nend {ns}\n")

    files[stem] = ("\n".join(imports) + f"\n\nnamespace {prefix}\n" + HEADER
                   + combine(r, k, guard, names) + f"\nend {prefix}\n")
    link = f"""private noncomputable def {guard} := {stem}.{guard}

private theorem {guard}_ok : Pivot.Spaces.Safe {r} {k} {guard} :=
  {stem}.{guard}_ok
"""
    return f"import Levine.FixedSpaces.{stem}\n" + source[:a] + link + source[b:], files


if __name__ == "__main__":
    parser = ArgumentParser(description=__doc__)
    parser.add_argument("chart")
    parser.add_argument("--output", type=Path, help="emit a fresh set of parity files here")
    args = parser.parse_args()
    from star_batch import propose, OUT

    rank, key = map(int, args.chart.split("/"))
    _, full = propose(rank, [key], compact=True, use_pages=False)
    shortened, files = split(full)
    dest = args.output or (OUT.parent / "FixedSpaces")
    if args.output:
        dest.mkdir(parents=True, exist_ok=True)
    for stem, text in files.items():
        path = dest / (stem + ".lean")
        if args.output:
            with path.open("x") as out:
                out.write(text)
        elif path.read_text() != text:
            raise ValueError(f"different parity proof at {path}")
    print(f"{len(files)} modules in {dest}, chart size {len(shortened.encode())} bytes")
