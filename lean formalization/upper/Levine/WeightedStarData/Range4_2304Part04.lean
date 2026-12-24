import Levine.WeightedStarQuick

namespace Levine.WeightedStarTests
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false


theorem w4_2496 : Holds (test 4) 2496 2508 := by
  rw [← WeightedStarBudget.Fast.quickAccept_eq]
  exact @tile WeightedStarBudget.Fast.quickAccept 2496 12 (by kernel_check_true)
theorem w4_2508 : Holds (test 4) 2508 2520 := by
  rw [← WeightedStarBudget.Fast.quickAccept_eq]
  exact @tile WeightedStarBudget.Fast.quickAccept 2508 12 (by kernel_check_true)
theorem w4_2520 : Holds (test 4) 2520 2532 := by
  rw [← WeightedStarBudget.Fast.quickAccept_eq]
  exact @tile WeightedStarBudget.Fast.quickAccept 2520 12 (by kernel_check_true)
theorem w4_2532 : Holds (test 4) 2532 2544 := by
  rw [← WeightedStarBudget.Fast.quickAccept_eq]
  exact @tile WeightedStarBudget.Fast.quickAccept 2532 12 (by kernel_check_true)

end Levine.WeightedStarTests
