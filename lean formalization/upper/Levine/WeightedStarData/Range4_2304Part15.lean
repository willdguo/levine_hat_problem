import Levine.WeightedStarQuick

namespace Levine.WeightedStarTests
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false


theorem w4_3024 : Holds (test 4) 3024 3036 := by
  rw [← WeightedStarBudget.Fast.quickAccept_eq]
  exact @tile WeightedStarBudget.Fast.quickAccept 3024 12 (by kernel_check_true)
theorem w4_3036 : Holds (test 4) 3036 3048 := by
  rw [← WeightedStarBudget.Fast.quickAccept_eq]
  exact @tile WeightedStarBudget.Fast.quickAccept 3036 12 (by kernel_check_true)
theorem w4_3048 : Holds (test 4) 3048 3060 := by
  rw [← WeightedStarBudget.Fast.quickAccept_eq]
  exact @tile WeightedStarBudget.Fast.quickAccept 3048 12 (by kernel_check_true)
theorem w4_3060 : Holds (test 4) 3060 3072 := by
  rw [← WeightedStarBudget.Fast.quickAccept_eq]
  exact @tile WeightedStarBudget.Fast.quickAccept 3060 12 (by kernel_check_true)

end Levine.WeightedStarTests
