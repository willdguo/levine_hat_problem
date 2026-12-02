import Levine.FiveHatThirdBlocks.Group05

namespace Levine.FiveHats.Third.Checked

open Finset
open scoped BigOperators

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 32768

private theorem extrema_6 : ∀ j, ExtremaRow 1 (localWord 2 j) := by
  intro j
  fin_cases j <;> decide +kernel

private theorem intercepts_6 : ∀ j, FastAxisRow 1 (localWord 2 j) := by
  intro j
  fin_cases j <;> decide +kernel

theorem axes_6 (j : Fin 8) : AxisRow 1 (localWord 2 j) :=
  checked_axis _ _ (extrema_6 j) (intercepts_6 j)

theorem price_6 : PriceChecks 6 := by
  apply price_of_arrays
  · decide +kernel
  · decide +kernel
  · decide +kernel
  · decide +kernel
  · intro x
    fin_cases x <;> decide +kernel
  · decide +kernel

end Levine.FiveHats.Third.Checked
