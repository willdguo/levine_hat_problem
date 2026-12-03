import Levine.LowSigned
import Levine.LowSignedPriceMatrixMachine
import Levine.BookPairProjectedModel

/-! Doubling the cost of one cut gives a term independent of the
frequency and a signed sum of endpoint differences. The first term
cancels when two frequencies are compared. -/
namespace Levine.LowSigned
open Anchor CutSpace Finset SevenProduct BookPair
open scoped BigOperators
set_option maxRecDepth 8192
set_option maxHeartbeats 2400000
set_option exponentiation.threshold 2048

theorem MatrixPrice.edge_eq (p : MatrixPrice) (ok : p.valid = true) (u : Fin 15) :
    (field p.edges u : ℤ) = GradientMixture.edge (field p.weights) u := by
  have eq := beq_iff_eq.mp (List.all_eq_true.mp (Bool.and_eq_true_iff.mp ok).2 u (List.mem_finRange u))
  rw [eq, List.sum_ofFn, Nat.cast_sum]
  unfold GradientMixture.edge
  apply sum_congr rfl
  intro a _
  change ((if (simplex (a.val+1)).testBit u.val then field p.weights a else 0 : ℕ) : ℤ) =
    if (simplex (a.val+1)).testBit u.val then (field p.weights a : ℤ) else 0
  split <;> simp

private def character (u : Fin 15) (r : Fin 16) : ℤ :=
  if (simplex r.val).testBit u.val then -1 else 1

private def signed (b : Bool) (u : Fin 15) (r : Fin 16) : ℤ :=
  if b then -character u r else character u r

private theorem packed_signed : ∀ (u : Fin 15) (b : Bool),
    Packed.vector (signed b u) = if b then -walsh u else walsh u := by decide +kernel

def MatrixPrice.score (p : MatrixPrice) (L : Layout) (z : Fin 1024)
    (x : Fin (2^L.count)) (r : Fin 16) : ℤ :=
  ∑ u, (field p.edges u : ℤ) *
    ((indicator (binaryWord L.count x (L.hat L.second u)) -
      indicator (binaryWord L.count x (L.hat L.first u))) * signed (backward z.val u) u r)

theorem MatrixPrice.matrix_score (p : MatrixPrice) (L : Layout) (z : Fin 1024) :
    Rectangular.matrix (p.score L z) = p.raw L z := by
  unfold MatrixPrice.score MatrixPrice.raw
  simp only [List.sum_ofFn, Rectangular.intSum,
    Rectangular.mul, Rectangular.matrix_arrow, packed_signed]

private theorem sign_bounds (a b d : Bool) (u : Fin 15) (r : Fin 16) :
    |(indicator b - indicator a) * signed d u r| ≤ 1 := by
  cases a <;> cases b <;> cases d <;> cases h : (simplex r.val).testBit u.val <;>
    simp [indicator, signed, character, h]

theorem MatrixPrice.score_bounds (p : MatrixPrice) (L : Layout) (z : Fin 1024)
    (x : Fin (2^L.count)) (r : Fin 16) : |p.score L z x r| ≤ p.edgeTotal := by
  rw [MatrixPrice.edgeTotal, List.sum_ofFn, Nat.cast_sum]
  apply (Finset.abs_sum_le_sum_abs _ _).trans
  apply sum_le_sum
  intro u _
  rw [abs_mul, abs_of_nonneg (Int.natCast_nonneg _)]
  exact (mul_le_mul_of_nonneg_left (sign_bounds _ _ _ u r) (Int.natCast_nonneg _)).trans_eq
    (mul_one _)

private theorem double_edge (a b d k : Bool) (v : ℤ) :
    2 * (if (a != b) && (d ^^ b ^^ k) then v else 0) =
      (if a != b then v else 0) +
        v * ((indicator b - indicator a) * (if d then -(if k then -1 else 1) else
          (if k then -1 else 1))) := by
  cases a <;> cases b <;> cases d <;> cases k <;> simp [indicator] <;> ring

private theorem twice_entry (p : MatrixPrice) (ok : p.valid=true) (L : Layout)
    (z : Fin 1024) (x : Fin (2^L.count)) (r : Fin 16) :
    2 * GradientMixture.entry (field p.weights) (L.cutAt x.val) (orientation z.val ^^^ L.negAt x.val) r =
      GradientMixture.cost (field p.weights) (L.cutAt x.val) + p.score L z x r := by
  simp only [GradientMixture.entry, GradientMixture.cost, MatrixPrice.score, Finset.mul_sum,
    ← Finset.sum_add_distrib, Layout.cutAt, Layout.negAt, Layout.crossing, Layout.negative,
    orientation, Nat.testBit_and, Nat.testBit_xor, bits_read, binaryWord, signed, character]
  apply sum_congr rfl
  intro u _
  rw [p.edge_eq ok u]
  exact double_edge _ _ _ _ _

theorem MatrixPrice.twice_spread (p : MatrixPrice) (ok : p.valid=true) (L : Layout)
    (z : Fin 1024) (x : Fin (2^L.count)) :
    ∃ a b, 2 * GradientMixture.spreadBound (field p.weights) (L.cutAt x.val)
      (orientation z.val ^^^ L.negAt x.val) = p.score L z x a - p.score L z x b := by
  let e := GradientMixture.entry (field p.weights) (L.cutAt x.val) (orientation z.val ^^^ L.negAt x.val)
  obtain ⟨a,_,ha⟩ := Finset.exists_mem_eq_sup' univ_nonempty e
  obtain ⟨b,_,hb⟩ := Finset.exists_mem_eq_inf' univ_nonempty e
  refine ⟨a, b, ?_⟩
  change 2 * (univ.sup' univ_nonempty e - univ.inf' univ_nonempty e) = _
  rw [ha, hb, mul_sub]
  exact sub_eq_sub_iff_add_eq_add.mpr (by
    dsimp only [e]
    linear_combination twice_entry p ok L z x a - twice_entry p ok L z x b)

end Levine.LowSigned
