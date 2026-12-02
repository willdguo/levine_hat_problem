import Levine.FiveHatThirdBlocks.Group04

namespace Levine.FiveHats.Third.Checked

open Finset
open scoped BigOperators

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 32768

private theorem extrema_5 : ∀ j, ExtremaRow 1 (localWord 1 j) := by
  intro j
  fin_cases j <;> decide +kernel

private theorem intercepts_5 : ∀ j, FastAxisRow 1 (localWord 1 j) := by
  intro j
  fin_cases j <;> decide +kernel

theorem axes_5 (j : Fin 8) : AxisRow 1 (localWord 1 j) :=
  checked_axis _ _ (extrema_5 j) (intercepts_5 j)

theorem price_5 : PriceChecks 5 := by
  apply price_of_arrays
  · decide +kernel
  · decide +kernel
  · decide +kernel
  · decide +kernel
  · intro x
    fin_cases x <;> decide +kernel
  · decide +kernel

end Levine.FiveHats.Third.Checked
