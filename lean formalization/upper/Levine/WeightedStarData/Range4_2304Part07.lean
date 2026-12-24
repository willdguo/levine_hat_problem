import Levine.WeightedStarQuick

namespace Levine.WeightedStarTests
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false


theorem w4_2640 : Holds (test 4) 2640 2652 := by
  rw [← WeightedStarBudget.Fast.quickAccept_eq]
  exact @tile WeightedStarBudget.Fast.quickAccept 2640 12 (by kernel_check_true)
theorem w4_2652 : Holds (test 4) 2652 2664 := by
  rw [← WeightedStarBudget.Fast.quickAccept_eq]
  exact @tile WeightedStarBudget.Fast.quickAccept 2652 12 (by kernel_check_true)
theorem w4_2664 : Holds (test 4) 2664 2676 := by
  rw [← WeightedStarBudget.Fast.quickAccept_eq]
  exact @tile WeightedStarBudget.Fast.quickAccept 2664 12 (by kernel_check_true)
theorem w4_2676 : Holds (test 4) 2676 2688 := by
  rw [← WeightedStarBudget.Fast.quickAccept_eq]
  exact @tile WeightedStarBudget.Fast.quickAccept 2676 12 (by kernel_check_true)

end Levine.WeightedStarTests
