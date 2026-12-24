import Levine.WeightedStarQuick

namespace Levine.WeightedStarTests
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false


theorem w4_3072 : Holds (test 4) 3072 3084 := by
  rw [← WeightedStarBudget.Fast.quickAccept_eq]
  exact @tile WeightedStarBudget.Fast.quickAccept 3072 12 (by kernel_check_true)
theorem w4_3084 : Holds (test 4) 3084 3096 := by
  rw [← WeightedStarBudget.Fast.quickAccept_eq]
  exact @tile WeightedStarBudget.Fast.quickAccept 3084 12 (by kernel_check_true)
theorem w4_3096 : Holds (test 4) 3096 3108 := by
  rw [← WeightedStarBudget.Fast.quickAccept_eq]
  exact @tile WeightedStarBudget.Fast.quickAccept 3096 12 (by kernel_check_true)
theorem w4_3108 : Holds (test 4) 3108 3120 := by
  rw [← WeightedStarBudget.Fast.quickAccept_eq]
  exact @tile WeightedStarBudget.Fast.quickAccept 3108 12 (by kernel_check_true)

end Levine.WeightedStarTests
