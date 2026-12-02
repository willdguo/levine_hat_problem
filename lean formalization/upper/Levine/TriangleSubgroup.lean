import Levine.TriangleCompression
import Levine.TriangleInside
import Levine.TrianglePlan

/-! The agreement subgroup of the selected old classes, with both
of its conditional estimates expressed as sums over the physical cube. -/

namespace Levine.Triangle

open FiniteGame Anchor Finset
open scoped BigOperators Classical

variable {n : ℕ} {group : Fin n → Option (Fin 3)} {S : Finset (Fin n)}

noncomputable def Representatives.event (P : Representatives group S) : Finset (Observations n) :=
  univ.filter fun y => y∈agreementGroup P.merge

theorem Representatives.event_nonempty (P : Representatives group S) : P.event.Nonempty :=
  ⟨0, by simp [event]⟩

theorem Representatives.event_card (P : Representatives group S) :
    P.event.card = Fintype.card (agreementGroup P.merge) := by
  rw [Fintype.card_subtype]
  rfl

theorem Representatives.sum_inside (P : Representatives group S) (hn : 0<n) (g : Strategy n)
    (T : Three →ₗ[Bit] Observations n) (fixed : ∀ t, T t∈agreementGroup P.merge) {C : ℝ}
    (bound : 8*bestValue hn (P.merge ∘ g) ≤ C) :
    (∑ y∈P.event, exterior (halfRange hn g) T y) ≤ (P.event.card:ℝ)*C := by
  have h := (agreement_exterior hn g P.merge P.idem T fixed).trans_le bound
  rw [Fintype.expect_eq_sum_div_card,← P.event_card] at h
  have pos : 0<(P.event.card:ℝ) := by exact_mod_cast P.event_nonempty.card_pos
  rw [mul_comm]
  apply (div_le_iff₀ pos).mp
  convert h using 2
  apply Finset.sum_subtype
  intro y
  simp [event]

theorem Representatives.sum_outside (P : Representatives group S) (B : Observations n → ℝ)
    {L C : ℝ} (bound : (𝔼 y : Word n, max (B ((physicalWord n).symm y)-L) 0) ≤
      8/(2:ℝ)^S.card * C) :
    (∑ y∈P.eventᶜ,max (B y-L) 0) ≤ (P.event.card:ℝ)*C := by
  have avg : (𝔼 y : Observations n, max (B y-L) 0) =
      (𝔼 y : Word n, max (B ((physicalWord n).symm y)-L) 0) :=
    Fintype.expect_equiv (physicalWord n) _ _ (by simp)
  rw [← avg, Fintype.expect_eq_sum_div_card, observation_count, ← P.agreement_probability,
    ← P.event_card] at bound
  have scale : ((P.event.card:ℝ)/(wordCount n)*C)*(wordCount n) = P.event.card*C := by
    field_simp [ne_of_gt (wordCount_pos n)]
  refine le_trans ?_ (((div_le_iff₀ (wordCount_pos n)).mp bound).trans_eq scale)
  apply Finset.sum_le_sum_of_subset_of_nonneg (Finset.subset_univ _)
  intro j _ _
  exact le_max_right _ _

theorem select_representatives {ex : Fin 3 ↪ Fin n} {g : Strategy n} {s D : ℝ}
    (P : WeightPlan (labelMass ex g group) s D) (hD : D ≤ 1/8-((wrongSet ex g group).card:ℝ)/wordCount n) :
    Nonempty (Representatives group P.selected) := by
  refine ⟨chooseRepresentatives group P.selected (fun j h =>
    positive_label_class ex g group j (P.selected_positive j h)) ?_⟩
  intro i
  let J := (univ : Finset (Fin n)).filter fun j => group j=some i
  have mass := class_mass_lower ex g group i
  obtain ⟨j,hj⟩ := represented_class (labelMass ex g group) (labelMass_nonneg ex g group) J
    P.selected (D:=D) (by dsimp [J]; linarith) P.tail
  obtain ⟨h₁,h₂⟩ := Finset.mem_inter.mp hj
  exact ⟨j,h₂,(Finset.mem_filter.mp h₁).2⟩

theorem selected_discount (hn : 0<n) (ex : Fin 3 ↪ Fin n) (g : Strategy n) {s D : ℝ}
    (P : WeightPlan (labelMass ex g group) s D) (Q : Representatives group P.selected)
    (hD : D ≤ 1/8-((wrongSet ex g group).card:ℝ)/wordCount n) :
    8*bestValue hn (Q.merge ∘ g) ≤
      3+upperEnvelope/2-discount P.r (((wrongSet ex g group).card:ℝ)/wordCount n) P.u := by
  let w := residualWeight ex Q.heads (Q.merge ∘ g) group
  have residual : (∑ j,w j)=P.r := by
    simp only [w, Q.merged_residual]
    have comp : (univ.filter fun j => j∉P.selected)=P.selectedᶜ := by ext j; simp
    rw [WeightPlan.r,← comp,Finset.sum_filter]
    apply Finset.sum_congr rfl
    intro j _
    by_cases h : j∈P.selected <;> simp [h]
  have cap (j : Fin n) : w j≤ P.u := by
    dsimp only [w]
    rw [Q.merged_residual]
    by_cases h : j∈P.selected
    · simpa [h] using P.positive.le
    · simpa [h] using P.max_remaining j (Finset.mem_compl.mpr h)
  have dep := departure_fraction ex Q.heads (Q.merge ∘ g) group Q.group_at
  change ((departures ex Q.heads (Q.merge ∘ g)).card:ℝ)/wordCount n = _ + ∑ j,w j at dep
  rw [residual,Q.merged_wrong] at dep
  have hdep : ((departures ex Q.heads (Q.merge ∘ g)).card:ℝ)/wordCount n ≤ 1/8 := by
    rw [dep]
    have h : P.r≤D := P.tail
    linarith
  have budget : 8*(departures ex Q.heads (Q.merge ∘ g)).card ≤ wordCount n := by
    have h := (div_le_iff₀ (wordCount_pos n)).mp hdep
    exact_mod_cast (show (8:ℝ)*(departures ex Q.heads (Q.merge ∘ g)).card ≤ wordCount n by linarith)
  have gain := physical_discount hn ex Q.heads (bestResponse hn (Q.merge ∘ g)) (Q.merge ∘ g)
    group Q.group_at P.u budget cap
  change 8*bestValue hn (Q.merge ∘ g) ≤ 3+upperEnvelope/2-discount (∑ j,w j) _ P.u at gain
  rwa [residual,Q.merged_wrong] at gain

end Levine.Triangle
