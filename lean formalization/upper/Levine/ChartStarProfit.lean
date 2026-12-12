import Levine.LocalStarPrice
import Levine.PhysicalCutMaskCoordinates
import Levine.PhysicalFourierBounds

/-! A price on the stars excludes a cut space if its distinct vertices would
require more total edge weight than the two ends of each edge can supply.
The shortfall of every nonzero possible star is charged once. -/
namespace Levine.ChartStarProfit

open Anchor CutSpace FiniteGame Quotient QuotientBridge SpaceCensus
open RankSeven RankSeven.Ambient RankEight.Fourier PhysicalCutMasks
open GraphicMinor.Codes (word vector fromNat)
open private memberEquiv from Levine.PhysicalCutMaskPrice
open private total_members from Levine.PhysicalCutMaskBatch
open private total_adjusted localLoss from Levine.LocalStarPrice
open private sum_eq from Levine.WeightedStarCriteria
open scoped BigOperators Classical

def score (r k p : ℕ) (a : WeightedStarBudget.Certificate) (x : ℕ) : ℤ :=
  LocalStarPrice.adjusted p 10 (.star a) (field k) (fromNat (r+4) x)

/-- A Walsh certificate that the score has nonnegative sum over the packed
cut space rules out a physical graph of the proposed cut rank. -/
theorem excludes {r k n : ℕ} (i j : Point → Fin n) (distinct : ∀ v, i v ≠ j v)
    (odd : ArchivePhysical.IsOdd i j)
    (image : LinearMap.range (projected i j) = decode (Archive.basis r k))
    (rank : Module.finrank Bit (decode (Archive.basis r k)) = r)
    (p : ℕ) (dim : p ≤ Module.finrank Bit (LinearMap.range (cutMap i j)))
    (a : WeightedStarBudget.Certificate) (zero : a.scale = 0)
    (pays : 0 ≤ ∑ x : physicalSpace (r:=r) (k:=k) (LinearMap.range (cutMap i j)),
      score r k p a (encode x.val)) : False := by
  classical
  let T := physicalSpace (r:=r) (k:=k) (LinearMap.range (cutMap i j))
  obtain ⟨_, m, _, rep⟩ := PhysicalCutMasks.actual i j (direct r) (direct_columns r) image rank
  have sum_eqv := Equiv.sum_comp (memberEquiv rep) (fun x : T => score r k p a (encode x.val))
  have encoded_word (x : Members r m) : encode ((memberEquiv rep x).val) = x.val.val := by
    change encode (vector x.val) = x.val.val
    rw [←word_val, GraphicMinor.Codes.word_vector]
  have from_word (x : Members r m) : fromNat (r+4) x.val.val = x.val := by
    apply Fin.ext
    exact Nat.mod_eq_of_lt x.val.isLt
  simp only [encoded_word, score, from_word] at sum_eqv
  change 0 ≤ ∑ x : T, score r k p a (encode x.val) at pays
  have paid : 0 ≤ total m (LocalStarPrice.adjusted p 10 (.star a) (field (r:=r) k)) := by
    rw [total_members]
    exact pays.trans_eq sum_eqv.symm
  have inside : m.testBit 0 = true := (rep 0).mpr (by
    have v : vector (0 : Cells r) = 0 := by ext u; simp [GraphicMinor.Codes.vector]
    rw [v, map_zero]
    exact Submodule.zero_mem _)
  rw [total_adjusted inside] at paid
  have bound := WeightedStarBudget.bound_with_loss i j distinct odd a _
    (localLoss rep image rank (field k) (field_read k) (field_small k) a)
  dsimp only at bound
  rw [←sum_eq] at bound
  have lo : (p : ℤ) + 1 ≤ (Module.finrank Bit (LinearMap.range (cutMap i j)) : ℤ) + 1 := by
    exact_mod_cast Nat.succ_le_succ dim
  have lower := (mul_le_mul_of_nonneg_left lo (Int.natCast_nonneg a.threshold)).trans bound
  have neg : total m (fun x : Cells r => LocalStarPrice.value (.star a) (field k x)) =
      -total m (fun x : Cells r => (WeightedStarBudget.loss a (field k x):ℤ)) := by
    simp only [total, LocalStarPrice.value, neg_mul, Finset.sum_neg_distrib]
  rw [neg, LocalStarPrice.fee, zero] at paid
  rw [zero] at lower
  simp only [Nat.cast_zero, zero_mul, add_zero] at paid lower
  linarith only [paid, lower]

end Levine.ChartStarProfit
