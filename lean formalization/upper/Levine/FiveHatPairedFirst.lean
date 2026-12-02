import Levine.FiveHatPairedFirstPrices

/-! The five merged normals of the first cyclic template obey the
physical upper bound. A separate heavy bin is selected for each
physical output hat, using all hidden inputs. -/

namespace Levine.FiveHats.Paired.First

open FiniteGame Finset
open Distinct (Label Rule average)
open scoped BigOperators

theorem bound_of_cost {m : ℕ} (f : Rule m)
    (hc : average (fun x h => (cost x (f x h).2 : ℚ)) ≤ 1) :
    Distinct.actualMeanHalfRange f ≤ 2/5 := by
  let r := fun x h => code (f x h).2
  let os := fun x h => (f x h).2.2
  let g := FirstCycle.ruleOfDecoder 0 r os
  have hm (x h) : (g x h).2 = (f x h).2 := code_correct (f x h).2
  rw [← actualMean_congr hm]
  apply (FirstCycle.physical_le_model 0 r os).trans
  apply FirstCycle.mean_bound _ (FirstCycle.moved_nonneg _)
  rw [FirstCycle.integrate_moved]
  change average (fun x h => if FirstCycle.active x (code (f x h).2) then
    (FirstCycle.denom (x,(g x h).2) : ℚ) else 0) ≤ 1
  simp_rw [hm]
  convert hc using 1
  congr 1
  funext x h
  by_cases ha : FirstCycle.active x (code (f x h).2) <;> simp [cost, ha]

theorem raw_lower {m : ℕ} (choose : FlipPattern → Word m → Label)
    (hcut : ∀ i, 16/5 ≤ FirstCycle.actualExterior choose (cut i)) :
    16 ≤ average (fun x h => (raw x (choose x h) : ℚ)) := by
  have hsum := sum_le_sum (s := (univ : Finset Head)) (fun i _ => hcut i)
  have h16 : (∑ _ : Head, (16/5 : ℚ)) = 16 := by decide +kernel
  rw [h16] at hsum
  simp only [raw, Int.cast_sum]
  rw [FirstCycle.average_sum]
  exact hsum

/-- On each of the first template's merged normals 1, 9, 10, 12,
and 14, the five exterior inequalities bound the true mean half-range
for every selector on an arbitrary finite hidden stack. -/
theorem upper_for_every_decoder {m : ℕ} {L : Type*} [Fintype L] [DecidableEq L]
    (a : Fin 5) (choose : FlipPattern → Word m → L) (full : L → Label)
    (outsideSign : FlipPattern → Word m → Bool)
    (hcut : ∀ i, 16/5 ≤ FirstCycle.actualExterior (fun x h => full (choose x h)) (cut i)) :
    Distinct.actualMeanHalfRange ((Inputs.mk false a choose).physicalRule full outsideSign) ≤ 2/5 := by
  let p := Inputs.mk false a choose
  let f := p.physicalRule full outsideSign
  let base := fun x => (raw x (FirstCycle.referenceLabel x) : ℚ)
  let paid := fun x h => (raw x (full (choose x h)) : ℚ)
  let credit := fun x h =>
    (transfer false a (p.favor (choose x h)) (full (choose x h)) x : ℚ)
  have hpoint (x h) : (cost x (f x h).2 : ℚ) ≤ 4 * (base x - paid x h) + credit x h := by
    change (cost x (mode false a (p.favor (choose x h)) (full (choose x h)) (outsideSign x h)) : ℚ) ≤ _
    dsimp only [base, paid, credit]
    exact_mod_cast cost_le a (p.favor (choose x h)) x (full (choose x h)) (outsideSign x h)
  have h := Distinct.average_mono hpoint
  rw [Distinct.average_add, FirstCycle.average_scale, Distinct.average_sub, Distinct.average_visible] at h
  have href : (∑ x, Distinct.uniform x * base x) = 65/4 := by
    simp only [base, Distinct.uniform, ← Finset.mul_sum, ← Int.cast_sum, reference_total]
    norm_num
  rw [href] at h
  have ht : average credit ≤ 0 := p.average_transfer full
  have hl : 16 ≤ average paid := raw_lower _ hcut
  apply bound_of_cost f
  linarith

end Levine.FiveHats.Paired.First
