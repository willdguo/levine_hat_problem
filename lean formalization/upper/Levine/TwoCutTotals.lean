import Levine.PhysicalCutMaskBatch
import Levine.SingleCutMasks

/-! The sum of an integer price over the intersection of two binary
hyperplanes can be read from three hyperplane sums and the full-space
sum. The identity holds for signed prices and for dependent normals. -/
namespace Levine.TwoCutTotals

open Anchor CutSpace PhysicalCutMasks Finset
open GraphicMinor.Codes (Code vector xor vector_xor)
open RankEight.Fourier (pairing)
open private stripe_read from Levine.SingleCutMasks
open scoped BigOperators

/-- If two tests have the same truth value, the sum of their normals
vanishes. At every word this gives the indicator of their intersection. -/
theorem intersection {r : ℕ} (a b c top : ℕ) (f : Cells r → ℤ)
    (equal : ∀ x : Cells r, c.testBit x.val = (a.testBit x.val == b.testBit x.val))
    (full : ∀ x : Cells r, top.testBit x.val = true) :
    2 * total (a &&& b) f = total a f + total b f + total c f - total top f := by
  simp only [total, mul_sum, ← sum_add_distrib, ← sum_sub_distrib]
  apply sum_congr rfl
  intro x _
  simp only [switch, Nat.testBit_and, equal x, full x]
  cases a.testBit x.val <;> cases b.testBit x.val <;> simp <;> ring

private theorem mask_read {r : ℕ} (row : Fin (r+4) → ℕ) (good : SingleCutMasks.StripeRows row)
    (a x : Cells r) :
    (SingleCutMasks.mask row a).testBit x.val = decide (pairing (vector a) (vector x) = 0) := by
  have htop : (2^(2^(r+4)) - 1).testBit x.val = true := by
    simp [Nat.testBit_two_pow_sub_one, x.isLt]
  rw [SingleCutMasks.mask, Nat.testBit_xor, htop, stripe_read row good]
  by_cases h : pairing (vector a) (vector x) = 0 <;> simp [h]

/-- For the binary-coordinate ordering of the archive, the third
hyperplane in the intersection identity has normal `xor a b`. -/
theorem normal_sum {r : ℕ} (row : Fin (r+4) → ℕ) (good : SingleCutMasks.StripeRows row)
    (a b x : Cells r) :
    (SingleCutMasks.mask row (xor a b)).testBit x.val =
      ((SingleCutMasks.mask row a).testBit x.val == (SingleCutMasks.mask row b).testBit x.val) := by
  rw [mask_read row good, mask_read row good, mask_read row good, vector_xor]
  have add : pairing (vector a + vector b) (vector x) =
      pairing (vector a) (vector x) + pairing (vector b) (vector x) := by
    simp [pairing, Quotient.dot, add_mul, sum_add_distrib]
  rw [add]
  exact (by decide : ∀ u v : Bit, decide (u + v = 0) = (decide (u = 0) == decide (v = 0))) _ _

end Levine.TwoCutTotals
