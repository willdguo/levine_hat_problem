import Levine.WeightedStarQuick

namespace Levine.WeightedStarTests
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false


theorem w4_2592 : Holds (test 4) 2592 2604 := by
  rw [← WeightedStarBudget.Fast.quickAccept_eq]
  exact @tile WeightedStarBudget.Fast.quickAccept 2592 12 (by kernel_check_true)
theorem w4_2604 : Holds (test 4) 2604 2616 := by
  rw [← WeightedStarBudget.Fast.quickAccept_eq]
  exact @tile WeightedStarBudget.Fast.quickAccept 2604 12 (by kernel_check_true)
theorem w4_2616 : Holds (test 4) 2616 2628 := by
  rw [← WeightedStarBudget.Fast.quickAccept_eq]
  exact @tile WeightedStarBudget.Fast.quickAccept 2616 12 (by kernel_check_true)
theorem w4_2628 : Holds (test 4) 2628 2640 := by
  rw [← WeightedStarBudget.Fast.quickAccept_eq]
  exact @tile WeightedStarBudget.Fast.quickAccept 2628 12 (by kernel_check_true)

end Levine.WeightedStarTests
