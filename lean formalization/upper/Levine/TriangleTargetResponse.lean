import Levine.TriangleWrong

/-! The complete best-response gain on the eight target triples,
conditional on all other signs. -/

namespace Levine.Triangle

open FiniteGame Finset
open scoped BigOperators Classical

noncomputable def oppositeChoice {n : ℕ} (ex ey : Fin 3 ↪ Fin n) (f : Strategy n) (y : Word n) :=
  if mono (headWord ey y) then f y else ex (backward (headWord ey y))

noncomputable def departures {n : ℕ} (ex ey : Fin 3 ↪ Fin n) (g : Strategy n) :=
  (univ : Finset (Word n)).filter fun x => ¬ mono (headWord ex x) ∧ g x ≠ ey (forward (headWord ex x))

private theorem departure_bound {n : ℕ} (ex ey : Fin 3 ↪ Fin n) (g : Strategy n) (y : Word n) :
    signChanges g (referenceChoice ex ey g) y ≤ (departures ex ey g).card := by
  apply Finset.card_le_card
  intro x hx
  have h := (Finset.mem_filter.mp hx).2
  by_cases monoX : mono (headWord ex x)
  · simp [referenceChoice,monoX] at h
  · refine Finset.mem_filter.mpr ⟨mem_univ _,monoX,?_⟩
    intro e
    exact h (by simp [referenceChoice,monoX,e])

theorem target_response_gain {n : ℕ} (ex ey : Fin 3 ↪ Fin n) (f g : Strategy n)
    (group : Fin n → Option (Fin 3)) (base : Word n)
    (groups : ∀ i, group (ey i)=some i) (rep : ∀ i, base (ey i)=false)
    (budget : 8*(departures ex ey g).card ≤ wordCount n) :
    let T := ∑ i, changedFraction (changedClass ex g group base) i
    let η := ((wrongSet ex g group).card:ℝ)/wordCount n
    let y := targetWord group base
    (𝔼 z : Word 3, (realScore g (y z) (f (y z))-realScore g (y z) (oppositeChoice ex ey f (y z)))) ≤
      (5/8)*max (T-1/4) 0 + (max (T-1/4+4*η) 0-max (T-1/4) 0)/2 := by
  let y := targetWord group base
  let g₀ := referenceChoice ex ey g
  let g₁ := correctedChoice ex ey g group
  let t := changedFraction (changedClass ex g group base)
  let val (a : Fin 3) := changedMoment (changedClass ex g group base) a (ex (cyclePrev a))
  let T := ∑ i, t i
  let η := ((wrongSet ex g group).card:ℝ)/wordCount n
  let v (z : Word 3) := T-1/4-(t (freeQuarter z)-sign (z (freeQuarter z))*val (freeQuarter z))/2
  let c (z : Word 3) := 4*(signChanges g g₁ (y z):ℝ)/wordCount n
  let R (z : Word 3) := realScore g (y z) (f (y z))-realScore g (y z) (oppositeChoice ex ey f (y z))
  let h (z : Word 3) := if ¬mono z then max (v z) 0 else 0
  have cn (z : Word 3) : 0 ≤ c z := by dsimp only [c]; positivity
  have cmax (z : Word 3) : c z ≤ 4*η := by
    have h := wrong_changes_le ex ey g group (y z)
    dsimp only [c,η,g₁]
    rw [mul_div_assoc]
    gcongr
  have cm : (𝔼 z, c z) = (4*η)/2 := by
    simp only [c, ← Finset.expect_div, ← Finset.mul_expect]
    have m := wrong_changes_mean ex ey g group base groups rep
    change (𝔼 z : Word 3, (signChanges g g₁ (y z):ℝ)) = _ at m
    rw [m]
    dsimp only [η]; ring
  have bounds (i : Fin 3) : -t i ≤ val i ∧ val i ≤ t i := moment_bounds _ _ _
  have vcap (z : Word 3) : v z ≤ T-1/4 := by
    dsimp only [v]
    rcases bounds (freeQuarter z) with ⟨lo,hi⟩
    cases z (freeQuarter z) <;> simp [sign] <;> linarith
  have head (z : Word 3) : headWord ey (y z)=z := by funext i; simp [headWord,y,targetWord,groups,rep]
  have point (z : Word 3) : R z ≤ h z + (max (v z+c z) 0 - max (v z) 0) := by
    have inc : max (v z) 0 ≤ max (v z+c z) 0 := max_le_max_right _ (by linarith [cn z])
    by_cases hm : mono z
    · have hy : oppositeChoice ex ey f (y z)=f (y z) := by simp [oppositeChoice,head,hm]
      dsimp only [R,h]
      rw [hy, sub_self, if_neg (not_not.mpr hm), zero_add]
      exact sub_nonneg.mpr inc
    · have ret : oppositeChoice ex ey f (y z) = ex (backward z) := by simp [oppositeChoice,head,hm]
      by_cases inside : f (y z)∈Set.range ex
      · obtain ⟨i,hi⟩ := inside
        have p := no_other_head_gain ex ey g g₀ false
          (fun x hx => by simp [g₀,referenceChoice,transition,hx])
          (y z) (by rwa [head]) (by
            exact (Nat.mul_le_mul_left 8 (departure_bound ex ey g (y z))).trans budget) i
        rw [head] at p
        change score g (y z) (ex i) ≤ score g (y z) (ex (backward z)) at p
        have h' : realScore g (y z) (ex i) ≤ realScore g (y z) (ex (backward z)) :=
          div_le_div_of_nonneg_right (by exact_mod_cast p) (wordCount_pos n).le
        dsimp only [R,h]
        rw [ret, ← hi, if_pos hm]
        linarith [le_max_right (v z+c z) 0]
      · have baseGap := corrected_outside_advantage ex ey g group base groups rep z hm (f (y z)) inside
        have full := real_contrast_perturbation g g₁ (y z) (f (y z)) (ex (backward z))
        change realScore g₁ (y z) (f (y z))-realScore g₁ (y z) (ex (backward z)) ≤ v z at baseGap
        change _ ≤ _ + c z at full
        dsimp only [R,h]
        rw [ret, if_pos hm]
        linarith [le_max_left (v z+c z) 0]
  have H := Finset.expect_le_expect (s:=(univ : Finset (Word 3))) (fun z _ => point z)
  rw [Finset.expect_add_distrib] at H
  have gain := mean_corrected_gain t val T rfl (fun i => by
    obtain ⟨l,b⟩ := bounds i; linarith) bounds
  change (𝔼 z, h z) ≤ _ at gain
  have exGain := mean_extra_gain v c vcap cn cmax cm.le
  change (𝔼 z, R z) ≤ (5/8)*max (T-1/4) 0+(max (T-1/4+4*η) 0-max (T-1/4) 0)/2
  linarith

end Levine.Triangle
