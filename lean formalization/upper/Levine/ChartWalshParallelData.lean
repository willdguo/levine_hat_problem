import Levine.ChartWalshParallel

/-! A block holds sixteen consecutive rows of seven price bounds. Each
price can occupy more than one position. The bit comparisons certify
that any repeated positions really have the same lower bounds. -/
namespace Levine.ChartWalshPrice.Parallel

open PhysicalCutMasks.Exterior RankSeven ChartWalsh SpaceCensus
open private lookupCost from Levine.RankFiveMass

structure Data where
  blocks : CensusTable.Tree ℕ
  model : Fin 7 → Certificate
  slot : Fin 7 → Fin 7

def addr (r i : ℕ) : Fin (2^(r+5)) :=
  ⟨(if i = 2048 then 2^(r+4) else i) % 2^(r+5), Nat.mod_lt _ (by positivity)⟩

def Data.raw (d : Data) (i : ℕ) :=
  (d.blocks.get (i / 16) >>> (224*(i%16))) % 2^224

def Data.prices (d : Data) (r : ℕ) : LiftBatch.PriceBank :=
  ⟨fun i => d.raw (addr r i).val, fun _ => Nat.mod_lt _ (by decide)⟩

def Data.lower (d : Data) (r : ℕ) (j : Fin 7) (i : ℕ) : ℤ :=
  (SevenProduct.Packed.digit ((d.prices r).word i) j.val : ℤ) - Fifteen.bias

def Data.bank (d : Data) (r : ℕ) : Bank :=
  ⟨d.prices r, fun j => d.model (d.slot j), fun j => d.lower r (d.slot j)⟩

def Data.digits (d : Data) (r : ℕ) :=
  (List.finRange (2^(r+5))).all fun i => (List.finRange 7).all fun j =>
    let w := d.raw i.val
    let x := SevenProduct.Packed.digit w j.val
    decide (x ≤ 524288) && (x == SevenProduct.Packed.digit w (d.slot j).val)

def Data.cache (d : Data) (r : ℕ) (a : Fin 7) :=
  cacheOK r (profit (d.model a)) (d.lower r a)

def Data.price (d : Data) (r k : ℕ) (a : Fin 7) :=
  shape r (Adaptive.fastColumn r k) (d.model a)

theorem Data.valid (d : Data) {r k : ℕ}
    (digits : d.digits r = true)
    (tables : ∀ j, d.cache r (d.slot j) = true ∧ d.price r k (d.slot j) = true) :
    (d.bank r).Valid r k := by
  constructor
  · intro i j
    obtain ⟨a, b⟩ := Bool.and_eq_true_iff.mp (List.all_eq_true.mp
      (List.all_eq_true.mp digits (addr r i) (List.mem_finRange _)) j (List.mem_finRange _))
    exact ⟨of_decide_eq_true a,
      congrArg (fun v : ℕ => (v : ℤ) - Fifteen.bias) (beq_iff_eq.mp b)⟩
  · intro j
    refine ⟨?_, tables j⟩
    have same : addr r 2048 = addr r (2^(r+4)) := by
      simp [addr]
    exact congrArg (fun a : Fin (2^(r+5)) => (SevenProduct.Packed.digit (d.raw a.val) (d.slot j).val : ℤ) - Fifteen.bias) same

def covers (r cost : ℕ) (bs : List Bank) (depth : FourSubspaces.Index → ℕ) :=
  (List.finRange 67).all fun p => test r cost bs p (depth p)

theorem of_covers {r k cost : ℕ} (rank : Archive.rankTest r k = true)
    (patterns : Adaptive.Patterns r)
    (bs : List Bank) (valid : ∀ b ∈ bs, b.Valid r k)
    (depth : FourSubspaces.Index → ℕ) (ok : covers r cost bs depth = true)
    (bound : cost ≤ lookupCost (Archive.basis r k) 0) :
    PhysicalChartRanks.Checked (Archive.basis r k) :=
  checked rank patterns bound bs valid fun p => ⟨depth p, List.all_eq_true.mp ok p (List.mem_finRange _)⟩

end Levine.ChartWalshPrice.Parallel
