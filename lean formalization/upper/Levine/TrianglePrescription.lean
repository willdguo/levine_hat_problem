import Levine.Finite
import Mathlib.Algebra.Order.BigOperators.Expect
import Mathlib.Data.Fintype.Sigma
import Mathlib.Data.Real.Basic
import Mathlib.Logic.Equiv.Sum
import Mathlib.Tactic.Positivity

/-! A prescribed old label is determined simultaneously by all high
triangle observations. The six mixed words have probability 1/8 each
even when the strategy reads every other input hat. -/

namespace Levine.Triangle

open FiniteGame Finset
open scoped BigOperators Classical

def headWord {n : ℕ} (heads : Fin 3 ↪ Fin n) (x : Word n) : Word 3 :=
  fun i => x (heads i)

noncomputable def writeHeads {n : ℕ} (heads : Fin 3 ↪ Fin n)
    (t : Word 3) (x : Word n) (j : Fin n) : Bool :=
  if h : j ∈ Set.range heads then t h.choose else x j

theorem writeHeads_at {n : ℕ} (e : Fin 3 ↪ Fin n) (t : Word 3) (x : Word n) (j : Fin 3) :
    writeHeads e t x (e j) = t j := by
  have h : e j ∈ Set.range e := ⟨j, rfl⟩
  rw [writeHeads, dif_pos h]
  exact congrArg t (e.injective h.choose_spec)

noncomputable def fiberEquiv {n : ℕ} (e : Fin 3 ↪ Fin n) (v w : Word 3) :
    {x : Word n // headWord e x = v} ≃ {x : Word n // headWord e x = w} where
  toFun x := ⟨writeHeads e w x, funext (writeHeads_at e w x)⟩
  invFun x := ⟨writeHeads e v x, funext (writeHeads_at e v x)⟩
  left_inv x := by
    apply Subtype.ext
    funext i
    by_cases hi : i ∈ Set.range e
    · obtain ⟨j, rfl⟩ := hi
      change writeHeads e v (writeHeads e w x.val) (e j) = x.val (e j)
      rw [writeHeads_at]
      exact (congrFun x.property j).symm
    · simp [writeHeads, hi]
  right_inv x := by
    apply Subtype.ext
    funext i
    by_cases hi : i ∈ Set.range e
    · obtain ⟨j, rfl⟩ := hi
      change writeHeads e w (writeHeads e v x.val) (e j) = x.val (e j)
      rw [writeHeads_at]
      exact (congrFun x.property j).symm
    · simp [writeHeads, hi]

/-- Every assignment to three distinct physical hats occupies exactly
one eighth of the entire Boolean cube. -/
theorem head_fiber_count {n : ℕ} (e : Fin 3 ↪ Fin n) (t : Word 3) :
    8 * ((univ : Finset (Word n)).filter (fun x => headWord e x = t)).card =
      Fintype.card (Word n) := by
  classical
  let F (v : Word 3) := {x : Word n // headWord e x = v}
  have htotal := Fintype.card_congr (Equiv.sigmaFiberEquiv (headWord e))
  rw [Fintype.card_sigma] at htotal
  have hc (v : Word 3) : Fintype.card (F v) = Fintype.card (F t) :=
    Fintype.card_congr (fiberEquiv e v t)
  change (∑ v : Word 3, Fintype.card (F v)) = Fintype.card (Word n) at htotal
  simp_rw [hc] at htotal
  have h3 : Fintype.card (Word 3) = 8 := by simp [Word]
  simpa only [Finset.sum_const, Finset.card_univ, h3, nsmul_eq_mul,
    F, Fintype.card_subtype] using htotal

noncomputable def prescriptionErrors {n : ℕ} {K : Type*} (e : Fin 3 ↪ Fin n)
    (mixed : Finset (Word 3)) (p : Word 3 → K) (read : Word n → K) : Finset (Word n) :=
  univ.filter (fun x => headWord e x ∈ mixed ∧ read x ≠ p (headWord e x))

/-- If two projected prescriptions are both correct except on mass
less than 3/80 of the original input space, they agree on each mixed
word. The rule being compared may depend on any other hats. -/
theorem unique_prescription {n : ℕ} {K : Type*} (e : Fin 3 ↪ Fin n) (mixed : Finset (Word 3))
    (p q : Word 3 → K) (read : Word n → K)
    (hp : 80 * (prescriptionErrors e mixed p read).card < 3 * Fintype.card (Word n))
    (hq : 80 * (prescriptionErrors e mixed q read).card < 3 * Fintype.card (Word n)) :
    ∀ t ∈ mixed, p t = q t := by
  classical
  intro t ht
  by_contra hne
  have hs : (univ.filter (fun x : Word n => headWord e x = t)) ⊆
      prescriptionErrors e mixed p read ∪ prescriptionErrors e mixed q read := by
    intro x hx
    have hx' := (Finset.mem_filter.mp hx).2
    simp only [Finset.mem_union, prescriptionErrors, Finset.mem_filter,
      Finset.mem_univ, true_and, hx', ht]
    by_cases hp' : read x = p t
    · exact Or.inr (fun hq' => hne (hp'.symm.trans hq'))
    · exact Or.inl hp'
  have hk := (Finset.card_le_card hs).trans (Finset.card_union_le _ _)
  have h8 := head_fiber_count e t
  omega

/-- A score gap of 16 on every wrong mixed word bounds the total
probability of that error. Extra coordinates may occur in the chosen
label. Both expectations use the entire input law. -/
theorem error_from_score_gap {X K : Type*} [Fintype X] [Nonempty X]
    (score : X → K → ℝ) (highest : X → ℝ) (chosen : X → K) (wrong : X → Prop)
    [DecidablePred wrong] (B M : ℝ)
    (ceiling : (𝔼 x, highest x) ≤ 12 * M)
    (attained : 12 * B ≤ 𝔼 x, score x (chosen x))
    (gap : ∀ x, score x (chosen x) + (if wrong x then 16 else 0) ≤ highest x) :
    (𝔼 x, (if wrong x then (1 : ℝ) else 0)) ≤ (3/4) * (M-B) := by
  have hp (x : X) :
      score x (chosen x) + 16 * (if wrong x then (1 : ℝ) else 0) ≤ highest x := by
    by_cases h : wrong x <;> simpa [h] using gap x
  have h := Finset.expect_le_expect (s := (univ : Finset X)) (fun x _ => hp x)
  rw [Finset.expect_add_distrib, ← Finset.mul_expect] at h
  linarith

noncomputable def errorThreshold (η : ℝ) : ℝ := min (3/80 - η) (13/640 - η/4)

/-- The two verified local error slopes imply a strict mismatch budget
and quantify how much a high exterior can exceed 16/5. -/
theorem high_excess {B q η : ℝ} (hB : 16/5 < B)
    (h₁ : q + η ≤ (3/4) * (13/4 - B)) (h₂ : q + η/4 ≤ (13/32) * (13/4 - B)) :
    q < errorThreshold η ∧ B - 16/5 ≤ (32/13) * (errorThreshold η - q) := by
  have ha : q < 3/80 - η := by linarith
  have hb : q < 13/640 - η/4 := by linarith
  refine ⟨lt_min ha hb, ?_⟩
  unfold errorThreshold
  rcases le_total (3/80 - η) (13/640 - η/4) with h | h
  · rw [min_eq_left h]
    linarith
  · rw [min_eq_right h]
    linarith

end Levine.Triangle
