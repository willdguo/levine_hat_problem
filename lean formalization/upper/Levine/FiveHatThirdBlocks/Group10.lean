import Levine.FiveHatThirdBlocks.Group09

namespace Levine.FiveHats.Third.Checked

open Finset
open scoped BigOperators

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 32768

private theorem extrema_10 : ∀ j, ExtremaRow 2 (localWord 2 j) := by
  intro j
  fin_cases j <;> decide +kernel

private theorem intercepts_10 : ∀ j, FastAxisRow 2 (localWord 2 j) := by
  intro j
  fin_cases j <;> decide +kernel

theorem axes_10 (j : Fin 8) : AxisRow 2 (localWord 2 j) :=
  checked_axis _ _ (extrema_10 j) (intercepts_10 j)

end Levine.FiveHats.Third.Checked
