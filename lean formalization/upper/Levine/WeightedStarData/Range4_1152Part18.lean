import Levine.WeightedStarQuick

namespace Levine.WeightedStarTests
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false


theorem w4_2016 : Holds (test 4) 2016 2028 := by
  rw [← WeightedStarBudget.Fast.quickAccept_eq]
  exact @tile WeightedStarBudget.Fast.quickAccept 2016 12 (by kernel_check_true)
theorem w4_2028 : Holds (test 4) 2028 2040 := by
  rw [← WeightedStarBudget.Fast.quickAccept_eq]
  exact @tile WeightedStarBudget.Fast.quickAccept 2028 12 (by kernel_check_true)
theorem w4_2040 : Holds (test 4) 2040 2052 := by
  rw [← WeightedStarBudget.Fast.quickAccept_eq]
  exact @tile WeightedStarBudget.Fast.quickAccept 2040 12 (by kernel_check_true)
theorem w4_2052 : Holds (test 4) 2052 2064 := by
  rw [← WeightedStarBudget.Fast.quickAccept_eq]
  exact @tile WeightedStarBudget.Fast.quickAccept 2052 12 (by kernel_check_true)

end Levine.WeightedStarTests
