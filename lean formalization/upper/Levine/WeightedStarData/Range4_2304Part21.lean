import Levine.WeightedStarQuick

namespace Levine.WeightedStarTests
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false


theorem w4_3312 : Holds (test 4) 3312 3324 := by
  rw [← WeightedStarBudget.Fast.quickAccept_eq]
  exact @tile WeightedStarBudget.Fast.quickAccept 3312 12 (by kernel_check_true)
theorem w4_3324 : Holds (test 4) 3324 3336 := by
  rw [← WeightedStarBudget.Fast.quickAccept_eq]
  exact @tile WeightedStarBudget.Fast.quickAccept 3324 12 (by kernel_check_true)
theorem w4_3336 : Holds (test 4) 3336 3348 := by
  rw [← WeightedStarBudget.Fast.quickAccept_eq]
  exact @tile WeightedStarBudget.Fast.quickAccept 3336 12 (by kernel_check_true)
theorem w4_3348 : Holds (test 4) 3348 3360 := by
  rw [← WeightedStarBudget.Fast.quickAccept_eq]
  exact @tile WeightedStarBudget.Fast.quickAccept 3348 12 (by kernel_check_true)

end Levine.WeightedStarTests
