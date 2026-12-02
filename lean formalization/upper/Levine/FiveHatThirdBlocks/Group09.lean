import Levine.FiveHatThirdBlocks.Group08

namespace Levine.FiveHats.Third.Checked

open Finset
open scoped BigOperators

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 32768

private theorem extrema_9 : ∀ j, ExtremaRow 2 (localWord 1 j) := by
  intro j
  fin_cases j <;> decide +kernel

private theorem intercepts_9 : ∀ j, FastAxisRow 2 (localWord 1 j) := by
  intro j
  fin_cases j <;> decide +kernel

theorem axes_9 (j : Fin 8) : AxisRow 2 (localWord 1 j) :=
  checked_axis _ _ (extrema_9 j) (intercepts_9 j)

end Levine.FiveHats.Third.Checked
