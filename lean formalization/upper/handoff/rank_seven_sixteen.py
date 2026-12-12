"""Build the Walsh witnesses for rank seven, archive row 16.

Two exterior prices are used for all lifts. The third price counts
vertex stars and uses the minimum cut rank for the chosen image.
"""
from pathlib import Path
import tarfile
from rank_seven_thirteen import HERE, ROOT, span, section, walsh, pack, tree, cache

OUT = ROOT / "RankSevenSixteen"
WEIGHTS = [[1, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1],
           [2, 1, 1, 0, 0, 1, 1, 0, 0, 1, 1, 2, 2, 1, 1]]


def words(index=16, mass=424):
    with tarfile.open(HERE / "rank-seven-replay.tar.gz") as archive:
        raw = archive.extractfile("levine-sharp-catalogue-16-5/quotients.data").read().decode()
    row = [list(map(int, line.split())) for line in raw.splitlines() if line.startswith("7 ")][index]
    assert row[:2] == [7, mass]
    basic = [21845, 26214, 30840, 32640]
    return span(basic + list(map(section, row[2:])))


def table(cuts, exteriors=WEIGHTS):
    prices = []
    gains = []
    for j, weights in enumerate(exteriors):
        edges = [sum(w for s, w in zip(cuts[1:16], weights) if (s >> e) & 1) for e in range(15)]
        def cost(c):
            return sum(w for e, w in enumerate(edges) if (c >> e) & 1)
        tops = [max(cost(c & s) for s in cuts[1:16]) for c in cuts]
        gains.append([16 * sum(weights) - 5 * z for z in tops])
        prices.append(f"def ext{j} : Certificate := ⟨{hex(pack(weights,16))}, {hex(pack(tops,32))}⟩")
    star = [min(0, (c & ~(1 << 11)).bit_count() - 4) for c in cuts]
    for rank in (8, 7):
        gains.append([4 * (rank + 1) - 29] + star[1:])
    return prices, gains


def generate(index=16, name="Sixteen", out=OUT, exteriors=WEIGHTS, mass=424):
    out.mkdir(exist_ok=True)
    certificates, gains = table(words(index, mass), exteriors)
    spectra = [walsh(g) for g in gains]
    for j, g in enumerate(gains):
        cache(j, g, out)
    values = [0]
    for depth in range(12):
        for start in range(1 << depth):
            minima = [min(w[start::1 << depth]) + 262144 for w in spectra]
            assert all(0 <= x <= 524288 for x in minima)
            values.append(pack(minima, 32))
    assert len(values) == 4096
    (out / "Bank.lean").write_text(f"""import Levine.RankSevenLiftBatch.Bank
import Levine.SevenProductPacked

namespace Levine.RankSeven.{name}
open SevenProduct

private def blocks : SpaceCensus.CensusTable.Tree ℕ :=
{tree(values,128)}

def raw (i : Fin 4096) : ℕ :=
  (blocks.get (i.val / 16) >>> (128 * (i.val % 16))) % (2^128)

/-- The two exterior prices occupy the first two fields. Repeat the
appropriate star price in the remaining five fields. -/
def atWord (full : Bool) (i : Fin 4096) : ℕ :=
  let v := raw i
  let star := (v >>> (if full then 96 else 64)) % (2^32)
  (v % (2^64) + star * (Fifteen.ones - 2^32 - 1)) % (2^224)

def prices (full : Bool) : LiftBatch.PriceBank :=
  ⟨fun i => atWord full ⟨i % 4096, Nat.mod_lt _ (by decide)⟩, fun _ => Nat.mod_lt _ (by decide)⟩

def lane (full : Bool) (j : Fin 7) : Fin 7 :=
  if j = 0 then 0 else if j = 1 then 1 else if full then 3 else 2

def lower (j : Fin 7) (i : ℕ) : ℤ :=
  (Packed.digit (raw ⟨i % 4096, Nat.mod_lt _ (by decide)⟩) j.val : ℤ) - Fifteen.bias

end Levine.RankSeven.{name}
""")
    star = pack([v+8 for v in gains[2]],4)
    (out / "Values.lean").write_text(f"""import Levine.RankSeven{name}.Bank
import Levine.ChartWalshPrice
import Levine.ChartWalshCache

namespace Levine.RankSeven.{name}
open PhysicalCutMasks.Exterior

scoped instance (n : ℕ) : OfNat (Quotient.Table 0) n := ⟨(n : ℤ)⟩
scoped instance : Neg (Quotient.Table 0) := ⟨Int.neg⟩

{certificates[0]}

{certificates[1]}

private def stars : ℕ := {hex(star)}

def gain (j : Fin 7) (x : ℕ) : ℤ :=
  if j = 0 then ChartWalshPrice.profit ext0 x
  else if j = 1 then ChartWalshPrice.profit ext1 x
  else if j = 3 ∧ x = 0 then 3 else (((stars >>> (4*x)) % 16 : ℕ) : ℤ) - 8

end Levine.RankSeven.{name}
""")
    model = (ROOT / "RankSevenFifteen" / "Model4.lean").read_text()
    for j, rank in [(2,8), (3,7)]:
        body = model[model.index("private theorem segment"):].split("end Levine.")[0]
        body = body.replace("segment4_", f"segment{j}_").replace("equalAt 4 ", f"equalAt {j} ")
        body = body.replace("agrees4", f"agrees{j}").replace("gain 4 ", f"gain {j} ")
        body = body.replace("7 15 8 star4", f"7 {index} {rank} star")
        (out / f"Model{j}.lean").write_text(f"""import Levine.RankSeven{name}.Model

namespace Levine.RankSeven.{name}
open SpaceCensus.CensusTable

set_option maxHeartbeats 12000000
set_option maxRecDepth 65536
set_option Elab.async false

{body.strip()}

end Levine.RankSeven.{name}
""")


if __name__ == "__main__":
    generate()
