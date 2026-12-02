import Levine.FiveHatPairedFirst
import Levine.FiveHatPairedSecond

/-! One physical tie decision may be reused across several aligned
charts, even when their canonical orders on the two cells differ. -/

namespace Levine.FiveHats.Paired

open FiniteGame Finset HiddenSigns
open Distinct (Label Rule average)
open scoped BigOperators

namespace Inputs

variable {m : ℕ} {L : Type*} [DecidableEq L] (p : Inputs m L)

/-- Either side of an exact tie is legal. -/
def Heavier (side : L → Bool) : Prop := ∀ l,
  (∑ q, p.mass l (low p.second p.anchor (side l)) q) ≤
    ∑ q, p.mass l (high p.second p.anchor (side l)) q

def chosenRule (side : L → Bool) (full : L → Label) (os : FlipPattern → Word m → Bool) : Rule m :=
  fun x h => let l := p.choose x h
    (full l, mode p.second p.anchor (side l) (full l) (os x h))

theorem chosen_transfer [Fintype L] (full : L → Label) (side : L → Bool) (hs : p.Heavier side) :
    average (fun x h => (transfer p.second p.anchor (side (p.choose x h))
      (full (p.choose x h)) x : ℚ)) ≤ 0 := by
  let c := fun l => (allowance p.second p.anchor (side l) (full l) : ℚ)
  have hn (l : L) : 0 ≤ c l := by
    dsimp only [c]
    exact_mod_cast allowance_nonneg p.second p.anchor (side l) (full l)
  have hh := sum_le_sum (s := (univ : Finset L)) (fun l _ =>
    mul_le_mul_of_nonneg_left (hs l) (hn l))
  rw [p.site_average c (fun l => low p.second p.anchor (side l)),
    p.site_average c (fun l => high p.second p.anchor (side l))] at hh
  have expanded (x : FlipPattern) (h : Word m) :
      (transfer p.second p.anchor (side (p.choose x h)) (full (p.choose x h)) x : ℚ) =
        (if referenceCell p.second x = (low p.second p.anchor (side (p.choose x h))).val then c (p.choose x h) else 0) -
        (if referenceCell p.second x = (high p.second p.anchor (side (p.choose x h))).val then c (p.choose x h) else 0) := by
    simp only [transfer, Int.cast_sub, c]
    push_cast
    rfl
  simp_rw [expanded]
  rw [Distinct.average_sub]
  exact sub_nonpos.mpr hh

end Inputs

namespace First

/-- The heavy-side choice may use either cell on any equality of input masses. -/
theorem upper_with_ties {m : ℕ} {L : Type*} [Fintype L] [DecidableEq L]
    (a : Fin 5) (choose : FlipPattern → Word m → L) (full : L → Label)
    (outsideSign : FlipPattern → Word m → Bool) (side : L → Bool)
    (hs : (Inputs.mk false a choose).Heavier side)
    (hcut : ∀ i, 16/5 ≤ FirstCycle.actualExterior (fun x h => full (choose x h)) (cut i)) :
    Distinct.actualMeanHalfRange ((Inputs.mk false a choose).chosenRule side full outsideSign) ≤ 2/5 := by
  let p := Inputs.mk false a choose
  let f := p.chosenRule side full outsideSign
  let base := fun x => (raw x (FirstCycle.referenceLabel x) : ℚ)
  let paid := fun x h => (raw x (full (choose x h)) : ℚ)
  let credit := fun x h =>
    (transfer false a (side (choose x h)) (full (choose x h)) x : ℚ)
  have hpoint (x h) : (cost x (f x h).2 : ℚ) ≤ 4 * (base x - paid x h) + credit x h := by
    change (cost x (mode false a (side (choose x h)) (full (choose x h)) (outsideSign x h)) : ℚ) ≤ _
    dsimp only [base, paid, credit]
    exact_mod_cast cost_le a (side (choose x h)) x (full (choose x h)) (outsideSign x h)
  have h := Distinct.average_mono hpoint
  rw [Distinct.average_add, FirstCycle.average_scale, Distinct.average_sub, Distinct.average_visible] at h
  have href : (∑ x, Distinct.uniform x * base x) = 65/4 := by
    simp only [base, Distinct.uniform, ← Finset.mul_sum, ← Int.cast_sum, reference_total]
    norm_num
  rw [href] at h
  have ht : average credit ≤ 0 := p.chosen_transfer full side hs
  have hl : 16 ≤ average paid := raw_lower _ hcut
  apply bound_of_cost f
  linarith

end First

namespace Second

/-- The heavy-side choice may use either cell on any equality of input masses. -/
theorem upper_with_ties {m : ℕ} {L : Type*} [Fintype L] [DecidableEq L]
    (a : Fin 5) (choose : FlipPattern → Word m → L) (full : L → Label)
    (outsideSign : FlipPattern → Word m → Bool) (side : L → Bool)
    (hs : (Inputs.mk true a choose).Heavier side)
    (hanchor : 16/5 ≤ actualExterior (fun x h => full (choose x h)) (oldCut a))
    (hmin : ∀ t, actualExterior (fun x h => full (choose x h)) (oldCut a) ≤
      actualExterior (fun x h => full (choose x h)) t) :
    Distinct.actualMeanHalfRange ((Inputs.mk true a choose).chosenRule side full outsideSign) ≤ 2/5 := by
  let p := Inputs.mk true a choose
  let f := p.chosenRule side full outsideSign
  let base := fun x => (raw a x (Distinct.referenceLabel x) : ℚ)
  let paid := fun x h => (raw a x (full (choose x h)) : ℚ)
  let credit := fun x h => (transfer true a (side (choose x h)) (full (choose x h)) x : ℚ)
  have hpoint (x h) : 3 * (cost x (f x h).2 : ℚ) ≤ base x - paid x h + 3 * credit x h := by
    change 3 * (cost x (mode true a (side (choose x h)) (full (choose x h)) (outsideSign x h)) : ℚ) ≤ _
    dsimp only [base, paid, credit]
    exact_mod_cast cost_le a (side (choose x h)) x (full (choose x h)) (outsideSign x h)
  have h := Distinct.average_mono hpoint
  rw [FirstCycle.average_scale, Distinct.average_add, Distinct.average_sub, Distinct.average_visible,
    FirstCycle.average_scale] at h
  have href : (∑ x, Distinct.uniform x * base x) = 195 := by
    simp only [base, Distinct.uniform, ← Finset.mul_sum, ← Int.cast_sum, reference_total]
    norm_num
  rw [href] at h
  have ht : average credit ≤ 0 := p.chosen_transfer full side hs
  have hl : 192 ≤ average paid := raw_lower a _ hanchor hmin
  apply bound_of_cost f
  linarith

end Second

end Levine.FiveHats.Paired
