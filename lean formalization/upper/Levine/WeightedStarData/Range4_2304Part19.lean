import Levine.WeightedStarQuick

namespace Levine.WeightedStarTests
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false


theorem w4_3216 : Holds (test 4) 3216 3228 := by
  rw [← WeightedStarBudget.Fast.quickAccept_eq]
  exact @tile WeightedStarBudget.Fast.quickAccept 3216 12 (by kernel_check_true)
theorem w4_3228 : Holds (test 4) 3228 3240 := by
  rw [← WeightedStarBudget.Fast.quickAccept_eq]
  exact @tile WeightedStarBudget.Fast.quickAccept 3228 12 (by kernel_check_true)
theorem w4_3240 : Holds (test 4) 3240 3252 := by
  rw [← WeightedStarBudget.Fast.quickAccept_eq]
  exact @tile WeightedStarBudget.Fast.quickAccept 3240 12 (by kernel_check_true)
theorem w4_3252 : Holds (test 4) 3252 3264 := by
  rw [← WeightedStarBudget.Fast.quickAccept_eq]
  exact @tile WeightedStarBudget.Fast.quickAccept 3252 12 (by kernel_check_true)

end Levine.WeightedStarTests
