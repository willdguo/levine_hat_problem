import Levine.FiveHatThirdBlocks.Group10

namespace Levine.FiveHats.Third.Checked

open Finset
open scoped BigOperators

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 32768

private theorem extrema_11 : ∀ j, ExtremaRow 2 (localWord 3 j) := by
  intro j
  fin_cases j <;> decide +kernel

private theorem intercepts_11 : ∀ j, FastAxisRow 2 (localWord 3 j) := by
  intro j
  fin_cases j <;> decide +kernel

theorem axes_11 (j : Fin 8) : AxisRow 2 (localWord 3 j) :=
  checked_axis _ _ (extrema_11 j) (intercepts_11 j)

end Levine.FiveHats.Third.Checked
