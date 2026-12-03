import Levine.LowerBridge

namespace Levine

/-- Winning probabilities of pairs of measurable rules on the two independent stacks. -/
def attainableWinProbabilities : Set ℝ :=
  {p | ∃ f g : Rule, Measurable f ∧ Measurable g ∧ winProbability f g = p}

/-- The two-player value (V₂) is the supremum over measurable rules. -/
noncomputable def gameValue : ℝ := sSup attainableWinProbabilities

private theorem attainable_nonempty : attainableWinProbabilities.Nonempty :=
  ⟨_, (fun _ => 0), (fun _ => 0), measurable_const, measurable_const, rfl⟩

private theorem attainable_bounded : BddAbove attainableWinProbabilities := by
  refine ⟨1, ?_⟩
  rintro p ⟨f, g, _, _, rfl⟩
  exact MeasureTheory.measureReal_le_one

/-- The finite cyclic strategies give the lower bound on the supremum. -/
theorem target_le_gameValue : (7 / 20 : ℝ) ≤ gameValue := by
  by_contra! h
  obtain ⟨f, g, hf, hg, hw⟩ :=
    CyclicLower.measurable_arbitrarily_close (sub_pos.mpr h)
  have hmem : winProbability f g ∈ attainableWinProbabilities := ⟨f, g, hf, hg, rfl⟩
  have hle : winProbability f g ≤ gameValue := le_csSup attainable_bounded hmem
  linarith

theorem gameValue_eq_of_unrestrictedUpperBound (upper : UnrestrictedUpperBound) :
    gameValue = 7 / 20 := by
  apply le_antisymm _ target_le_gameValue
  apply csSup_le attainable_nonempty
  rintro p ⟨f, g, hf, hg, rfl⟩
  exact upper f g hf.aemeasurable hg.aemeasurable

end Levine
