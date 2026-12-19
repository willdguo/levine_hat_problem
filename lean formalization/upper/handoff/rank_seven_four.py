"""Build the signed bounds and Walsh tables for archive row 4.

Run with Python 3 from the upper-bound directory. Restrictions.lean
contains the five proposed lists of pairs. Lean checks which of the
pairs force a loss for each physical graph and orientation.
"""
import ast
from rank_seven_thirteen import ROOT, cache, pack, tree, walsh
from rank_seven_sixteen import words


OUT = ROOT / "RankSevenFour"
SLOTS = [0, 1, 3, 7, 10, 11, 12, 13, 14]
NS = "Levine.RankSeven.Fourth"


def project(c):
    return sum(((c >> e) & 1) << i for i, e in enumerate(SLOTS))


def tables():
    cuts = words(4, 432)
    src = (OUT / "Restrictions.lean").read_text()
    lists = ast.literal_eval(src.split("def prices : List Flags := ")[1].split("\n\n")[0])
    assert len(lists) == 5
    charges = []
    for flags in lists:
        marked = set(flags)
        def score(c):
            return max((c & h).bit_count() - 2 * ((project(c), project(h)) in marked)
                       for h in cuts[:16])
        charges.append([score(c) for c in cuts])
    gains = [[240 - 40*t for t in row] for row in charges]
    assert [sum(g)//40 for g in gains] == [134, 144, 178, 312, 174]
    return charges, gains


def bank(gains, out=OUT, ns=NS):
    spectra = [walsh(g) for g in gains]
    rows = [0]
    for depth in range(12):
        n = 1 << depth
        for start in range(n):
            minima = [min(w[start::n]) + 262144 for w in spectra]
            assert all(0 <= x <= 524288 for x in minima)
            rows.append(pack(minima + minima[:2], 32))
    assert len(rows) == 4096
    (out / "Bank.lean").write_text(f"""import Levine.RankSevenLiftBatch.Bank
import Levine.SevenProductPacked

namespace {ns}
open SevenProduct

private def blocks : SpaceCensus.CensusTable.Tree ℕ :=
{tree(rows,224)}

def raw (i : Fin 4096) : ℕ :=
  (blocks.get (i.val / 16) >>> (224 * (i.val % 16))) % (2^224)

def bank : LiftBatch.PriceBank :=
  ⟨fun i => raw ⟨i % 4096, Nat.mod_lt _ (by decide)⟩, fun _ => Nat.mod_lt _ (by decide)⟩

def lane (j : Fin 7) : Fin 7 := ⟨j.val % 5,by omega⟩

def lower (j : Fin 7) (i : ℕ) : ℤ :=
  (Packed.digit (bank.word i) j.val : ℤ) - Fifteen.bias

end {ns}
""")


def values(charges, gains):
    packed = ",\n  ".join(hex(pack(row, 4)) for row in charges)
    (OUT / "Values.lean").write_text(f"""import Levine.RankSevenFour.Bank
import Levine.ChartWalshCache

namespace {NS}

scoped instance (n : ℕ) : OfNat (Quotient.Table 0) n := ⟨(n : ℤ)⟩
scoped instance : Neg (Quotient.Table 0) := ⟨Int.neg⟩

private def packedCharges : Fin 5 → ℕ := ![
  {packed}]

def amount (j : Fin 7) (x : ℕ) : ℕ :=
  (packedCharges ⟨j.val%5, Nat.mod_lt _ (by decide)⟩ >>> (4*x)) % 16

def gain (j : Fin 7) (x : ℕ) : ℤ := 240 - 40 * (amount j x : ℤ)

end {NS}
""")
    for j, g in enumerate(gains):
        cache(j, g, OUT)
        f = OUT / f"Cache{j}.lean"
        f.write_text(f.read_text().replace("RankSeven.Four.", "RankSeven.Fourth."))


def lifts(out=OUT, ns=NS):
    # The choice order is the same for the whole four-dimensional image.
    for suffix in ["First", "1", "5", "9", "13", ""]:
        name = "Full" + suffix + ".lean"
        s = (ROOT / "RankSevenSixteen" / name).read_text()
        s = (s.replace("RankSevenSixteen", out.name)
             .replace("RankSeven.Sixteen", ns.removeprefix("Levine."))
             .replace("import Levine.RankSevenLiftBatch.Full", "import Levine.RankSevenLiftBatch.EveryPrice")
             .replace("LiftBatch.part ", "LiftBatch.EveryPrice.part ")
             .replace("LiftBatch.slice", "LiftBatch.EveryPrice.slice")
             .replace("open ChartWalsh LiftBatch", "open ChartWalsh LiftBatch.EveryPrice")
             .replace("(prices true)", "bank"))
        (out / name).write_text(s)
    # Even the first direction needs separate declarations for all its parts.
    sample = (out / "Full1.lean").read_text().split("private theorem part2_0")[0]
    sample = (sample.replace("part1_", "part0_").replace("theorem full1 ", "theorem first ")
              .replace("bank 66 43690", "bank 66 0"))
    (out / "FullFirst.lean").write_text(sample + "end " + ns + "\n")
    lines = [f"import Levine.{out.name}.Bank", "import Levine.RankSevenLiftBatch.EveryPrice",
             "", "namespace " + ns, "open LiftBatch.EveryPrice ChartWalsh", "",
             "set_option maxHeartbeats 0", "set_option maxRecDepth 65536", "set_option Elab.async false", ""]
    for i in range(66):
        proof = "by kernel_check_true" if i < 51 else f"covered_of_planes bank {i} (by kernel_check_true)"
        lines.extend([f"theorem proper{i} : covered bank {i} = true := {proof}", ""])
    lines.extend(["end " + ns, ""])
    (out / "Proper.lean").write_text("\n".join(lines))


def charge_proofs(out=OUT, ns=NS):
    loads = []
    for j in range(5):
        module = f"Charges{j}"
        loads.append(f"import Levine.{out.name}." + module)
        lines = [f"import Levine.{out.name}.FastCharge", "", "namespace " + ns, "",
                 "set_option maxHeartbeats 0", "set_option maxRecDepth 65536",
                 "set_option Elab.async false", ""]
        for b in range(16):
            lines += [f"private theorem group{b} : fastCharge {j} {128*b} 128 = true := by kernel_check_true"]
        lines += ["", f"theorem bounds{j} : Accurate {j} := by", "  apply all_of_fast",
                  "  intro b", "  fin_cases b"]
        lines += [f"  · exact group{b}" for b in range(16)]
        lines += ["", "end " + ns, ""]
        (out / (module + ".lean")).write_text("\n".join(lines))
    lines = loads + ["", "namespace " + ns, "", "theorem bounds : ∀ j, Accurate j := by",
                     "  intro j", "  fin_cases j"]
    lines += [f"  · exact bounds{j%5}" for j in range(7)]
    lines += ["", "end " + ns, ""]
    (out / "Charges.lean").write_text("\n".join(lines))


def main():
    charges, gains = tables()
    bank(gains)
    values(charges, gains)
    lifts()
    charge_proofs()


if __name__ == "__main__":
    main()
