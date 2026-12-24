import Levine.WeightedStarQuick

namespace Levine.WeightedStarTests
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false


theorem w4_2928 : Holds (test 4) 2928 2940 := by
  rw [← WeightedStarBudget.Fast.quickAccept_eq]
  exact @tile WeightedStarBudget.Fast.quickAccept 2928 12 (by kernel_check_true)
theorem w4_2940 : Holds (test 4) 2940 2952 := by
  rw [← WeightedStarBudget.Fast.quickAccept_eq]
  exact @tile WeightedStarBudget.Fast.quickAccept 2940 12 (by kernel_check_true)
theorem w4_2952 : Holds (test 4) 2952 2964 := by
  rw [← WeightedStarBudget.Fast.quickAccept_eq]
  exact @tile WeightedStarBudget.Fast.quickAccept 2952 12 (by kernel_check_true)
theorem w4_2964 : Holds (test 4) 2964 2976 := by
  rw [← WeightedStarBudget.Fast.quickAccept_eq]
  exact @tile WeightedStarBudget.Fast.quickAccept 2964 12 (by kernel_check_true)

end Levine.WeightedStarTests
