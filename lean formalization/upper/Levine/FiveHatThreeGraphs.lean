import Levine.FiveHatThirdCertified
import Levine.FiveHatThirdJointChecks
import Levine.FiveHatThirdFamily
import Levine.Classification

/-! Sharp upper bound for the complete three-graph five-hat branch. -/

namespace Levine.FiveHats

open Anchor FiniteGame

/-- Every high physical exterior can independently realize any of the
three surviving five-hat graphs. The actual strategy may use every
other input hat and may choose arbitrary endpoints and old normals. -/
theorem upper_of_three_five_hat_graphs {n : ℕ} {hn : 0<n} {g : Strategy n}
    {T : Three →ₗ[Bit] Observations n} (hT : Maximizes (halfRange hn g) T)
    (graphs : Third.HighFive hn g T) : bestValue hn g ≤ 2/5 :=
  Third.Mixed.upper_of_three Third.Mixed.Checked.verified Third.Mixed.Roster.verified
    Third.checked_axes Third.checked_prices hT graphs

/-- The three records are exactly entries one, two, and three of the
physical core catalogue. This discharges its five-hat averaging case. -/
theorem fiveHatAverages : Classification.FiveHatAverages := by
  intro n hn g T hT high all
  apply (high.not_ge (upper_of_three_five_hat_graphs hT ?_)).elim
  intro y hy
  obtain ⟨k,hk,hk',occurs⟩ := all y hy
  have index : k.val=1 ∨ k.val=2 ∨ k.val=3 := by omega
  rcases index with h|h|h
  · have e : k=1 := Fin.ext h
    subst k
    exact Or.inr occurs
  · have e : k=2 := Fin.ext h
    subst k
    exact Or.inl ⟨false,occurs⟩
  · have e : k=3 := Fin.ext h
    subst k
    exact Or.inl ⟨true,occurs⟩

end Levine.FiveHats
