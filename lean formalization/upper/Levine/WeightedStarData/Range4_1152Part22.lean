import Levine.WeightedStarQuick

namespace Levine.WeightedStarTests
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false


theorem w4_2208 : Holds (test 4) 2208 2220 := by
  rw [← WeightedStarBudget.Fast.quickAccept_eq]
  exact @tile WeightedStarBudget.Fast.quickAccept 2208 12 (by kernel_check_true)
theorem w4_2220 : Holds (test 4) 2220 2232 := by
  rw [← WeightedStarBudget.Fast.quickAccept_eq]
  exact @tile WeightedStarBudget.Fast.quickAccept 2220 12 (by kernel_check_true)
theorem w4_2232 : Holds (test 4) 2232 2244 := by
  rw [← WeightedStarBudget.Fast.quickAccept_eq]
  exact @tile WeightedStarBudget.Fast.quickAccept 2232 12 (by kernel_check_true)
theorem w4_2244 : Holds (test 4) 2244 2256 := by
  rw [← WeightedStarBudget.Fast.quickAccept_eq]
  exact @tile WeightedStarBudget.Fast.quickAccept 2244 12 (by kernel_check_true)

end Levine.WeightedStarTests
