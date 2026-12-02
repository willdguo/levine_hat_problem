import Levine.TriangleTargetResponse
import Levine.TriangleResidual

/-! The agreement discount for an actual finite game. The two players'
selectors can use every one of their observed bits. -/

namespace Levine.Triangle

open FiniteGame Finset
open scoped BigOperators Classical

private theorem rescale_gain (Z η : ℝ) :
    (5/8)*max (4*Z-1/4) 0+(max (4*Z-1/4+4*η) 0-max (4*Z-1/4) 0)/2 =
      (1/2)*max (Z-1/16) 0+2*max (Z-(1/16-η)) 0 := by
  simp only [max_def]
  split_ifs <;> linarith

/-- The subgroup estimate follows from the real residual label masses
of the given selector. Its only size hypotheses are the 1/8 departure
budget and the individual atom cap u. -/
theorem physical_discount {n : ℕ} (hn : 0<n) (ex ey : Fin 3 ↪ Fin n) (f g : Strategy n)
    (group : Fin n → Option (Fin 3)) (groups : ∀ i, group (ey i)=some i) (u : ℝ)
    (budget : 8*(departures ex ey g).card ≤ wordCount n)
    (cap : ∀ j, residualWeight ex ey g group j ≤ u) :
    let w := residualWeight ex ey g group
    let η := ((wrongSet ex g group).card:ℝ)/wordCount n
    8*((corrNumerator f g:ℝ)/(wordCount n:ℝ)^2) ≤
      3+upperEnvelope/2-discount (∑ j, w j) η u := by
  let w := residualWeight ex ey g group
  let η := ((wrongSet ex g group).card:ℝ)/wordCount n
  let f₀ := oppositeChoice ex ey f
  let g₀ := referenceChoice ex ey g
  let Z (b : Word n) := mismatchMass w b
  let R (y : Word n) := realScore g y (f y)-realScore g y (f₀ y)
  let base (b : Word n) := clearHeads ey b
  have point (b : Word n) : (𝔼 z : Word 3, R (targetWord group (base b) z)) ≤
      (1/2)*max (Z b-1/16) 0+2*max (Z b-(1/16-η)) 0 := by
    have h := target_response_gain ex ey f g group (base b) groups (clearHeads_at ey b) budget
    dsimp only at h
    change (𝔼 z : Word 3, R (targetWord group (base b) z)) ≤ _ at h
    rw [show (∑ i,changedFraction (changedClass ex g group (base b)) i)=4*Z b from
      fraction_as_mismatch ex ey g group b] at h
    exact h.trans_eq (rescale_gain (Z b) η)
  have avg := Finset.expect_le_expect (s:=(univ : Finset (Word n))) (fun b _ => point b)
  rw [Finset.expect_add_distrib, ← Finset.mul_expect, ← Finset.mul_expect] at avg
  have law := target_law ey group groups R
  change (𝔼 b : Word n, 𝔼 z : Word 3, R (targetWord group (base b) z)) = (𝔼 y, R y) at law
  rw [law] at avg
  have norm : (𝔼 y, R y) = (corrNumerator f g:ℝ)/(wordCount n:ℝ)^2 -
      (corrNumerator f₀ g:ℝ)/(wordCount n:ℝ)^2 := by
    rw [correlation_mean,correlation_mean]
    exact Finset.expect_sub_distrib _ _ _
  rw [norm] at avg
  have ref := reference_minus_loss hn ex ey f₀ g₀ g
    (fun y hy => if_neg hy) (fun x hx => if_neg hx) (fun x hx => if_pos hx)
  have errs : (univ.filter fun x : Word n => ¬mono (headWord ex x) ∧ g x ≠ g₀ x)=departures ex ey g := by
    ext x
    by_cases hm : mono (headWord ex x) <;> simp [hm,departures,g₀,referenceChoice]
  rw [errs] at ref
  have D : ((departures ex ey g).card:ℝ)/wordCount n=η+∑ j,w j := departure_fraction ex ey g group groups
  have costs : ((departures ex ey g).card:ℝ)/(4*wordCount n) = (η+∑ j,w j)/4 := by
    rw [← D]; ring
  rw [costs] at ref
  have nn (j : Fin n) : 0 ≤ w j := by
    dsimp only [w,residualWeight,labelMass]
    split_ifs <;> positivity
  apply agreement_discount w u η upperEnvelope _ nn cap
  change _ ≤ 3+upperEnvelope/2-2*((∑ j,w j)+η)+4*(𝔼 b, max (Z b-1/16) 0)+
    16*(𝔼 b,max (Z b-(1/16-η)) 0)
  linarith

end Levine.Triangle
