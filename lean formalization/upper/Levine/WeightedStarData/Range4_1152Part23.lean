import Levine.WeightedStarQuick

namespace Levine.WeightedStarTests
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false


theorem w4_2256 : Holds (test 4) 2256 2268 := by
  rw [← WeightedStarBudget.Fast.quickAccept_eq]
  exact @tile WeightedStarBudget.Fast.quickAccept 2256 12 (by kernel_check_true)
theorem w4_2268 : Holds (test 4) 2268 2280 := by
  rw [← WeightedStarBudget.Fast.quickAccept_eq]
  exact @tile WeightedStarBudget.Fast.quickAccept 2268 12 (by kernel_check_true)
theorem w4_2280 : Holds (test 4) 2280 2292 := by
  rw [← WeightedStarBudget.Fast.quickAccept_eq]
  exact @tile WeightedStarBudget.Fast.quickAccept 2280 12 (by kernel_check_true)
theorem w4_2292 : Holds (test 4) 2292 2304 := by
  rw [← WeightedStarBudget.Fast.quickAccept_eq]
  exact @tile WeightedStarBudget.Fast.quickAccept 2292 12 (by kernel_check_true)

end Levine.WeightedStarTests
