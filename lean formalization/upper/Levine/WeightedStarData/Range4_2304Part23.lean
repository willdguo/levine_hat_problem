import Levine.WeightedStarQuick

namespace Levine.WeightedStarTests
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false


theorem w4_3408 : Holds (test 4) 3408 3420 := by
  rw [← WeightedStarBudget.Fast.quickAccept_eq]
  exact @tile WeightedStarBudget.Fast.quickAccept 3408 12 (by kernel_check_true)
theorem w4_3420 : Holds (test 4) 3420 3432 := by
  rw [← WeightedStarBudget.Fast.quickAccept_eq]
  exact @tile WeightedStarBudget.Fast.quickAccept 3420 12 (by kernel_check_true)
theorem w4_3432 : Holds (test 4) 3432 3444 := by
  rw [← WeightedStarBudget.Fast.quickAccept_eq]
  exact @tile WeightedStarBudget.Fast.quickAccept 3432 12 (by kernel_check_true)
theorem w4_3444 : Holds (test 4) 3444 3456 := by
  rw [← WeightedStarBudget.Fast.quickAccept_eq]
  exact @tile WeightedStarBudget.Fast.quickAccept 3444 12 (by kernel_check_true)

end Levine.WeightedStarTests
