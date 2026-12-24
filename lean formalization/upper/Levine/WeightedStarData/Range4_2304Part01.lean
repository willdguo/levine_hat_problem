import Levine.WeightedStarQuick

namespace Levine.WeightedStarTests
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false


theorem w4_2352 : Holds (test 4) 2352 2364 := by
  rw [← WeightedStarBudget.Fast.quickAccept_eq]
  exact @tile WeightedStarBudget.Fast.quickAccept 2352 12 (by kernel_check_true)
theorem w4_2364 : Holds (test 4) 2364 2376 := by
  rw [← WeightedStarBudget.Fast.quickAccept_eq]
  exact @tile WeightedStarBudget.Fast.quickAccept 2364 12 (by kernel_check_true)
theorem w4_2376 : Holds (test 4) 2376 2388 := by
  rw [← WeightedStarBudget.Fast.quickAccept_eq]
  exact @tile WeightedStarBudget.Fast.quickAccept 2376 12 (by kernel_check_true)
theorem w4_2388 : Holds (test 4) 2388 2400 := by
  rw [← WeightedStarBudget.Fast.quickAccept_eq]
  exact @tile WeightedStarBudget.Fast.quickAccept 2388 12 (by kernel_check_true)

end Levine.WeightedStarTests
