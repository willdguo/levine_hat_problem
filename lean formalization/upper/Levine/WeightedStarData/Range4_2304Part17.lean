import Levine.WeightedStarQuick

namespace Levine.WeightedStarTests
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false


theorem w4_3120 : Holds (test 4) 3120 3132 := by
  rw [← WeightedStarBudget.Fast.quickAccept_eq]
  exact @tile WeightedStarBudget.Fast.quickAccept 3120 12 (by kernel_check_true)
theorem w4_3132 : Holds (test 4) 3132 3144 := by
  rw [← WeightedStarBudget.Fast.quickAccept_eq]
  exact @tile WeightedStarBudget.Fast.quickAccept 3132 12 (by kernel_check_true)
theorem w4_3144 : Holds (test 4) 3144 3156 := by
  rw [← WeightedStarBudget.Fast.quickAccept_eq]
  exact @tile WeightedStarBudget.Fast.quickAccept 3144 12 (by kernel_check_true)
theorem w4_3156 : Holds (test 4) 3156 3168 := by
  rw [← WeightedStarBudget.Fast.quickAccept_eq]
  exact @tile WeightedStarBudget.Fast.quickAccept 3156 12 (by kernel_check_true)

end Levine.WeightedStarTests
