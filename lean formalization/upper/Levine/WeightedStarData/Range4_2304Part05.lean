import Levine.WeightedStarQuick

namespace Levine.WeightedStarTests
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false


theorem w4_2544 : Holds (test 4) 2544 2556 := by
  rw [← WeightedStarBudget.Fast.quickAccept_eq]
  exact @tile WeightedStarBudget.Fast.quickAccept 2544 12 (by kernel_check_true)
theorem w4_2556 : Holds (test 4) 2556 2568 := by
  rw [← WeightedStarBudget.Fast.quickAccept_eq]
  exact @tile WeightedStarBudget.Fast.quickAccept 2556 12 (by kernel_check_true)
theorem w4_2568 : Holds (test 4) 2568 2580 := by
  rw [← WeightedStarBudget.Fast.quickAccept_eq]
  exact @tile WeightedStarBudget.Fast.quickAccept 2568 12 (by kernel_check_true)
theorem w4_2580 : Holds (test 4) 2580 2592 := by
  rw [← WeightedStarBudget.Fast.quickAccept_eq]
  exact @tile WeightedStarBudget.Fast.quickAccept 2580 12 (by kernel_check_true)

end Levine.WeightedStarTests
