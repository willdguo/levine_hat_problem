import Levine.FiveHatThirdBlocks.Group11
import Levine.FiveHatThirdDistinct

/-! Verified physical prices and a genuine local orbit bound for all
nine surviving normals of the third five-hat record. -/

namespace Levine.FiveHats.Third

open Anchor CutSpace FiniteGame Finset GraphRelabel HiddenSigns Joint
open scoped BigOperators

private theorem axes_for (t : Template) (p : Fin 4) (j : Fin 8) : AxisRow t (Checked.localWord p j) := by
  fin_cases t <;> fin_cases p
  · exact Checked.axes_0 j
  · exact Checked.axes_1 j
  · exact Checked.axes_2 j
  · exact Checked.axes_3 j
  · exact Checked.axes_4 j
  · exact Checked.axes_5 j
  · exact Checked.axes_6 j
  · exact Checked.axes_7 j
  · exact Checked.axes_8 j
  · exact Checked.axes_9 j
  · exact Checked.axes_10 j
  · exact Checked.axes_11 j

theorem checked_axes (t : Template) (x : FlipPattern) : AxisRow t x := by
  let p : Fin 4 := ⟨x.val/8,by omega⟩
  let j : Fin 8 := ⟨x.val%8,Nat.mod_lt _ (by decide)⟩
  have h : Checked.localWord p j=x := Fin.ext (by simp only [Checked.localWord,p,j];omega)
  exact h ▸ axes_for t p j

theorem checked_prices (a : Normal) : PriceChecks a := by
  fin_cases a
  · exact Checked.price_0
  · exact Checked.price_1
  · exact Checked.price_2
  · exact Checked.price_3
  · exact Checked.price_4
  · exact Checked.price_5
  · exact Checked.price_6
  · exact Checked.price_7
  · exact Checked.price_8


/-- A high occurrence of graph 464 gives a true physical flip
subgroup whose mean signed half-range is at most two fifths. -/
theorem high_third_coset {n : ℕ} {hn : 0<n} {g : Strategy n} {T : Three →ₗ[Bit] Observations n}
    {y : Observations n} (hT : Maximizes (halfRange hn g) T)
    (hy : 16/5 < exterior (halfRange hn g) T y) (occurs : OccursOnChart hn g T y signature) :
    ∃ bin : Fin n → Head ⊕ Unit, OrbitBound hn g T y bin := by
  obtain ⟨C⟩ := Chart.of_occurs occurs
  exact C.local_coset hT hy checked_axes checked_prices

/-- If the old arrows use five hats, all three graph records can occur
in the same strategy. Their common eight physical old-frequency bins
give the global best-response upper bound. -/
theorem upper_of_three_graphs_five_old_hats {n : ℕ} (hn : 0<n) (g : Strategy n)
    (T : Three →ₗ[Bit] Observations n) (hT : Maximizes (halfRange hn g) T)
    (all : HighFive hn g T) (count : oldHatCount hn g T=5) : bestValue hn g ≤ 2/5 :=
  upper_of_five_old_hats hn g T hT all count checked_axes checked_prices

end Levine.FiveHats.Third
