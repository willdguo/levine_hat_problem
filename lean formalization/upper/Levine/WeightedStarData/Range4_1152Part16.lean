import Levine.WeightedStarQuick

namespace Levine.WeightedStarTests
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false


theorem w4_1920 : Holds (test 4) 1920 1932 := by
  rw [← WeightedStarBudget.Fast.quickAccept_eq]
  exact @tile WeightedStarBudget.Fast.quickAccept 1920 12 (by kernel_check_true)
theorem w4_1932 : Holds (test 4) 1932 1944 := by
  rw [← WeightedStarBudget.Fast.quickAccept_eq]
  exact @tile WeightedStarBudget.Fast.quickAccept 1932 12 (by kernel_check_true)
theorem w4_1944 : Holds (test 4) 1944 1956 := by
  rw [← WeightedStarBudget.Fast.quickAccept_eq]
  exact @tile WeightedStarBudget.Fast.quickAccept 1944 12 (by kernel_check_true)
theorem w4_1956 : Holds (test 4) 1956 1968 := by
  rw [← WeightedStarBudget.Fast.quickAccept_eq]
  exact @tile WeightedStarBudget.Fast.quickAccept 1956 12 (by kernel_check_true)

end Levine.WeightedStarTests
