import Levine.WeightedStarQuick

namespace Levine.WeightedStarTests
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false


theorem w4_2688 : Holds (test 4) 2688 2700 := by
  rw [← WeightedStarBudget.Fast.quickAccept_eq]
  exact @tile WeightedStarBudget.Fast.quickAccept 2688 12 (by kernel_check_true)
theorem w4_2700 : Holds (test 4) 2700 2712 := by
  rw [← WeightedStarBudget.Fast.quickAccept_eq]
  exact @tile WeightedStarBudget.Fast.quickAccept 2700 12 (by kernel_check_true)
theorem w4_2712 : Holds (test 4) 2712 2724 := by
  rw [← WeightedStarBudget.Fast.quickAccept_eq]
  exact @tile WeightedStarBudget.Fast.quickAccept 2712 12 (by kernel_check_true)
theorem w4_2724 : Holds (test 4) 2724 2736 := by
  rw [← WeightedStarBudget.Fast.quickAccept_eq]
  exact @tile WeightedStarBudget.Fast.quickAccept 2724 12 (by kernel_check_true)

end Levine.WeightedStarTests
