import Levine.FiveHatPairedSecondPrices

/-! The second template's five merged normals use the minimality of
the old exterior. The signed price pays for all movements of every
actual output hat, including the two inputs of a paired movement. -/

namespace Levine.FiveHats.Paired.Second

open FiniteGame Finset Certificate
open Distinct (Label Rule average)
open scoped BigOperators

theorem bound_of_cost {m : ℕ} (f : Rule m)
    (hc : average (fun x h => (cost x (f x h).2 : ℚ)) ≤ 1) :
    Distinct.actualMeanHalfRange f ≤ 2/5 := by
  let g : Rule m := fun x h => (tag x (f x h).2, (f x h).2)
  have hm (x h) : (g x h).2 = (f x h).2 := rfl
  have aligned : Distinct.Aligned g := fun x h _ ht => (tag_correct x (f x h).2).mp ht
  rw [← actualMean_congr hm]
  apply (Distinct.actualMean_le_model g aligned).trans
  apply mean_bound _ (Distinct.moveMass_nonneg _)
  have hmove : (∑ j, (denom j : ℚ) * Distinct.moveMass (Distinct.observedLaw g) j) =
      average (fun x h => if Distinct.active x (g x h).1 then (denom (x,(g x h).2) : ℚ) else 0) := by
    rw [Distinct.sum_moveMass]
    unfold Distinct.observedLaw Distinct.average
    rw [expectation_ofHidden]
  rw [hmove]
  convert hc using 1
  congr 1
  funext x h
  by_cases ha : Distinct.active x (tag x (f x h).2) <;> simp [cost, g, ha]

def actualExterior {m : ℕ} (choose : FlipPattern → Word m → Label) (t : Exclusions.Slot) : ℚ :=
  average fun x h => (Exclusions.exterior 1 t (Distinct.graphWord x) (choose x h) : ℚ)

theorem raw_lower {m : ℕ} (a : Fin 5) (choose : FlipPattern → Word m → Label)
    (hanchor : 16/5 ≤ actualExterior choose (oldCut a))
    (hmin : ∀ t, actualExterior choose (oldCut a) ≤ actualExterior choose t) :
    192 ≤ average (fun x h => (raw a x (choose x h) : ℚ)) := by
  let e := actualExterior choose
  have hs : (∑ t, (price a t : ℚ)) = 60 := by exact_mod_cast price_total a
  have hn (t : Exclusions.Slot) : 0 ≤ (price a t : ℚ) * (e t - e (oldCut a)) := by
    by_cases ht : t = oldCut a
    · simp [ht]
    · have hp : (0 : ℚ) ≤ price a t := by exact_mod_cast price_away a t ht
      exact mul_nonneg hp (sub_nonneg.mpr (hmin t))
  have he : average (fun x h => (raw a x (choose x h) : ℚ)) = ∑ t, (price a t : ℚ) * e t := by
    simp only [raw, Int.cast_sum, Int.cast_mul]
    rw [FirstCycle.average_sum]
    exact sum_congr rfl fun t _ => FirstCycle.average_scale _ _
  calc
    (192 : ℚ) = 60 * (16/5) := by norm_num
    _ ≤ 60 * e (oldCut a) := mul_le_mul_of_nonneg_left hanchor (by norm_num)
    _ ≤ 60 * e (oldCut a) + ∑ t, (price a t : ℚ) * (e t - e (oldCut a)) :=
      le_add_of_nonneg_right (sum_nonneg fun t _ => hn t)
    _ = ∑ t, (price a t : ℚ) * e t := by
      simp only [mul_sub, Finset.sum_sub_distrib, ← Finset.sum_mul, hs]
      ring
    _ = _ := he.symm

/-- Every physical selector obeys the true mean half-range bound on
the second chart's normals 1, 9, 10, 12, and 14 when the old exterior
is minimal and at least 16/5. -/
theorem upper_for_every_decoder {m : ℕ} {L : Type*} [Fintype L] [DecidableEq L]
    (a : Fin 5) (choose : FlipPattern → Word m → L) (full : L → Label)
    (outsideSign : FlipPattern → Word m → Bool)
    (hanchor : 16/5 ≤ actualExterior (fun x h => full (choose x h)) (oldCut a))
    (hmin : ∀ t, actualExterior (fun x h => full (choose x h)) (oldCut a) ≤
      actualExterior (fun x h => full (choose x h)) t) :
    Distinct.actualMeanHalfRange ((Inputs.mk true a choose).physicalRule full outsideSign) ≤ 2/5 := by
  let p := Inputs.mk true a choose
  let f := p.physicalRule full outsideSign
  let base := fun x => (raw a x (Distinct.referenceLabel x) : ℚ)
  let paid := fun x h => (raw a x (full (choose x h)) : ℚ)
  let credit := fun x h => (transfer true a (p.favor (choose x h)) (full (choose x h)) x : ℚ)
  have hpoint (x h) : 3 * (cost x (f x h).2 : ℚ) ≤ base x - paid x h + 3 * credit x h := by
    change 3 * (cost x (mode true a (p.favor (choose x h)) (full (choose x h)) (outsideSign x h)) : ℚ) ≤ _
    dsimp only [base, paid, credit]
    exact_mod_cast cost_le a (p.favor (choose x h)) x (full (choose x h)) (outsideSign x h)
  have h := Distinct.average_mono hpoint
  rw [FirstCycle.average_scale, Distinct.average_add, Distinct.average_sub, Distinct.average_visible,
    FirstCycle.average_scale] at h
  have href : (∑ x, Distinct.uniform x * base x) = 195 := by
    simp only [base, Distinct.uniform, ← Finset.mul_sum, ← Int.cast_sum, reference_total]
    norm_num
  rw [href] at h
  have ht : average credit ≤ 0 := p.average_transfer full
  have hl : 192 ≤ average paid := raw_lower a _ hanchor hmin
  apply bound_of_cost f
  linarith

end Levine.FiveHats.Paired.Second
