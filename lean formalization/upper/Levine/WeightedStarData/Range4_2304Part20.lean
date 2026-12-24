import Levine.WeightedStarQuick

namespace Levine.WeightedStarTests
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false


theorem w4_3264 : Holds (test 4) 3264 3276 := by
  rw [← WeightedStarBudget.Fast.quickAccept_eq]
  exact @tile WeightedStarBudget.Fast.quickAccept 3264 12 (by kernel_check_true)
theorem w4_3276 : Holds (test 4) 3276 3288 := by
  rw [← WeightedStarBudget.Fast.quickAccept_eq]
  exact @tile WeightedStarBudget.Fast.quickAccept 3276 12 (by kernel_check_true)
theorem w4_3288 : Holds (test 4) 3288 3300 := by
  rw [← WeightedStarBudget.Fast.quickAccept_eq]
  exact @tile WeightedStarBudget.Fast.quickAccept 3288 12 (by kernel_check_true)
theorem w4_3300 : Holds (test 4) 3300 3312 := by
  rw [← WeightedStarBudget.Fast.quickAccept_eq]
  exact @tile WeightedStarBudget.Fast.quickAccept 3300 12 (by kernel_check_true)

end Levine.WeightedStarTests
