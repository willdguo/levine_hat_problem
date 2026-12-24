import Levine.WeightedStarQuick

namespace Levine.WeightedStarTests
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false


theorem w4_2976 : Holds (test 4) 2976 2988 := by
  rw [← WeightedStarBudget.Fast.quickAccept_eq]
  exact @tile WeightedStarBudget.Fast.quickAccept 2976 12 (by kernel_check_true)
theorem w4_2988 : Holds (test 4) 2988 3000 := by
  rw [← WeightedStarBudget.Fast.quickAccept_eq]
  exact @tile WeightedStarBudget.Fast.quickAccept 2988 12 (by kernel_check_true)
theorem w4_3000 : Holds (test 4) 3000 3012 := by
  rw [← WeightedStarBudget.Fast.quickAccept_eq]
  exact @tile WeightedStarBudget.Fast.quickAccept 3000 12 (by kernel_check_true)
theorem w4_3012 : Holds (test 4) 3012 3024 := by
  rw [← WeightedStarBudget.Fast.quickAccept_eq]
  exact @tile WeightedStarBudget.Fast.quickAccept 3012 12 (by kernel_check_true)

end Levine.WeightedStarTests
