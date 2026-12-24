import Levine.WeightedStarQuick

namespace Levine.WeightedStarTests
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false


theorem w4_1968 : Holds (test 4) 1968 1980 := by
  rw [← WeightedStarBudget.Fast.quickAccept_eq]
  exact @tile WeightedStarBudget.Fast.quickAccept 1968 12 (by kernel_check_true)
theorem w4_1980 : Holds (test 4) 1980 1992 := by
  rw [← WeightedStarBudget.Fast.quickAccept_eq]
  exact @tile WeightedStarBudget.Fast.quickAccept 1980 12 (by kernel_check_true)
theorem w4_1992 : Holds (test 4) 1992 2004 := by
  rw [← WeightedStarBudget.Fast.quickAccept_eq]
  exact @tile WeightedStarBudget.Fast.quickAccept 1992 12 (by kernel_check_true)
theorem w4_2004 : Holds (test 4) 2004 2016 := by
  rw [← WeightedStarBudget.Fast.quickAccept_eq]
  exact @tile WeightedStarBudget.Fast.quickAccept 2004 12 (by kernel_check_true)

end Levine.WeightedStarTests
