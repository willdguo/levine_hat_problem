import Levine.LowSignedMatrixModel

/-! A sparse digit for each physical input bounds every frequency on
that input. Comparing the positive and negative score matrices bounds
the range and summing their sparse digits pays the exterior price. -/
namespace Levine.LowSigned
open Anchor CutSpace Finset SevenProduct BookPair BookPair.Projected
open scoped BigOperators
set_option maxRecDepth 8192
set_option maxHeartbeats 2400000
set_option exponentiation.threshold 2048

private abbrev residue : ℕ := (1 <<< 512) - 1

private theorem upper_sound {m : ℕ} (hm : m ≤ 16) (raw : ℤ)
    (f : Fin (2^m) → Fin 16 → ℤ)
    (code : Rectangular.matrix f = raw) (small : ∀ w r, |f w r| ≤ 16000000)
    (guard : fitsSide m raw (upperCode m raw) = true) :
    ∃ cap : Fin (2^m) → ℤ, (∀ w r, (center:ℤ) + f w r ≤ cap w) ∧
      (∑ w, cap w) = ((upperCode m raw % residue : ℕ) : ℤ) := by
  let x := maximum m ((center:ℤ) * flat m + raw).toNat
  let cap := Rectangular.peak (n:=2^m) 16 ceilingLimit x
  have eq : upperCode m raw = Rectangular.choose 16 (2^m) ceilingLimit x := by
    unfold upperCode
    rw [Rectangular.sparseUnit_eq]
    rfl
  have repr := Rectangular.choose_repr (n:=2^m) (k:=16) ceilingLimit x (by decide)
  refine ⟨fun w => (cap w : ℤ), ?_, ?_⟩
  · intro w r
    apply Rectangular.dominates (fun w (_ : Fin 16) => (cap w:ℤ))
      (fun w r => (center : ℤ) + f w r) _ _ w r
    · intro v j
      have h := abs_le.mp (small v j)
      have b := Rectangular.peak_le (n:=2^m) (k:=16) (l:=ceilingLimit) x (by decide) v
      change -(2147483648:ℤ) < (cap v:ℤ) - (16777216 + f v j) ∧
        (cap v:ℤ) - (16777216 + f v j) < 2147483648
      change cap v ≤ 33554431 at b
      omega
    · rw [Rectangular.broadcast, Rectangular.add, constant, code, ← repr,
        Packed.accepted, Rectangular.guard_eq, ← flat_eq]
      simpa only [fitsSide, eq, dominates, hi, fill16_eq, Nat.cast_mul, Packed.marker] using guard
  · have mass : (∑ w, cap w) < Rectangular.radix 16 - 1 := calc
      _ ≤ ∑ _ : Fin (2^m), ceilingLimit := sum_le_sum fun w _ => Rectangular.peak_le _ (by decide) w
      _ = (2^m)*ceilingLimit := by simp
      _ ≤ (2^16)*ceilingLimit := Nat.mul_le_mul_right _ (Nat.pow_le_pow_right (by decide) hm)
      _ < _ := by decide +kernel
    have total := Rectangular.sparse_residue cap mass (by decide +kernel)
    rw [← Nat.cast_sum, eq, repr]
    exact_mod_cast total.symm

theorem MatrixPrice.paid_sound (p : MatrixPrice) (ok : p.valid = true)
    (L : Layout) (z : Fin 1024) (pass : p.fits L z = true) :
    (∃ u, 0 < field p.weights u) ∧ L.Paid (field p.weights) z := by
  obtain ⟨pos, total⟩ := of_decide_eq_true (Bool.and_eq_true_iff.mp ok).1
  constructor
  · by_contra! empty
    have absent (u : Fin 15) : field p.weights u = 0 := by have := empty u; omega
    simp [MatrixPrice.mass, absent] at pos
  · obtain ⟨first, cost⟩ := Bool.and_eq_true_iff.mp pass
    obtain ⟨second, neg⟩ := Bool.and_eq_true_iff.mp first
    obtain ⟨size, pos⟩ := Bool.and_eq_true_iff.mp second
    let v := p.raw L z
    let f := p.score L z
    have small (w r) : |f w r| ≤ 16000000 := (p.score_bounds L z w r).trans (by exact_mod_cast total)
    have code : Rectangular.matrix f = v := p.matrix_score L z
    obtain ⟨high, hhigh, sumHigh⟩ := upper_sound (of_decide_eq_true size) v f code small pos
    have negCode : Rectangular.matrix (fun w r => (-1 : ℤ) * f w r) = -v := by
      rw [Rectangular.mul, code, neg_one_mul]
    obtain ⟨low, hlow, sumLow⟩ := upper_sound (of_decide_eq_true size) (-v)
      (fun w r => (-1 : ℤ) * f w r) negCode (by simpa using small) neg
    have both (x : Fin (2^L.count)) : 2 * GradientMixture.spreadBound (field p.weights)
        (L.cutAt x.val) (orientation z.val ^^^ L.negAt x.val) ≤ high x + low x - 2 * (center : ℤ) := by
      obtain ⟨a, b, h⟩ := p.twice_spread ok L z x
      rw [h]
      change f x a - f x b ≤ _
      linarith only [hhigh x a, hlow x b]
    have whole := sum_le_sum (s:=univ) (fun x _ => both x)
    rw [← Finset.mul_sum, Finset.sum_sub_distrib, Finset.sum_add_distrib, sumHigh, sumLow,
      Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul] at whole
    have pay := of_decide_eq_true cost
    change 5 * (((upperCode L.count v : ℕ) : ℤ) % (residue : ℤ) +
      ((upperCode L.count (-v) : ℕ) : ℤ) % (residue : ℤ) - 2 * (center:ℤ) * 2^L.count) ≤
      32 * (2^L.count:ℤ) * p.mass at pay
    unfold Layout.Paid
    rw [MatrixPrice.mass, List.sum_ofFn, Nat.cast_sum] at pay
    simp only [Nat.cast_pow, Nat.cast_ofNat, Int.natCast_emod] at whole ⊢
    linarith only [whole, pay]

end Levine.LowSigned
