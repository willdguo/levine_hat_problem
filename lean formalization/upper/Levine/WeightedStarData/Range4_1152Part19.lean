import Levine.WeightedStarQuick

namespace Levine.WeightedStarTests
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false


theorem w4_2064 : Holds (test 4) 2064 2076 := by
  rw [← WeightedStarBudget.Fast.quickAccept_eq]
  exact @tile WeightedStarBudget.Fast.quickAccept 2064 12 (by kernel_check_true)
theorem w4_2076 : Holds (test 4) 2076 2088 := by
  rw [← WeightedStarBudget.Fast.quickAccept_eq]
  exact @tile WeightedStarBudget.Fast.quickAccept 2076 12 (by kernel_check_true)
theorem w4_2088 : Holds (test 4) 2088 2100 := by
  rw [← WeightedStarBudget.Fast.quickAccept_eq]
  exact @tile WeightedStarBudget.Fast.quickAccept 2088 12 (by kernel_check_true)
theorem w4_2100 : Holds (test 4) 2100 2112 := by
  rw [← WeightedStarBudget.Fast.quickAccept_eq]
  exact @tile WeightedStarBudget.Fast.quickAccept 2100 12 (by kernel_check_true)

end Levine.WeightedStarTests
