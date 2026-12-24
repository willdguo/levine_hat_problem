import Levine.WeightedStarQuick

namespace Levine.WeightedStarTests
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false


theorem w4_3360 : Holds (test 4) 3360 3372 := by
  rw [← WeightedStarBudget.Fast.quickAccept_eq]
  exact @tile WeightedStarBudget.Fast.quickAccept 3360 12 (by kernel_check_true)
theorem w4_3372 : Holds (test 4) 3372 3384 := by
  rw [← WeightedStarBudget.Fast.quickAccept_eq]
  exact @tile WeightedStarBudget.Fast.quickAccept 3372 12 (by kernel_check_true)
theorem w4_3384 : Holds (test 4) 3384 3396 := by
  rw [← WeightedStarBudget.Fast.quickAccept_eq]
  exact @tile WeightedStarBudget.Fast.quickAccept 3384 12 (by kernel_check_true)
theorem w4_3396 : Holds (test 4) 3396 3408 := by
  rw [← WeightedStarBudget.Fast.quickAccept_eq]
  exact @tile WeightedStarBudget.Fast.quickAccept 3396 12 (by kernel_check_true)

end Levine.WeightedStarTests
