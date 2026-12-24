import Levine.WeightedStarQuick

namespace Levine.WeightedStarTests
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false


theorem w4_2160 : Holds (test 4) 2160 2172 := by
  rw [← WeightedStarBudget.Fast.quickAccept_eq]
  exact @tile WeightedStarBudget.Fast.quickAccept 2160 12 (by kernel_check_true)
theorem w4_2172 : Holds (test 4) 2172 2184 := by
  rw [← WeightedStarBudget.Fast.quickAccept_eq]
  exact @tile WeightedStarBudget.Fast.quickAccept 2172 12 (by kernel_check_true)
theorem w4_2184 : Holds (test 4) 2184 2196 := by
  rw [← WeightedStarBudget.Fast.quickAccept_eq]
  exact @tile WeightedStarBudget.Fast.quickAccept 2184 12 (by kernel_check_true)
theorem w4_2196 : Holds (test 4) 2196 2208 := by
  rw [← WeightedStarBudget.Fast.quickAccept_eq]
  exact @tile WeightedStarBudget.Fast.quickAccept 2196 12 (by kernel_check_true)

end Levine.WeightedStarTests
