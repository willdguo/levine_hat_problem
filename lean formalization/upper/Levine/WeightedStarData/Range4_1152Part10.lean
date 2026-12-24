import Levine.WeightedStarQuick

namespace Levine.WeightedStarTests
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false


theorem w4_1632 : Holds (test 4) 1632 1644 := by
  rw [← WeightedStarBudget.Fast.quickAccept_eq]
  exact @tile WeightedStarBudget.Fast.quickAccept 1632 12 (by kernel_check_true)
theorem w4_1644 : Holds (test 4) 1644 1656 := by
  rw [← WeightedStarBudget.Fast.quickAccept_eq]
  exact @tile WeightedStarBudget.Fast.quickAccept 1644 12 (by kernel_check_true)
theorem w4_1656 : Holds (test 4) 1656 1668 := by
  rw [← WeightedStarBudget.Fast.quickAccept_eq]
  exact @tile WeightedStarBudget.Fast.quickAccept 1656 12 (by kernel_check_true)
theorem w4_1668 : Holds (test 4) 1668 1680 := by
  rw [← WeightedStarBudget.Fast.quickAccept_eq]
  exact @tile WeightedStarBudget.Fast.quickAccept 1668 12 (by kernel_check_true)

end Levine.WeightedStarTests
