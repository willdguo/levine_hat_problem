import Levine.FiveHatThirdBlocks.Group07

namespace Levine.FiveHats.Third.Checked

open Finset
open scoped BigOperators

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 32768

private theorem extrema_8 : ∀ j, ExtremaRow 2 (localWord 0 j) := by
  intro j
  fin_cases j <;> decide +kernel

private theorem intercepts_8 : ∀ j, FastAxisRow 2 (localWord 0 j) := by
  intro j
  fin_cases j <;> decide +kernel

theorem axes_8 (j : Fin 8) : AxisRow 2 (localWord 0 j) :=
  checked_axis _ _ (extrema_8 j) (intercepts_8 j)

theorem price_8 : PriceChecks 8 := by
  apply price_of_arrays
  · decide +kernel
  · decide +kernel
  · decide +kernel
  · decide +kernel
  · intro x
    fin_cases x <;> decide +kernel
  · decide +kernel

end Levine.FiveHats.Third.Checked
