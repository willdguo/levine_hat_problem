import Levine.FiveHatThirdAxes

/-! A movement belongs to its original five-hat word, destination,
and sign. Its mass includes all choices of the hidden hats. -/

namespace Levine.FiveHats.Third

open Certificate FiniteGame Finset HiddenSigns
open Distinct (Move Mode Rule average)
open scoped BigOperators

def moved {m : ℕ} (t : Template) (f : Rule m) (j : Move) : ℚ :=
  Distinct.uniform j.1 * ∑ h, weight m *
    (if changed t j.1 (f j.1 h).2 ∧ j.2 = (f j.1 h).2 then 1 else 0)

theorem moved_nonneg {m : ℕ} (t : Template) (f : Rule m) (j : Move) : 0 ≤ moved t f j := by
  apply mul_nonneg (by norm_num [Distinct.uniform])
  apply sum_nonneg
  intro h _
  apply mul_nonneg (weight_nonneg m)
  split <;> norm_num

theorem integrate_moved {m : ℕ} (t : Template) (f : Rule m) (u : Move → ℚ) :
    (∑ j, u j * moved t f j) =
      average (fun x h => if changed t x (f x h).2 then u (x, (f x h).2) else 0) := by
  unfold moved Distinct.average
  rw [Fintype.sum_prod_type]
  apply sum_congr rfl
  intro x _
  simp_rw [mul_left_comm (u _) (Distinct.uniform x)]
  rw [← Finset.mul_sum]
  congr 1
  simp_rw [Finset.mul_sum]
  rw [sum_comm]
  apply sum_congr rfl
  intro h _
  by_cases ha : changed t x (f x h).2 <;> simp [ha, mul_ite, mul_comm]

def basePhase (t : Template) (z x : FlipPattern) : ℤ :=
  if mixed x then wordSign z (cell t x) else 0

private def changePhase {m : ℕ} (t : Template) (f : Rule m) (z x : FlipPattern) (h : Word m) : ℤ :=
  if changed t x (f x h).2 then jump t (x,(f x h).2) z else 0

private theorem parts {m : ℕ} (t : Template) (f : Rule m)
    (z x : FlipPattern) (h : Word m) :
    (if referenceCell true x < 5 then Distinct.selectedPhase z (f x h).2 else 0) =
      basePhase t z x + changePhase t f z x h := by
  change (if mixed x then _ else 0) = _
  by_cases hm : mixed x
  · by_cases hr : (f x h).2 = FirstCycle.headMode (cell t x) true
    · simp [basePhase,changePhase,changed,hm,hr,FirstCycle.headMode,Distinct.selectedPhase,
        Distinct.binSign,(cell t x).isLt]
    · simp [basePhase,changePhase,changed,hm,hr,jump]
  · simp [basePhase,changePhase,changed,hm]

private theorem mixed_parts {m : ℕ} (t : Template) (f : Rule m) (z : FlipPattern) (u : Hat m) :
    Distinct.mixedScore f z u =
      average (fun x h => (value x h u : ℚ) * (basePhase t z x : ℚ)) +
      average (fun x h => (value x h u : ℚ) * (changePhase t f z x h : ℚ)) := by
  unfold Distinct.mixedScore
  simp_rw [parts t f, Int.cast_add, mul_add]
  exact Distinct.average_add _ _

set_option maxHeartbeats 0 in
private theorem moments : ∀ t i b, (∑ x, if mixed x ∧ cell t x=b then wordSign x i else 0) =
    moment t i b := by decide +kernel

set_option maxHeartbeats 0 in
private theorem reference_table : ∀ t z i, (∑ b, moment t i b * wordSign z b) = referenceInt t z i :=
  by decide +kernel

private theorem baseline_checked (t : Template) (z : FlipPattern) (i : Head) :
    (∑ x, wordSign x i * basePhase t z x) = referenceInt t z i := by
  have one (x) : wordSign x i * basePhase t z x =
      ∑ b, (if mixed x ∧ cell t x=b then wordSign x i else 0)*wordSign z b := by
    by_cases hx : mixed x <;> simp [basePhase,hx,ite_mul]
  simp_rw [one]
  rw [Finset.sum_comm]
  simp only [← Finset.sum_mul,moments,reference_table]

private theorem head_base (t : Template) (m : ℕ) (z : FlipPattern) (i : Head) :
    average (fun x (h : Word m) => (value x h (.inl i) : ℚ) * (basePhase t z x : ℚ)) =
      (model t).reference z i := by
  change average (fun x (_ : Word m) => (wordSign x i : ℚ) * (basePhase t z x : ℚ)) = _
  rw [Distinct.average_visible, reference_eq]
  simp only [Distinct.uniform, ← Finset.mul_sum, ← Int.cast_mul, ← Int.cast_sum, baseline_checked]
  ring

private theorem outside_base (t : Template) (m : ℕ) (z : FlipPattern) (i : Fin m) :
    average (fun x (h : Word m) => (value x h (.inr i) : ℚ) * (basePhase t z x : ℚ)) = 0 := by
  have s : (∑ h : Word m, (signed (h i) : ℚ)) = 0 := by exact_mod_cast sum_signed_coordinate i
  have inner (x : FlipPattern) :
      (∑ h : Word m, weight m * ((signed (h i) : ℚ) * (basePhase t z x : ℚ))) = 0 := by
    simp only [← Finset.mul_sum, ← Finset.sum_mul, s, zero_mul, mul_zero]
  simp only [Distinct.average, value, inner, mul_zero, Finset.sum_const_zero]

theorem physical_le_model {m : ℕ} (t : Template) (f : Rule m) :
    Distinct.actualMeanHalfRange f ≤ (model t).meanHalfRange (moved t f) := by
  have on (z : FlipPattern) (i : Head) : Distinct.mixedScore f z (.inl i) =
      (model t).reference z i + ∑ j, (model t).change z i j * moved t f j := by
    rw [mixed_parts t f,head_base,integrate_moved]
    congr 2
    funext x h
    by_cases ha : changed t x (f x h).2 <;> simp [value,changePhase,ha,model]
  have off (z : FlipPattern) (i : Fin m) : |Distinct.mixedScore f z (.inr i)| ≤
      ∑ j, (model t).outside z j * moved t f j := by
    rw [mixed_parts t f,outside_base,zero_add,integrate_moved]
    apply (Distinct.average_abs _).trans
    apply Distinct.average_mono
    intro x h
    by_cases ha : changed t x (f x h).2
    · cases hi : h i <;> simp [value,signed,hi,changePhase,ha,model]
    · simp [changePhase,ha]
  have he := Distinct.actualMean_le_envelope f _ _ on off
  simpa only [Moves.meanHalfRange,sumMax,Moves.contrast_eq] using he

theorem bound_of_cost {m : ℕ} (t : Template) (f : Rule m) (checks : ∀ x, AxisRow t x)
    (budget : average (fun x h => (cost t x (f x h).2 : ℚ)) ≤ 1) :
    Distinct.actualMeanHalfRange f ≤ 2/5 := by
  apply (physical_le_model t f).trans (mean_of_axes t _ (moved_nonneg t f) _ checks)
  rw [integrate_moved]
  convert budget using 1
  congr 1
  funext x h
  rw [cost_changed]
  split <;> rfl

end Levine.FiveHats.Third
