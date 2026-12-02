import Levine.TriangleSubgroup
import Levine.TriangleBalance

/-! The analytic repeated-triangle case. The two local error prices
are applied to actual words, and the last alternatives have exactly the
normalization of the unrestricted envelope theorem. -/

namespace Levine.Triangle

open FiniteGame Anchor Finset
open scoped BigOperators Classical

private theorem nonnegative_mismatch {ι : Type*} [Fintype ι] (w : ι → ℝ)
    (hw : ∀ j, 0≤w j) (b : ι → Bool) : 0≤mismatchMass w b :=
  Finset.sum_nonneg fun j _ => by split_ifs <;> first | apply hw | rfl

theorem positive_high {n : ℕ} (hn : 0<n) (g : Strategy n) (T : Three →ₗ[Bit] Observations n)
    (h : 2/5 < bestValue hn g) : ∃ y, 16/5 < exterior (halfRange hn g) T y := by
  by_contra! low
  have bound := Finset.sum_le_sum (s:=(univ : Finset (Observations n))) (fun y _ => low y)
  rw [sum_exterior,sum_halfRange] at bound
  simp only [Finset.sum_const,Finset.card_univ,observation_count,nsmul_eq_mul] at bound
  nlinarith [mul_pos (wordCount_pos n) (sub_pos.mpr h)]

private theorem spectral_reserve {n : ℕ} (hn : 0<n) (ex : Fin 3 ↪ Fin n) (g : Strategy n)
    (group : Fin n → Option (Fin 3)) {η D : ℝ}
    (wrong : ((wrongSet ex g group).card:ℝ)/wordCount n=η)
    (heta : 0≤η) (hetaMax : η≤3/80)
    (P : WeightPlan (labelMass ex g group) (errorThreshold η) D)
    (large : 3/10+upperEnvelope/4 < bestValue hn g) :
    P.picked.card*P.u+P.r < residualCap η P.u := by
  let w := labelMass ex g group
  let E := ∑ j,w j*unitCost (w j)
  have bound := spectral_envelope hn ex g group
  rw [wrong] at bound
  change bestValue hn g ≤ Real.sqrt E+η+upperEnvelope/4 at bound
  have hs : errorThreshold η≤13/640 := (min_le_right ..).trans (by linarith)
  have hu := P.light.trans hs
  have epos : 0<E := Real.sqrt_pos.mp (by linarith)
  have charge := total_spectral_charge P.heavyᶜ w P.positive.le (hu.trans (by norm_num))
    (labelMass_nonneg ex g group) (fun j h => (P.nonheavy_small j h).trans hs)
  dsimp only at charge
  rw [P.reserve] at charge
  have total := total_correct_mass ex g group
  rw [wrong] at total
  change (∑ j,w j)+η=3/4 at total
  apply reserve_lt_cap P.positive.le hu (by linarith : η<3/10) epos.le _ _ large
  · linarith
  · change E≤_ at charge
    rw [show (∑ j,w j)=3/4-η by linarith] at charge
    exact charge

private theorem no_light_outside {n : ℕ} (B : Observations n → ℝ) (group : Fin n → Option (Fin 3))
    (target : Word 3 → Word n)
    (classes : ∀ z i j k, group j=some i → group k=some i → target z j=target z k)
    (w : Fin n → ℝ) (hw : ∀ j, 0≤w j) {s D : ℝ} (P : WeightPlan w s D)
    (Q : Representatives group P.selected) (empty : P.picked=∅)
    (localPrice : ∀ y, 16/5 < B y → ∃ z : Word 3,
      mismatchMass w (mismatchBits (target z) (physicalWord n y)) < s) :
    (∑ y∈Q.eventᶜ, max (B y-16/5) 0) = 0 := by
  apply Finset.sum_eq_zero
  intro y hy
  apply max_eq_right
  by_contra! contra
  obtain ⟨z,hz⟩ := localPrice y (by linarith)
  have correct (j : Fin n) (hj : j∈P.selected) : (physicalWord n y) j = target z j := by
    have hH : j∈P.heavy := by simpa [WeightPlan.selected,empty] using hj
    exact heavy_correct w hw _ _ hz j ((P.heavy_iff j).mp hH)
  apply (Finset.mem_compl.mp hy)
  apply Finset.mem_filter.mpr ⟨mem_univ _,?_⟩
  intro j
  by_cases h : j∈P.selected
  · obtain ⟨i,hi,eq⟩ := Q.selected_merge h
    rw [eq]
    exact bitToHat.injective ((correct j h).trans ((classes z i j (Q.heads i) hi (Q.group_at i)).trans
      (correct (Q.heads i) (Q.selected i)).symm))
  · simp [Representatives.merge,h]

/-- A common assignment of the three old classes, together with the two
local error prices for each high physical exterior, suffices for the
repeated-triangle alternative in the unrestricted finite game. -/
theorem repeated_triangle_branch {n : ℕ} (hn : 0<n) (g : Strategy n) (T : Three →ₗ[Bit] Observations n)
    (ex : Fin 3 ↪ Fin n) (group : Fin n → Option (Fin 3)) (target : Word 3 → Word n)
    (anchorClasses : ∀ t i j k, group j=some i → group k=some i → T t j=T t k)
    (targetClasses : ∀ z i j k, group j=some i → group k=some i → target z j=target z k)
    (prices : ∀ y, 16/5 < exterior (halfRange hn g) T y → ∃ z : Word 3,
      let B := exterior (halfRange hn g) T y
      let q := mismatchMass (labelMass ex g group) (mismatchBits (target z) (physicalWord n y))
      let η := ((wrongSet ex g group).card:ℝ)/wordCount n
      q+η ≤ (3/4)*(13/4-B) ∧ q+η/4 ≤ (13/32)*(13/4-B)) :
    let B := exterior (halfRange hn g) T
    bestValue hn g ≤ 3/10+upperEnvelope/4 ∨
      ∃ (A : Finset (Observations n)) (J : ℝ), A.Nonempty ∧ 0≤J ∧
        (∑ y∈A, B y) ≤ (A.card:ℝ)*(3+upperEnvelope/2-J) ∧
        (∑ y∈Aᶜ, max (B y-16/5) 0) ≤ (A.card:ℝ)*J := by
  let B := exterior (halfRange hn g) T
  let w := labelMass ex g group
  let η := ((wrongSet ex g group).card:ℝ)/wordCount n
  let s := errorThreshold η
  let q (z : Word 3) (y : Observations n) := mismatchMass w (mismatchBits (target z) (physicalWord n y))
  have hw := labelMass_nonneg ex g group
  have hη : 0≤η := by dsimp [η]; positivity
  have localPrice (y : Observations n) (h : 16/5<B y) :
      ∃ z : Word 3, q z y<s ∧ B y-16/5 ≤ (32/13)*(s-q z y) := by
    obtain ⟨z,h₁,h₂⟩ := prices y h
    exact ⟨z,high_excess h h₁ h₂⟩
  by_cases small : bestValue hn g ≤ 3/10+upperEnvelope/4
  · exact Or.inl small
  right
  have large := lt_of_not_ge small
  obtain ⟨y,h⟩ := positive_high hn g T (by linarith [floor_le_upperEnvelope])
  obtain ⟨z,hz,_⟩ := localPrice y h
  have hs : 0<s := lt_of_le_of_lt (nonnegative_mismatch w hw _) hz
  have maxEta : η≤3/80 := by
    have h : s≤3/80-η := min_le_left ..
    linarith
  obtain ⟨D,lower,upper,noLights,withLights⟩ := Numerics.continuous_balance hη maxEta
  obtain ⟨P⟩ := exists_weight_plan w hs lower
  obtain ⟨Q⟩ := select_representatives P upper
  let J := discount P.r η P.u
  have hin := Q.sum_inside hn g T (Q.anchor_agrees T anchorClasses)
    (selected_discount hn ex g P Q upper)
  have hr : 0≤P.r := Finset.sum_nonneg fun j _ => hw j
  by_cases empty : P.picked=∅
  · have hJ : 0≤J := by
      change 0≤discount P.r η P.u
      rw [P.empty_weight empty]
      exact noLights _ hr P.tail
    refine ⟨Q.event,J,Q.event_nonempty,hJ,hin,?_⟩
    rw [no_light_outside B group target targetClasses w hw P Q empty
      (fun y hy => (localPrice y hy).imp (fun z h => h.1))]
    positivity
  · obtain ⟨a,cover⟩ := withLights P.u P.positive P.light
    have price := cover P.r (P.last (Finset.nonempty_iff_ne_empty.mpr empty)).le P.tail
    let a' : ℝ := Numerics.priceNat a
    have ha : 0<a' := by dsimp [a',Numerics.priceNat]; positivity
    have price₀ : 0≤exteriorPrice s (residualCap η P.u) P.r P.u a' := by
      unfold exteriorPrice
      have := P.positive
      positivity
    have hJ : 0≤J := price₀.trans price
    refine ⟨Q.event,J,Q.event_nonempty,hJ,hin,?_⟩
    have phys (b : Word n) (hb : 16/5 < B ((physicalWord n).symm b)) := localPrice _ hb
    have outside := product_exterior_bound (fun b => B ((physicalWord n).symm b)) target P.heavy w
      P.picked.card hw (fun j h => (P.heavy_iff j).mp h) P.positive ha
      (fun b hb => by simpa [q] using phys b hb) P.exterior_reserve
      (spectral_reserve hn ex g group rfl hη maxEta P large).le
    apply Q.sum_outside B
    have card : P.selected.card=P.heavy.card+P.picked.card := Finset.card_union_of_disjoint P.disjoint
    rw [card]
    exact outside.trans (mul_le_mul_of_nonneg_left price (by positivity))

end Levine.Triangle
