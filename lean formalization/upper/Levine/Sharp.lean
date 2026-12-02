import Levine.Certificates
import Levine.Orbit
import Levine.Physical
import Mathlib.Data.Real.Archimedean

/-! The last step of the upper bound. We adjoin 2/5 to the set over
which the supremum is taken, so the argument does not use a lower-bound
strategy. All substantive family hypotheses are exposed in `HighFamilyCover`. -/

namespace Levine

open Finset FiniteGame Anchor
open scoped BigOperators Classical

private def responses : Set ℝ :=
  {v | v = 2/5 ∨ ∃ (n : ℕ) (hn : 0 < n) (g : Strategy n), v = bestValue hn g}

noncomputable def upperEnvelope : ℝ := sSup responses

private theorem responses_bounded : BddAbove responses := by
  refine ⟨1, ?_⟩
  intro v hv
  rcases hv with h | ⟨n, hn, g, rfl⟩
  · rw [h]
    norm_num
  · exact bestValue_le_one hn g

private theorem floor_mem : (2/5 : ℝ) ∈ responses := Or.inl rfl

theorem floor_le_upperEnvelope : (2/5 : ℝ) ≤ upperEnvelope :=
  le_csSup responses_bounded floor_mem

theorem bestValue_le_upperEnvelope {n : ℕ} (hn : 0 < n) (g : Strategy n) :
    bestValue hn g ≤ upperEnvelope :=
  le_csSup responses_bounded (Or.inr ⟨n, hn, g, rfl⟩ : bestValue hn g ∈ responses)

/-- The exact finite obligations discharged by the four families in the
manuscript. Two families share the first alternative. -/
def HighFamilyCover : Prop :=
  ∀ n (hn : 0 < n) (g : Strategy n), 2/5 < bestValue hn g →
    ∃ T : Three →ₗ[Bit] Observations n, Maximizes (halfRange hn g) T ∧
      let B := exterior (halfRange hn g) T
      ( (∀ y z, 16/5 < B y → 16/5 < B z →
            (7/8) * ((B y - 16/5) + (B z - 16/5)) ≤ 16/5 - B (y + z))
      ∨ (∃ K : AddSubgroup (Observations n), (∀ u, T u ∈ K) ∧
            ∀ y, 16/5 < B y → (∑ k : K, halfRange hn g (y+k.1)) ≤
                (Fintype.card K : ℝ) * (2/5))
      ∨ bestValue hn g ≤ 3/10 + upperEnvelope / 4
      ∨ ∃ (s : Finset (Observations n)) (J : ℝ), s.Nonempty ∧ 0 ≤ J ∧
          (∑ y ∈ s, B y) ≤ (s.card : ℝ) * (3 + upperEnvelope / 2 - J) ∧
          (∑ y ∈ sᶜ, max (B y - 16/5) 0) ≤ (s.card : ℝ) * J )

/-- Add the estimate on the agreement event to the positive excess on
its complement. The conditional discount cancels exactly. -/
theorem sum_le_of_agreement {A : Type*} [Fintype A] [DecidableEq A] (B : A → ℝ) (s : Finset A)
    {U J : ℝ} (hU : 2/5 ≤ U)
    (hin : (∑ y ∈ s, B y) ≤ (s.card : ℝ) * (3 + U/2 - J))
    (hout : (∑ y ∈ sᶜ, max (B y - 16/5) 0) ≤ (s.card : ℝ) * J) :
    ∑ y, B y ≤ (Fintype.card A : ℝ) * (16/5 + (U - 2/5)/2) := by
  classical
  have hc : (s.card : ℝ) + (sᶜ.card : ℝ) = (Fintype.card A : ℝ) := by
    exact_mod_cast Finset.card_add_card_compl s
  have hs : (s.card : ℝ) ≤ Fintype.card A := by exact_mod_cast Finset.card_le_univ s
  have hc' : (∑ y ∈ sᶜ, B y) ≤ (sᶜ.card : ℝ) * (16/5) + (s.card : ℝ) * J := by
    calc
      _ ≤ ∑ y ∈ sᶜ, (16/5 + max (B y - 16/5) 0) := by
        apply Finset.sum_le_sum
        intro y _
        linarith [le_max_left (B y - 16/5) 0]
      _ = (sᶜ.card : ℝ) * (16/5) + ∑ y ∈ sᶜ, max (B y - 16/5) 0 := by
        simp [Finset.sum_add_distrib]
      _ ≤ _ := add_le_add_left hout _
  calc
    _ = (∑ y ∈ s, B y) + ∑ y ∈ sᶜ, B y := (Finset.sum_add_sum_compl s B).symm
    _ ≤ _ := add_le_add hin hc'
    _ = (Fintype.card A : ℝ) * (16/5) + (s.card : ℝ) * ((U - 2/5)/2) := by rw [← hc]; ring
    _ ≤ (Fintype.card A : ℝ) * (16/5) + (Fintype.card A : ℝ) * ((U - 2/5)/2) :=
      add_le_add_left (mul_le_mul_of_nonneg_right hs (by linarith)) _
    _ = _ := by ring

private theorem response_contracts (cover : HighFamilyCover)
    {n : ℕ} (hn : 0 < n) (g : Strategy n) :
    bestValue hn g ≤ 2/5 + (upperEnvelope - 2/5)/4 := by
  have hU := floor_le_upperEnvelope
  by_cases h : 2/5 < bestValue hn g
  · obtain ⟨T, _, hcases⟩ := cover n hn g h
    let B := exterior (halfRange hn g) T
    have he : (∑ y, B y) = (wordCount n : ℝ) * (8 * bestValue hn g) :=
      sum_physical_exterior hn g T
    have hmean {b : ℝ} (hh : ∑ y, B y ≤ (Fintype.card (Observations n) : ℝ) * b) :
        8 * bestValue hn g ≤ b := by
      rw [he, observation_count] at hh
      exact le_of_mul_le_mul_left hh (wordCount_pos n)
    rcases hcases with hp | ⟨K, hK, hcoset⟩ | hd | ⟨s, J, _, _, hi, ho⟩
    · have hm := hmean (Certificate.sum_le_of_product_deficit B (16/5) Equiv.addLeft hp)
      linarith
    · have hm := hmean (sum_le_of_high_coset (halfRange hn g) T K hK hcoset)
      linarith
    · linarith
    · have hm := hmean (sum_le_of_agreement B s hU hi ho)
      linarith
  · push_neg at h
    linarith

theorem upperEnvelope_le_of_familyCover (cover : HighFamilyCover) : upperEnvelope ≤ 2/5 := by
  have hU := floor_le_upperEnvelope
  have bound : upperEnvelope ≤ 2/5 + (upperEnvelope - 2/5)/4 := by
    apply csSup_le ⟨_, floor_mem⟩
    intro v hv
    rcases hv with h | ⟨n, hn, g, rfl⟩
    · linarith
    · exact response_contracts cover hn g
  linarith

theorem finiteUpperBound_of_familyCover (cover : HighFamilyCover) (n : ℕ) (hn : 0 < n)
    (f g : Strategy n) : 20 * winningCount f g ≤ 7 * (wordCount n)^2 :=
  count_bound_of_bestValue hn f g <|
    (bestValue_le_upperEnvelope hn g).trans (upperEnvelope_le_of_familyCover cover)

end Levine
