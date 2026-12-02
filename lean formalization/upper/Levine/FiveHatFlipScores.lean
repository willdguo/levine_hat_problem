import Levine.FiveHatFlips

/-! The five-bin score in the local certificates is the normalized
score of the original finite strategy on a complete bin-flip orbit.
The input equivalence includes every hidden hat. -/

namespace Levine.FiveHats.Flips

open Anchor FiniteGame Finset HiddenSigns
open scoped BigOperators Classical

def visible (z : FlipPattern) (i : Head) : Bool := z.val.testBit (4-i.val)

private theorem visible_bijective : Function.Bijective visible := by decide +kernel

noncomputable def inputs {m n : ℕ} (e : Hat m ≃ Fin n) : (FlipPattern × Word m) ≃ Word n :=
  (((Equiv.ofBijective visible visible_bijective).prodCongr (Equiv.refl (Word m))).trans
    (Equiv.sumArrowEquivProdArrow Head (Fin m) Bool).symm).trans (e.arrowCongr (Equiv.refl Bool))

theorem read_input {m n : ℕ} (e : Hat m ≃ Fin n) (x : FlipPattern) (h : Word m) (u : Hat m) :
    signed (inputs e (x,h) (e u)) = value x h u := by
  change signed (Sum.elim (visible x) h (e.symm (e u))) = _
  rw [e.symm_apply_apply]
  cases u <;> rfl

private theorem unnormalize {m n : ℕ} (e : Hat m ≃ Fin n) (f : FlipPattern → Word m → ℚ) :
    (wordCount n : ℚ) * Distinct.average f = ∑ q : FlipPattern × Word m, f q.1 q.2 := by
  have hc : wordCount n = 32 * Fintype.card (Word m) := by
    simpa [wordCount, Fintype.card_prod] using (Fintype.card_congr (inputs e)).symm
  rw [hc, Fintype.sum_prod_type]
  unfold Distinct.average Distinct.uniform weight
  simp_rw [Finset.mul_sum]
  apply sum_congr rfl
  intro x _
  apply sum_congr rfl
  intro h _
  have hpos : (Fintype.card (Word m) : ℚ) ≠ 0 := Nat.cast_ne_zero.mpr Fintype.card_ne_zero
  push_cast
  field_simp

private theorem score_eq {m n : ℕ} {O : Type*} (e : Hat m ≃ Fin n) (g : Strategy n)
    (bin : Fin n → Head ⊕ O) (fixed : Observations n) (rest : O → Bit) (f : Distinct.Rule m)
    (mode : ∀ x h, (f x h).2 = modeAt bin fixed rest (g (inputs e (x,h))))
    (z : FlipPattern) (i : Hat m) :
    (wordCount n : ℚ) * Distinct.actualScore f z i =
      (score g (physicalWord n (fixed + binShift bin (flipBits z,rest))) (e i) : ℚ) := by
  rw [Distinct.actualScore, unnormalize e]
  let y := physicalWord n (fixed + binShift bin (flipBits z,rest))
  have ht (q : FlipPattern × Word m) :
      Distinct.selectedPhase z (f q.1 q.2).2 = signed (y (g (inputs e q))) := by
    rw [mode]
    exact (phase_at bin fixed rest z _).symm
  calc
    _ = ∑ q : FlipPattern × Word m, (signed (inputs e q (e i)) : ℚ) * (signed (y (g (inputs e q))) : ℚ) := by
      apply sum_congr rfl
      intro q _
      rw [ht, read_input e q.1 q.2 i]
    _ = ∑ x : Word n, (signed (x (e i)) : ℚ) * (signed (y (g x)) : ℚ) :=
      (inputs e).sum_comp (fun x => (signed (x (e i)) : ℚ) * (signed (y (g x)) : ℚ))
    _ = _ := by simp only [score, Int.cast_sum, Int.cast_mul, y]

/-- The local mean half-range bounds the actual game's half-range,
summed over all 32 independent choices of the five active bin flips. -/
theorem physical_slice {m n : ℕ} {O : Type*} (hn : 0 < n) (e : Hat m ≃ Fin n) (g : Strategy n)
    (bin : Fin n → Head ⊕ O) (fixed : Observations n) (rest : O → Bit) (f : Distinct.Rule m)
    (mode : ∀ x h, (f x h).2 = modeAt bin fixed rest (g (inputs e (x,h)))) :
    (∑ z, halfRange hn g (fixed+binShift bin (flipBits z,rest))) ≤
      32 * (Distinct.actualMeanHalfRange f : ℝ) := by
  let delta := fun z => univ.sup' univ_nonempty (Distinct.actualScore f z) -
    univ.inf' univ_nonempty (Distinct.actualScore f z)
  have per (z : FlipPattern) : halfRange hn g (fixed+binShift bin (flipBits z,rest)) ≤
      (delta z : ℝ)/2 := by
    let y := physicalWord n (fixed+binShift bin (flipBits z,rest))
    let i := e.symm (bestResponse hn g y)
    let j := e.symm (bestResponse hn g (flip y))
    have hi : (wordCount n : ℚ)*Distinct.actualScore f z i = (maxScore hn g y : ℚ) := by
      simpa only [i, e.apply_symm_apply, maxScore, y] using score_eq e g bin fixed rest f mode z i
    have hj : (wordCount n : ℚ)*Distinct.actualScore f z j = (minScore hn g y : ℚ) := by
      simpa only [j, e.apply_symm_apply, minScore, y] using score_eq e g bin fixed rest f mode z j
    have hq : (maxScore hn g y : ℚ) - (minScore hn g y : ℚ) ≤ (wordCount n : ℚ)*delta z := by
      rw [← hi, ← hj, ← mul_sub]
      exact mul_le_mul_of_nonneg_left
        (sub_le_sub (le_sup' (Distinct.actualScore f z) (mem_univ i))
          (inf'_le (Distinct.actualScore f z) (mem_univ j))) (by positivity)
    have hr : ((maxScore hn g y - minScore hn g y : ℤ) : ℝ) ≤ (wordCount n : ℝ) * (delta z : ℝ) := by
      exact_mod_cast hq
    unfold halfRange
    apply (div_le_iff₀ (mul_pos (by norm_num) (wordCount_pos n))).mpr
    apply hr.trans_eq
    ring
  calc
    _ ≤ ∑ z, (delta z : ℝ)/2 := sum_le_sum fun z _ => per z
    _ = _ := by
      unfold Distinct.actualMeanHalfRange
      change _ = 32 * (((∑ z, delta z) / 64 : ℚ) : ℝ)
      push_cast
      rw [← Finset.sum_div]
      ring

/-- A fixed physical partition, with a certified local rule on every
high slice, bounds the original unrestricted finite best response. -/
theorem physical_upper_of_slices {n : ℕ} {O : Type*} [Fintype O] (hn : 0 < n) (g : Strategy n)
    (T : Three →ₗ[Bit] Observations n) (bin : Fin n → Head ⊕ O)
    (localBounds : ∀ y, 16/5 < exterior (halfRange hn g) T y → ∀ t rest,
      ∃ (m : ℕ) (e : Hat m ≃ Fin n) (f : Distinct.Rule m),
        (∀ x h, (f x h).2 = modeAt bin (y+T t) rest (g (inputs e (x,h)))) ∧
        Distinct.actualMeanHalfRange f ≤ 2/5) : bestValue hn g ≤ 2/5 := by
  have h := all_seeds (halfRange hn g) T bin (fun y hy t rest => by
    obtain ⟨m,e,f,hm,hu⟩ := localBounds y hy t rest
    have hr : (Distinct.actualMeanHalfRange f : ℝ) ≤ 2/5 := by
      calc
        _ ≤ ((2/5 : ℚ) : ℝ) := Rat.cast_le.mpr hu
        _ = _ := by norm_num
    exact (physical_slice hn e g bin (y+T t) rest f hm).trans (mul_le_mul_of_nonneg_left hr (by norm_num)))
  rw [sum_physical_exterior, observation_count] at h
  have hh := le_of_mul_le_mul_left h (wordCount_pos n)
  linarith

end Levine.FiveHats.Flips
