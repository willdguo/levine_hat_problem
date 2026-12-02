import Levine.FiveHatThirdBlocks.Group02

namespace Levine.FiveHats.Third.Checked

open Finset
open scoped BigOperators

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 32768

private theorem extrema_3 : ∀ j, ExtremaRow 0 (localWord 3 j) := by
  intro j
  fin_cases j <;> decide +kernel

private theorem intercepts_3 : ∀ j, FastAxisRow 0 (localWord 3 j) := by
  intro j
  fin_cases j <;> decide +kernel

theorem axes_3 (j : Fin 8) : AxisRow 0 (localWord 3 j) :=
  checked_axis _ _ (extrema_3 j) (intercepts_3 j)

theorem price_3 : PriceChecks 3 := by
  apply price_of_arrays
  · decide +kernel
  · decide +kernel
  · decide +kernel
  · decide +kernel
  · intro x
    fin_cases x <;> decide +kernel
  · decide +kernel

end Levine.FiveHats.Third.Checked
