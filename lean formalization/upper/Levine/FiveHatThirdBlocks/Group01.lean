import Levine.FiveHatThirdBlocks.Group00

namespace Levine.FiveHats.Third.Checked

open Finset
open scoped BigOperators

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 32768

private theorem extrema_1 : ∀ j, ExtremaRow 0 (localWord 1 j) := by
  intro j
  fin_cases j <;> decide +kernel

private theorem intercepts_1 : ∀ j, FastAxisRow 0 (localWord 1 j) := by
  intro j
  fin_cases j <;> decide +kernel

theorem axes_1 (j : Fin 8) : AxisRow 0 (localWord 1 j) :=
  checked_axis _ _ (extrema_1 j) (intercepts_1 j)

theorem price_1 : PriceChecks 1 := by
  apply price_of_arrays
  · decide +kernel
  · decide +kernel
  · decide +kernel
  · decide +kernel
  · intro x
    fin_cases x <;> decide +kernel
  · decide +kernel

end Levine.FiveHats.Third.Checked
