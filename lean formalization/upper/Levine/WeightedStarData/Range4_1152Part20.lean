import Levine.WeightedStarQuick

namespace Levine.WeightedStarTests
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false


theorem w4_2112 : Holds (test 4) 2112 2124 := by
  rw [← WeightedStarBudget.Fast.quickAccept_eq]
  exact @tile WeightedStarBudget.Fast.quickAccept 2112 12 (by kernel_check_true)
theorem w4_2124 : Holds (test 4) 2124 2136 := by
  rw [← WeightedStarBudget.Fast.quickAccept_eq]
  exact @tile WeightedStarBudget.Fast.quickAccept 2124 12 (by kernel_check_true)
theorem w4_2136 : Holds (test 4) 2136 2148 := by
  rw [← WeightedStarBudget.Fast.quickAccept_eq]
  exact @tile WeightedStarBudget.Fast.quickAccept 2136 12 (by kernel_check_true)
theorem w4_2148 : Holds (test 4) 2148 2160 := by
  rw [← WeightedStarBudget.Fast.quickAccept_eq]
  exact @tile WeightedStarBudget.Fast.quickAccept 2148 12 (by kernel_check_true)

end Levine.WeightedStarTests
