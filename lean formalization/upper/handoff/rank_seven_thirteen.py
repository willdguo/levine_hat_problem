"""Emit the two exterior prices and Walsh witnesses for rank 7, row 13.

All data is checked against the published Lean archive. This script uses
only Python integer arithmetic and the archived list of quotient bases.
"""
from pathlib import Path
import re
import tarfile


HERE = Path(__file__).resolve().parent
ROOT = HERE.parent / "Levine"
OUT = ROOT / "RankSevenThirteen"
WEIGHTS = [[8, 1, 1, 8, 8, 1, 1, 0, 8, 1, 1, 8, 8, 1, 1], [1] * 15]


def span(vectors):
    words = [0]
    for v in vectors:
        words += [t ^ v for t in words]
    return words


def section(q):
    return ((q & 1) << 2) | ((q & 14) << 3) | ((q & 2032) << 4)


def walsh(xs):
    ys = xs[:]
    step = 1
    while step < len(ys):
        for lo in range(0, len(ys), 2 * step):
            for i in range(lo, lo + step):
                a, b = ys[i], ys[i + step]
                ys[i], ys[i + step] = a + b, a - b
        step *= 2
    return ys


def pack(words, bits):
    assert all(0 <= x < 1 << bits for x in words)
    return sum(x << (bits * i) for i, x in enumerate(words))


def pairs(xs):
    if len(xs) == 1:
        return str(xs[0])
    return "(" + pairs(xs[::2]) + "," + pairs(xs[1::2]) + ")"


def tree(xs, bits=64):
    if len(xs) == 16:
        return f"  (.leaf {hex(pack(xs, bits))})"
    mid = len(xs) // 2
    return f"  (.fork {len(xs).bit_length()-6}\n{tree(xs[:mid], bits)}\n{tree(xs[mid:], bits)})"


def cache(j, gains, out=OUT):
    # Use the same sequence of checked butterfly identities as row 15.
    text = (ROOT / "RankSevenFifteen" / f"Cache{j}.lean").read_text()
    text = text.replace("RankSevenFifteen", out.name).replace("RankSeven.Fifteen", "RankSeven." + out.name.removeprefix("RankSeven"))
    text = text.replace("unfold cacheOK spectrum", "unfold cacheOK ChartWalsh.spectrum")
    text = re.sub(r"(private def raw : Table 11 := ).*", lambda m: m[1] + pairs(gains), text)

    def table(m):
        depth, residue = int(m[2]), int(m[3])
        return m[1] + pairs(walsh(gains[residue::1 << depth]))

    text, count = re.subn(r"(private def out(\d+)_(\d+) : Table \d+ := ).*", table, text)
    assert count == 15
    (out / f"Cache{j}.lean").write_text(text)


def main():
    OUT.mkdir(exist_ok=True)
    with tarfile.open(HERE / "rank-seven-replay.tar.gz") as archive:
        raw = archive.extractfile("levine-sharp-catalogue-16-5/quotients.data").read().decode()
    row = [list(map(int, line.split())) for line in raw.splitlines() if line.startswith("7 ")][13]
    assert row[:2] == [7, 424]
    basic = [21845, 26214, 30840, 32640]
    simplex = span(basic)[1:]
    cuts = span(basic + list(map(section, row[2:])))
    prices = []
    spectra = []
    for j, weights in enumerate(WEIGHTS):
        edges = [sum(w for s, w in zip(simplex, weights) if (s >> e) & 1) for e in range(15)]
        def cost(c):
            return sum(w for e, w in enumerate(edges) if (c >> e) & 1)
        tops = [max(cost(c & s) for s in simplex) for c in cuts]
        gains = [16 * sum(weights) - 5 * z for z in tops]
        spectra.append(walsh(gains))
        prices.append(f"def ext{j} : Certificate := ⟨{hex(pack(weights,16))}, {hex(pack(tops,32))}⟩")
        cache(j, gains)
    values = [0]
    for depth in range(12):
        for start in range(1 << depth):
            minima = [min(w[start::1 << depth]) + 262144 for w in spectra]
            assert all(0 <= x <= 524288 for x in minima)
            values.append(pack(minima, 32))
    assert len(values) == 4096
    (OUT / "Bank.lean").write_text(f"""import Levine.RankSevenLiftBatch.Bank
import Levine.SevenProductPacked

/-! Two prices suffice for this row. Repeat the second price in the six
remaining lanes so that we can reuse the seven-price kernel checker. -/
namespace Levine.RankSeven.Thirteen
open SevenProduct

private def blocks : SpaceCensus.CensusTable.Tree ℕ :=
{tree(values)}

def atWord (i : Fin 4096) : ℕ :=
  let v := (blocks.get (i.val / 16) >>> (64 * (i.val % 16))) % (2^64)
  (v % (2^32) + (v >>> 32) * (Fifteen.ones-1)) % (2^224)

def prices : LiftBatch.PriceBank :=
  ⟨fun i => atWord ⟨i % 4096, Nat.mod_lt _ (by decide)⟩, fun _ => Nat.mod_lt _ (by decide)⟩

def lane (j : Fin 7) : Fin 7 := if j = 0 then 0 else 1

def lower (j : Fin 7) (i : ℕ) : ℤ :=
  (Packed.digit (prices.word i) (lane j).val : ℤ) - Fifteen.bias

end Levine.RankSeven.Thirteen
""")
    (OUT / "Values.lean").write_text(f"""import Levine.RankSevenThirteen.Bank
import Levine.ChartWalshPrice
import Levine.ChartWalshCache

namespace Levine.RankSeven.Thirteen
open PhysicalCutMasks.Exterior

scoped instance (n : ℕ) : OfNat (Quotient.Table 0) n := ⟨(n : ℤ)⟩
scoped instance : Neg (Quotient.Table 0) := ⟨Int.neg⟩

{prices[0]}

{prices[1]}

def model (j : Fin 7) : Certificate := if j = 0 then ext0 else ext1

def gain (j : Fin 7) := ChartWalshPrice.profit (model j)

end Levine.RankSeven.Thirteen
""")


if __name__ == "__main__":
    main()
