"""Emit an unsigned, exhaustive star-cover certificate for a rank-four chart.

The search for a short list of marks is untrusted. Lean reconstructs the
chart, checks those marks and proves the traversal from scratch. For
example, from the upper project run python3 -B handoff/unsigned_charts.py 5674.
"""
from argparse import ArgumentParser
from collections import Counter
from functools import cache

from middle_rows import ROOT, SIMPLEX, entries, exterior, section, span

FULL = 32767


def bitplane(values):
    return sum(int(x) << j for j, x in enumerate(values))


def address(words):
    """Choose eight edge positions separating all addresses."""
    pivots = []
    rows = [0] * len(words)
    for e in range(15):
        step = [x | (((t >> e) & 1) << len(pivots)) for t, x in zip(words, rows)]
        if len(set(step)) > len(set(rows)):
            rows = step
            pivots.append(e)
    assert len(pivots) == 8 and sorted(rows) == list(range(256))
    packed = sum(j << (8*x) for j, x in enumerate(rows))
    offset = " + ".join(f"(((t >>> {p}) % 2) <<< {j})" for j, p in enumerate(pivots))
    return f"fun t => ⟨({hex(packed)} >>> (8*({offset}))) % 256, Nat.mod_lt _ (by decide)⟩"


def select_marks(words, families, peaks, wins):
    """Greedily cover all surviving cut spaces by marked inequalities."""
    full = 1 << words.index(FULL) if FULL in words else 0

    @cache
    def extend(space, x):
        if (space >> x) & 1:
            return space
        result = space
        while space:
            i = (space & -space).bit_length() - 1
            result |= 1 << (i ^ x)
            space &= space - 1
        return result

    @cache
    def possible(closed):
        if closed == FULL:
            return True
        e = ((closed+1) & (FULL ^ closed)).bit_length()-1
        return any(not (t & closed) for t, _ in families[e])

    # Select marks on entire cut spaces. If two finished graphs have
    # the same space we can use the same inequality for both.
    seen = set()
    counts = Counter()

    def terminal(space):
        if space in seen:
            return
        seen.add(space)
        if space & full or any(not ((space >> i) & 65535) for i in range(0, 256, 16)):
            return
        n = space.bit_count()
        total = sum((v & space).bit_count() << j for j, v in enumerate(peaks))
        hit = int(total <= 6*n)
        for e, plane in enumerate(wins, 1):
            if 5*(total + (plane & space).bit_count()) <= 32*n:
                hit |= 1 << e
        if not hit:
            raise ValueError(f"cut space {hex(space)} needs another certificate")
        counts[hit] += 1

    def search(once, closed, lower, space):
        if closed == FULL:
            terminal(space)
            return
        e = ((closed+1) & (FULL ^ closed)).bit_length()-1
        for t, x in families[e]:
            if t < lower or closed & t:
                continue
            new = closed | (once & t)
            if possible(new):
                search(once ^ t, new, 0 if new >> e & 1 else t, extend(space, x))

    search(0, 0, 0, 1)
    marks = []
    while counts:
        j = max(range(16), key=lambda i: sum(v for k, v in counts.items() if k >> i & 1))
        marks.append(j)
        counts = {k: v for k, v in counts.items() if not (k >> j & 1)}
    return marks


def join(parts):
    if len(parts) == 1:
        return parts[0]
    h = len(parts) // 2
    return f"(combine {join(parts[:h])} {join(parts[h:])})"


def emit(k):
    if not 0 <= k < len(entries(4)):
        raise ValueError(k)
    words = [section(q) ^ a for q in span(entries(4)[k]) for a in SIMPLEX]
    families = [[(t, i) for i, t in enumerate(words) if t & -t == 1 << e] for e in range(15)]
    assert len(families[0]) == 128
    scores = [exterior(t) for t in words]
    peaks = [bitplane(x >> j & 1 for x, _ in scores) for j in range(4)]
    wins = [bitplane(x >> j & 1 for _, x in scores) for j in range(15)]
    marks = select_marks(words, families, peaks, wins)
    print(k, marks, flush=True)
    folder = ROOT / "RankFourUnsigned" / f"Chart{k}"
    folder.mkdir(parents=True, exist_ok=True)
    name = f"RankFourUnsigned.Chart{k}"
    options = f"""namespace Levine.{name}
open GraphCutSpan GraphCutSpan.Kernel
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false"""
    pairs = ",\n  ".join(str(xs) for xs in families)
    full = f"some {words.index(FULL)}" if FULL in words else "none"
    prices = ", ".join(f"({a}, {hex(wins[a-1]) if a else 0})" for a in marks)
    data = f"""import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean

{options}

private def slots : Array (List (Nat × Fin 256)) := #[
  {pairs}]

def table : Table 4 where
  bucket := fun e => slots[e]?.getD []
  chart := {{
    family := fun e => (slots[e]?.getD []).map Prod.fst
    tag := {address(words)}
    full := {full}
    peaks := ⟨{', '.join(map(hex, peaks))}⟩
    marks := [{prices}] }}

def stop (_ : Nat) (_ : List Nat) := false

theorem tags : table.agrees = true := by kernel_check_true
theorem formed : table.wellFormed = true := by kernel_check_true

end Levine.{name}
"""
    (folder / "Data.lean").write_text(data)
    parts = []
    for i in range(0, 128, 16):
        proofs = []
        keys = []
        for j in range(i, i+16, 2):
            keys.append(f"test{j}")
            proofs.append(f"""private theorem test{j} : Segment (table.fastSlot stop) {j} {j+2} :=
  @segment _ {j} 2 (by kernel_check_true)""")
        parts.append(f"range{i}")
        text = f"import Levine.{name}.Data\n\n{options}\n\n" + "\n\n".join(proofs)
        text += f"""

theorem range{i} : Segment (table.fastSlot stop) {i} {i+16} :=
  {join(keys)}

end Levine.{name}
"""
        (folder / f"Range{i}.lean").write_text(text)
    imports = "\n".join(f"import Levine.{name}.Range{i}" for i in range(0, 128, 16))
    (folder / "Valid.lean").write_text(f"""import Levine.{name}.Data
import Levine.GraphSpanUnsigned
import Levine.Quotient.Archive.Dims4

{options}
open SpaceCensus

theorem valid : table.chart.valid {k} = true := by kernel_check_true

theorem of_search (proof : Segment (table.fastSlot stop) 0 128) :
    PhysicalChartRanks.Checked (Archive.basis 4 {k}) := by
  exact table.unsigned (by decide) (Archive.dims4 {k} (by decide) (by decide)) valid tags
    formed (n:=128) (by decide) proof

end Levine.{name}
""")
    (folder / "Checked.lean").write_text(f"""import Levine.{name}.Valid
{imports}

{options}
open SpaceCensus

theorem checked : PhysicalChartRanks.Checked (Archive.basis 4 {k}) :=
  of_search {join(parts)}

end Levine.{name}
""")


if __name__ == "__main__":
    parser = ArgumentParser(description=__doc__)
    parser.add_argument("charts", nargs="+", type=int)
    for chart in parser.parse_args().charts:
        emit(chart)
