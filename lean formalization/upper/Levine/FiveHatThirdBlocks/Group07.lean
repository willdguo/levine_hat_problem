import Levine.FiveHatThirdBlocks.Group06

namespace Levine.FiveHats.Third.Checked

open Finset
open scoped BigOperators

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 32768

private theorem extrema_7 : ∀ j, ExtremaRow 1 (localWord 3 j) := by
  intro j
  fin_cases j <;> decide +kernel

private theorem intercepts_7 : ∀ j, FastAxisRow 1 (localWord 3 j) := by
  intro j
  fin_cases j <;> decide +kernel

theorem axes_7 (j : Fin 8) : AxisRow 1 (localWord 3 j) :=
  checked_axis _ _ (extrema_7 j) (intercepts_7 j)

theorem price_7 : PriceChecks 7 := by
  apply price_of_arrays
  · decide +kernel
  · decide +kernel
  · decide +kernel
  · decide +kernel
  · intro x
    fin_cases x <;> decide +kernel
  · decide +kernel

end Levine.FiveHats.Third.Checked
