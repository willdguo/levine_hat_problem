import Levine.WeightedStarQuick

namespace Levine.WeightedStarTests
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false


theorem w4_2304 : Holds (test 4) 2304 2316 := by
  rw [← WeightedStarBudget.Fast.quickAccept_eq]
  exact @tile WeightedStarBudget.Fast.quickAccept 2304 12 (by kernel_check_true)
theorem w4_2316 : Holds (test 4) 2316 2328 := by
  rw [← WeightedStarBudget.Fast.quickAccept_eq]
  exact @tile WeightedStarBudget.Fast.quickAccept 2316 12 (by kernel_check_true)
theorem w4_2328 : Holds (test 4) 2328 2340 := by
  rw [← WeightedStarBudget.Fast.quickAccept_eq]
  exact @tile WeightedStarBudget.Fast.quickAccept 2328 12 (by kernel_check_true)
theorem w4_2340 : Holds (test 4) 2340 2352 := by
  rw [← WeightedStarBudget.Fast.quickAccept_eq]
  exact @tile WeightedStarBudget.Fast.quickAccept 2340 12 (by kernel_check_true)

end Levine.WeightedStarTests
