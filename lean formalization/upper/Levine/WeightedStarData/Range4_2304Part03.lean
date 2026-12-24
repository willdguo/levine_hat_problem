import Levine.WeightedStarQuick

namespace Levine.WeightedStarTests
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false


theorem w4_2448 : Holds (test 4) 2448 2460 := by
  rw [← WeightedStarBudget.Fast.quickAccept_eq]
  exact @tile WeightedStarBudget.Fast.quickAccept 2448 12 (by kernel_check_true)
theorem w4_2460 : Holds (test 4) 2460 2472 := by
  rw [← WeightedStarBudget.Fast.quickAccept_eq]
  exact @tile WeightedStarBudget.Fast.quickAccept 2460 12 (by kernel_check_true)
theorem w4_2472 : Holds (test 4) 2472 2484 := by
  rw [← WeightedStarBudget.Fast.quickAccept_eq]
  exact @tile WeightedStarBudget.Fast.quickAccept 2472 12 (by kernel_check_true)
theorem w4_2484 : Holds (test 4) 2484 2496 := by
  rw [← WeightedStarBudget.Fast.quickAccept_eq]
  exact @tile WeightedStarBudget.Fast.quickAccept 2484 12 (by kernel_check_true)

end Levine.WeightedStarTests
