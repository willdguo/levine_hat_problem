import Levine.TriangleGain

/-! Pointwise response gains against physical outside competitors,
after fixing all auxiliary signs and exposing the three representatives. -/

namespace Levine.Triangle

open FiniteGame Finset
open scoped BigOperators Classical

noncomputable def realScore {n : ℕ} (g : Strategy n) (y : Word n) (i : Fin n) :=
  (score g y i:ℝ)/wordCount n

theorem realScore_mean {n : ℕ} (g : Strategy n) (y : Word n) (i : Fin n) :
    realScore g y i = 𝔼 x : Word n, sign (x i)*sign (y (g x)) := by
  have e (b : Bool) : (signed b:ℝ)=sign b := by cases b <;> norm_num [signed,sign]
  simp [realScore,score,Fintype.expect_eq_sum_div_card,wordCount,e]

theorem correlation_mean {n : ℕ} (f g : Strategy n) :
    (corrNumerator f g:ℝ)/(wordCount n:ℝ)^2 = 𝔼 y, realScore g y (f y) := by
  simp only [corrNumerator,Int.cast_sum,realScore,Fintype.expect_eq_sum_div_card,← Finset.sum_div,
    div_div,wordCount,sq]

theorem real_contrast_perturbation {n : ℕ} (g h : Strategy n) (y : Word n) (i k : Fin n) :
    realScore g y i-realScore g y k ≤ realScore h y i-realScore h y k+
      4*(signChanges g h y:ℝ)/wordCount n := by
  simp only [realScore,← sub_div,← add_div]
  apply div_le_div_of_nonneg_right _ (wordCount_pos n).le
  exact_mod_cast contrast_perturbation g h y i k

theorem corrected_outside_advantage {n : ℕ} (ex ey : Fin 3 ↪ Fin n) (g : Strategy n)
    (group : Fin n → Option (Fin 3)) (base : Word n)
    (groups : ∀ i, group (ey i)=some i) (rep : ∀ i, base (ey i)=false)
    (z : Word 3) (hm : ¬ mono z) (k : Fin n) (hk : k∉Set.range ex) :
    let y := targetWord group base z
    let g₁ := correctedChoice ex ey g group
    let C := changedClass ex g group base
    let t := changedFraction C
    let a := freeQuarter z
    realScore g₁ y k-realScore g₁ y (ex (backward z)) ≤ (∑ i, t i)-1/4-
      (t a-sign (z a)*changedMoment C a (ex (cyclePrev a)))/2 := by
  let y := targetWord group base z
  let g₀ := referenceChoice ex ey g
  let g₁ := correctedChoice ex ey g group
  let C := changedClass ex g group base
  let t := changedFraction C
  let v := changedMoment C
  let h := ex (backward z)
  let S (i : Fin n) := ∑ b, sign (z b)*v b i
  have hhead : headWord ey y=z := by funext i; simp [headWord,y,targetWord,groups,rep]
  have hg₀ (x : Word n) (hx : ¬mono (headWord ex x)) :
      g₀ x=ey (transition false (headWord ex x)) := by simp [g₀,referenceChoice,hx,transition]
  have baseGap := (physical_response_margins ex ey g₀ false hg₀ y (by rwa [hhead])).2 k hk
  rw [hhead] at baseGap
  change (Fintype.card (Word n):ℤ) ≤ 4*(score g₀ y h-score g₀ y k) at baseGap
  have gap' : (wordCount n:ℝ) ≤ 4*((score g₀ y h:ℝ)-(score g₀ y k:ℝ)) := by exact_mod_cast baseGap
  have gap : realScore g₀ y k-realScore g₀ y h ≤ -1/4 := by
    rw [realScore,realScore,← sub_div]
    apply (div_le_iff₀ (wordCount_pos n)).mpr
    linarith
  have shift (j : Fin n) : realScore g₁ y j-realScore g₀ y j = -(S j)/2 := by
    rw [realScore_mean,realScore_mean,← Finset.expect_sub_distrib]
    simp_rw [← mul_sub]
    exact physical_corrected_score ex ey g group base groups rep z j
  have sh := winning_head_shift ex v t (fun b => edge_moments ex g group base b) z hm
  change S h=_ at sh
  have per (b : Fin 3) : -t b ≤ sign (z b)*v b k := by
    rcases moment_bounds C b k with ⟨lo,hi⟩
    change -changedFraction C b ≤ sign (z b)*changedMoment C b k
    cases z b <;> simp [sign] <;> linarith
  have out := Finset.sum_le_sum (s:=(univ : Finset (Fin 3))) (fun b _ => per b)
  rw [Finset.sum_neg_distrib] at out
  change -(∑ i, t i) ≤ S k at out
  change realScore g₁ y k-realScore g₁ y h ≤ (∑ i, t i)-1/4-
    (t (freeQuarter z)-sign (z (freeQuarter z))*v (freeQuarter z) (ex (cyclePrev (freeQuarter z))))/2
  linarith [shift k,shift h]

end Levine.Triangle
