import Levine.WeightedStarQuick

namespace Levine.WeightedStarTests
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false


theorem w4_3168 : Holds (test 4) 3168 3180 := by
  rw [← WeightedStarBudget.Fast.quickAccept_eq]
  exact @tile WeightedStarBudget.Fast.quickAccept 3168 12 (by kernel_check_true)
theorem w4_3180 : Holds (test 4) 3180 3192 := by
  rw [← WeightedStarBudget.Fast.quickAccept_eq]
  exact @tile WeightedStarBudget.Fast.quickAccept 3180 12 (by kernel_check_true)
theorem w4_3192 : Holds (test 4) 3192 3204 := by
  rw [← WeightedStarBudget.Fast.quickAccept_eq]
  exact @tile WeightedStarBudget.Fast.quickAccept 3192 12 (by kernel_check_true)
theorem w4_3204 : Holds (test 4) 3204 3216 := by
  rw [← WeightedStarBudget.Fast.quickAccept_eq]
  exact @tile WeightedStarBudget.Fast.quickAccept 3204 12 (by kernel_check_true)

end Levine.WeightedStarTests
