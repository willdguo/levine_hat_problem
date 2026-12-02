import Levine.FiveHatThirdTables

namespace Levine.FiveHats.Third.Checked

open Finset
open scoped BigOperators

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 32768

private theorem extrema_0 : ∀ j, ExtremaRow 0 (localWord 0 j) := by
  intro j
  fin_cases j <;> decide +kernel

private theorem intercepts_0 : ∀ j, FastAxisRow 0 (localWord 0 j) := by
  intro j
  fin_cases j <;> decide +kernel

theorem axes_0 (j : Fin 8) : AxisRow 0 (localWord 0 j) :=
  checked_axis _ _ (extrema_0 j) (intercepts_0 j)

theorem price_0 : PriceChecks 0 := by
  apply price_of_arrays
  · decide +kernel
  · decide +kernel
  · decide +kernel
  · decide +kernel
  · intro x
    fin_cases x <;> decide +kernel
  · decide +kernel

end Levine.FiveHats.Third.Checked
