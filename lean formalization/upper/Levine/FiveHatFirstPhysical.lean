import Levine.FiveHatFirstPrices

/-! The first chart's four-cut price applies to every deterministic
selector on the five visible hats and arbitrarily many hidden hats.
The outside sign may depend on all of those hats. -/

namespace Levine.FiveHats.FirstCycle

open Certificate FiniteGame Finset HiddenSigns
open Distinct (Move Mode Bin Label Rule average)
open scoped BigOperators

def moved {m : ℕ} (f : Rule m) (j : Move) : ℚ :=
  Distinct.uniform j.1 * ∑ h, weight m *
    (if active j.1 (f j.1 h).1 ∧ j.2 = (f j.1 h).2 then 1 else 0)

theorem moved_nonneg {m : ℕ} (f : Rule m) (j : Move) : 0 ≤ moved f j := by
  apply mul_nonneg (by norm_num [Distinct.uniform])
  apply sum_nonneg
  intro h _
  apply mul_nonneg (weight_nonneg m)
  split <;> norm_num

theorem integrate_moved {m : ℕ} (f : Rule m) (u : Move → ℚ) :
    (∑ j, u j * moved f j) =
      average (fun x h => if active x (f x h).1 then u (x, (f x h).2) else 0) := by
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
  by_cases ha : active x (f x h).1 <;> simp [ha, mul_ite, mul_comm]

private def hiddenLaw (m : ℕ) : Decoder FlipPattern (Word m) ℚ where
  mass _ _ := weight m
  nonneg _ _ := weight_nonneg m
  total _ := weight_total m

theorem average_scale {m : ℕ} (c : ℚ) (f : FlipPattern → Word m → ℚ) :
    average (fun x h => c * f x h) = c * average f :=
  expectation_scale Distinct.uniform (hiddenLaw m) c f

theorem average_sum {m : ℕ} {I : Type*} [Fintype I] (f : I → FlipPattern → Word m → ℚ) :
    average (fun x h => ∑ i, f i x h) = ∑ i, average (f i) :=
  expectation_sum Distinct.uniform (hiddenLaw m) f

def actualExterior {m : ℕ} (choose : FlipPattern → Word m → Label) (t : Exclusions.Slot) : ℚ :=
  average fun x h => (Exclusions.exterior 0 t (graphWord x) (choose x h) : ℚ)

private theorem price_lower {m : ℕ} (a : Fin 5) (choose : FlipPattern → Word m → Label)
    (hcut : ∀ i, 16/5 ≤ actualExterior choose (cutSlot a i)) :
    176/5 ≤ average (fun x h => (raw a x (choose x h) : ℚ)) := by
  have hp : ∀ i, (0 : ℚ) ≤ cutPrice i := by decide +kernel
  have hs : (∑ i, (cutPrice i : ℚ)) = 11 := by decide +kernel
  calc
    (176/5 : ℚ) = (∑ i, (cutPrice i : ℚ)) * (16/5) := by rw [hs]; norm_num
    _ = ∑ i, (cutPrice i : ℚ) * (16/5) := Finset.sum_mul _ _ _
    _ ≤ ∑ i, (cutPrice i : ℚ) * actualExterior choose (cutSlot a i) :=
      sum_le_sum fun i _ => mul_le_mul_of_nonneg_left (hcut i) (hp i)
    _ = _ := by
      simp only [raw, Int.cast_sum, Int.cast_mul]
      rw [average_sum]
      exact sum_congr rfl fun i _ => (average_scale _ _).symm

private theorem budget {m : ℕ} (a : Fin 5) (choose : FlipPattern → Word m → Label)
    (os : FlipPattern → Word m → Bool) (hcut : ∀ i, 16/5 ≤ actualExterior choose (cutSlot a i)) :
    ∑ j, (denom j : ℚ) * moved (ruleOfDecoder a choose os) j ≤ 1 := by
  let f := ruleOfDecoder a choose os
  let charge := fun x h => if active x (choose x h) then (denom (x,(f x h).2) : ℚ) else 0
  have hpoint (x h) : 27 * charge x h ≤
      40 * ((raw a x (referenceLabel x) : ℚ) - (raw a x (choose x h) : ℚ)) := by
    dsimp only [charge, f, ruleOfDecoder]
    by_cases ha : active x (choose x h) <;>
      simpa only [ha, ↓reduceIte] using
        (show (27 : ℚ) * ((if active x (choose x h) then denom (x,decodeMode a (choose x h) (os x h))
          else 0 : ℤ) : ℚ) ≤ 40 * ((raw a x (referenceLabel x) : ℚ) - (raw a x (choose x h) : ℚ))
          by exact_mod_cast loss_pays a x (choose x h) (os x h))
  have h := Distinct.average_mono hpoint
  rw [average_scale, average_scale, Distinct.average_sub, Distinct.average_visible] at h
  have href : (∑ x, Distinct.uniform x * (raw a x (referenceLabel x) : ℚ)) = 287/8 := by
    simp only [Distinct.uniform, ← Finset.mul_sum, ← Int.cast_sum, reference_total]
    norm_num
  rw [href] at h
  have hl := price_lower a choose hcut
  rw [integrate_moved]
  change average charge ≤ 1
  linarith

private def basePhase (z x : FlipPattern) : ℤ :=
  if referenceCell false x < 5 then wordSign z (cell x) else 0

private def changePhase {m : ℕ} (f : Rule m) (z x : FlipPattern) (h : Word m) : ℤ :=
  if active x (f x h).1 then jump (x,(f x h).2) z else 0

private theorem same_mixed : ∀ x, referenceCell true x < 5 ↔ referenceCell false x < 5 := by
  decide +kernel

private theorem parts {m : ℕ} (a : Fin 5) (choose : FlipPattern → Word m → Label)
    (os : FlipPattern → Word m → Bool) (z x : FlipPattern) (h : Word m) :
    let f := ruleOfDecoder a choose os
    (if referenceCell true x < 5 then Distinct.selectedPhase z (f x h).2 else 0) =
      basePhase z x + changePhase f z x h := by
  dsimp only [ruleOfDecoder]
  simp only [same_mixed]
  by_cases hm : referenceCell false x < 5
  · have hn : referenceCell false x ≠ 5 := by omega
    by_cases hr : choose x h = referenceLabel x
    · change choose x h = labels (cell x) at hr
      simp [basePhase, changePhase, ruleOfDecoder, active, hm, hr, referenceLabel, reference_mode,
        headMode, Distinct.selectedPhase, Distinct.binSign, (cell x).isLt]
    · simp [basePhase, changePhase, ruleOfDecoder, active, hm, hn, hr, jump]
  · simp [basePhase, changePhase, active, hm]

private theorem mixed_parts {m : ℕ} (a : Fin 5) (choose : FlipPattern → Word m → Label)
    (os : FlipPattern → Word m → Bool) (z : FlipPattern) (u : Hat m) :
    let f := ruleOfDecoder a choose os
    Distinct.mixedScore f z u =
      average (fun x h => (value x h u : ℚ) * (basePhase z x : ℚ)) +
      average (fun x h => (value x h u : ℚ) * (changePhase f z x h : ℚ)) := by
  dsimp only
  unfold Distinct.mixedScore
  simp_rw [parts a choose os, Int.cast_add, mul_add]
  exact Distinct.average_add _ _

set_option maxHeartbeats 0 in
private theorem baseline_checked : ∀ (z : FlipPattern) (i : Head),
    (∑ x, wordSign x i * basePhase z x) = referenceInt z i := by
  intro z
  fin_cases z <;> decide +kernel

private theorem head_base (m : ℕ) (z : FlipPattern) (i : Head) :
    average (fun x (h : Word m) => (value x h (.inl i) : ℚ) * (basePhase z x : ℚ)) =
      data.reference z i := by
  change average (fun x (_ : Word m) => (wordSign x i : ℚ) * (basePhase z x : ℚ)) = _
  rw [Distinct.average_visible, reference_eq]
  simp only [Distinct.uniform, ← Finset.mul_sum, ← Int.cast_mul, ← Int.cast_sum, baseline_checked]
  ring

private theorem outside_base (m : ℕ) (z : FlipPattern) (i : Fin m) :
    average (fun x (h : Word m) => (value x h (.inr i) : ℚ) * (basePhase z x : ℚ)) = 0 := by
  have s : (∑ h : Word m, (signed (h i) : ℚ)) = 0 := by exact_mod_cast sum_signed_coordinate i
  have inner (x : FlipPattern) :
      (∑ h : Word m, weight m * ((signed (h i) : ℚ) * (basePhase z x : ℚ))) = 0 := by
    simp only [← Finset.mul_sum, ← Finset.sum_mul, s, zero_mul, mul_zero]
  simp only [Distinct.average, value, inner, mul_zero, Finset.sum_const_zero]

theorem physical_le_model {m : ℕ} (a : Fin 5) (choose : FlipPattern → Word m → Label)
    (os : FlipPattern → Word m → Bool) :
    let f := ruleOfDecoder a choose os
    Distinct.actualMeanHalfRange f ≤ data.meanHalfRange (moved f) := by
  let f := ruleOfDecoder a choose os
  have on (z : FlipPattern) (i : Head) : Distinct.mixedScore f z (.inl i) =
      data.reference z i + ∑ j, data.change z i j * moved f j := by
    rw [mixed_parts a choose os, head_base, integrate_moved]
    congr 2
    funext x h
    simp only [f]
    by_cases ha : active x (ruleOfDecoder a choose os x h).1 <;>
      simp [value, changePhase, ha, data]
  have off (z : FlipPattern) (i : Fin m) : |Distinct.mixedScore f z (.inr i)| ≤
      ∑ j, data.outside z j * moved f j := by
    rw [mixed_parts a choose os, outside_base, zero_add, integrate_moved]
    apply (Distinct.average_abs _).trans
    apply Distinct.average_mono
    intro x h
    simp only [f]
    by_cases ha : active x (ruleOfDecoder a choose os x h).1
    · cases hi : h i <;> simp [value, signed, hi, changePhase, ha, data]
    · simp [changePhase, ha]
  have he := Distinct.actualMean_le_envelope f _ _ on off
  simpa only [Moves.meanHalfRange, sumMax, Moves.contrast_eq] using he

/-- On the first cyclic chart's normals 2, 6, 7, 8, and 11, four
exterior inequalities imply the physical upper bound for every
four-bit decoder and every assignment of outside signs. -/
theorem upper_for_every_decoder {m : ℕ} (a : Fin 5) (choose : FlipPattern → Word m → Label)
    (outsideSign : FlipPattern → Word m → Bool)
    (hcut : ∀ i, 16/5 ≤ actualExterior choose (cutSlot a i)) :
    Distinct.actualMeanHalfRange (ruleOfDecoder a choose outsideSign) ≤ 2/5 :=
  (physical_le_model a choose outsideSign).trans
    (mean_bound _ (moved_nonneg _) (budget a choose outsideSign hcut))

end Levine.FiveHats.FirstCycle
