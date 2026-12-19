import Levine.ChartWalshBasic
import Levine.LocalStarPrice
import Levine.LocalDoubleSpectrumStar

/-! A second source of prices for the packed Walsh test. Vertex shortfalls
enter with a negative sign. The zero cut pays the fixed part of the bound,
including the unit that makes the inequality strict. This pays the same
amount on every cut space of the specified dimension. -/

namespace Levine.ChartWalshPrice.Adaptive.Pivot.Parallel.Bundle.Star

open Anchor CutSpace FiniteGame Quotient QuotientBridge SpaceCensus PhysicalChartRanks
open RankSeven RankSeven.Ambient PhysicalCutMasks PhysicalCutMasks.Exterior
open LocalDoubleCut.Grid ChartWalsh SevenProduct RankEight.Fourier
open GraphicMinor.Codes (word vector)
open private memberEquiv from Levine.PhysicalCutMaskPrice
open private total_members from Levine.PhysicalCutMaskBatch
open private localLoss total_adjusted from Levine.LocalStarPrice
open private sum_eq from Levine.WeightedStarCriteria
open private syndrome_card from Levine.ChartWalshPrice
open scoped Classical BigOperators

set_option maxHeartbeats 1200000
variable {r k n : ℕ} {i j : Point → Fin n}

structure Price where
  star : WeightedStarBudget.Certificate
  table : Certificate

def Price.check (r k h : ℕ) (z : Price) :=
  LocalDoubleCut.Spectrum.ready z.star &&
    (List.finRange (2^(r+4))).all fun x =>
      decide (profit z.table x.val =
        5 * (-(Packed.digit (LocalDoubleCut.Spectrum.stars r k z.star) x.val : ℤ) -
          if x.val = 0 then LocalStarPrice.fee h 0 (.star z.star) else 0))

theorem rank_eq (image : LinearMap.range (projected i j) = decode (Archive.basis r k))
    (rank : Module.finrank Bit (decode (Archive.basis r k)) = r)
    {p : FourSubspaces.Index} (hp : PhysicalFourierBounds.Image
      (physicalSpace (r:=r) (k:=k) (LinearMap.range (cutMap i j))) p) :
    Module.finrank Bit (LinearMap.range (cutMap i j)) = r+4-(FourSubspaces.basis p).length := by
  let T := physicalSpace (r:=r) (k:=k) (LinearMap.range (cutMap i j))
  have cardinal := PhysicalFourierBounds.card T (Ambient.covers i j image rank) p hp
  have count : Fintype.card T = 2^Module.finrank Bit (LinearMap.range (cutMap i j)) := by
    rw [Fintype.card_congr (Spectrum.charts i j image rank).toEquiv,
      Module.card_eq_pow_finrank (K:=Bit), show Fintype.card Bit = 2 by decide]
  rw [count, syndrome_card, ← pow_add] at cardinal
  have dimensions := Nat.pow_right_injective (a:=2) (by decide) cardinal
  omega

theorem Price.rejects (patterns : Patterns r) (rk : Archive.rankTest r k = true)
    (zero : cachedField (r:=r) k 0 = 0)
    (distinct : ∀ v, i v ≠ j v) (odd : ArchivePhysical.IsOdd i j)
    (image : LinearMap.range (projected i j) = decode (Archive.basis r k))
    {h : ℕ} (dim : Module.finrank Bit (LinearMap.range (cutMap i j)) = h)
    (z : Price) (ok : z.check r k h = true)
    (nonnegative : 0 ≤ ∑ x : physicalSpace (r:=r) (k:=k) (LinearMap.range (cutMap i j)),
      profit z.table (encode x.val)) : False := by
  have rank := Archive.dim_of_rank rk
  obtain ⟨good, digits⟩ := Bool.and_eq_true_iff.mp ok
  have scale := (of_decide_eq_true good).1
  let T := physicalSpace (r:=r) (k:=k) (LinearMap.range (cutMap i j))
  obtain ⟨_,m,_,hm⟩ := PhysicalCutMasks.actual i j (direct r) (direct_columns r) image rank
  have eq := Equiv.sum_comp (memberEquiv hm) (fun x : T => profit z.table (encode x.val))
  have word_eq (x : Members r m) : encode ((memberEquiv hm x).val) = x.val.val := by
    change encode (vector x.val) = x.val.val
    rw [← word_val, GraphicMinor.Codes.word_vector]
  simp only [word_eq] at eq
  rw [← eq, ← total_members m (fun x : Cells r => profit z.table x.val)] at nonnegative
  have read (x : Cells r) : profit z.table x.val =
      5 * LocalStarPrice.adjusted h 0 (.star z.star) (field k) x := by
    have a := LocalDoubleCut.Spectrum.read_stars patterns rk zero z.star good x
    rw [cachedField_eq] at a
    rw [of_decide_eq_true (List.all_eq_true.mp digits x (List.mem_finRange x)),
        LocalStarPrice.adjusted, a]
    simp [show (x.val = 0) ↔ x = 0 from ⟨fun e => Fin.ext e, fun e => by simp [e]⟩]
  have inside : m.testBit 0 = true := by
    apply (hm (0 : Cells r)).mpr
    rw [show vector (0 : Cells r) = 0 by funext j; simp [GraphicMinor.Codes.vector],
        map_zero]
    exact Submodule.zero_mem _
  have bound := WeightedStarBudget.bound_with_loss i j distinct odd z.star _
    (localLoss hm image rank _ (field_read _) (field_small _) z.star)
  dsimp only at bound
  rw [dim, ← sum_eq, scale, Nat.cast_zero, zero_mul, add_zero] at bound
  have ge : 0 ≤ 5 * PhysicalCutMasks.total m
      (LocalStarPrice.adjusted h 0 (.star z.star) (field k) : Cells r → ℤ) := by
    simpa only [PhysicalCutMasks.total, read, mul_assoc, Finset.mul_sum] using nonnegative
  rw [total_adjusted inside, LocalStarPrice.fee, scale, Nat.cast_zero,
    zero_mul, add_zero] at ge
  have neg : PhysicalCutMasks.total m (fun x : Cells r => LocalStarPrice.value (.star z.star) (field k x)) =
      -PhysicalCutMasks.total m (fun x : Cells r => (WeightedStarBudget.loss z.star (field k x):ℤ)) := by
    simp only [PhysicalCutMasks.total, LocalStarPrice.value, neg_mul, Finset.sum_neg_distrib]
  rw [neg] at ge
  linarith only [bound,ge]

end Levine.ChartWalshPrice.Adaptive.Pivot.Parallel.Bundle.Star
