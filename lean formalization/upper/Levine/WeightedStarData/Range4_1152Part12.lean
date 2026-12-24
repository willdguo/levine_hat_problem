import Levine.WeightedStarQuick

namespace Levine.WeightedStarTests
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false


theorem w4_1728 : Holds (test 4) 1728 1740 := by
  rw [← WeightedStarBudget.Fast.quickAccept_eq]
  exact @tile WeightedStarBudget.Fast.quickAccept 1728 12 (by kernel_check_true)
theorem w4_1740 : Holds (test 4) 1740 1752 := by
  rw [← WeightedStarBudget.Fast.quickAccept_eq]
  exact @tile WeightedStarBudget.Fast.quickAccept 1740 12 (by kernel_check_true)
theorem w4_1752 : Holds (test 4) 1752 1764 := by
  rw [← WeightedStarBudget.Fast.quickAccept_eq]
  exact @tile WeightedStarBudget.Fast.quickAccept 1752 12 (by kernel_check_true)
theorem w4_1764 : Holds (test 4) 1764 1776 := by
  rw [← WeightedStarBudget.Fast.quickAccept_eq]
  exact @tile WeightedStarBudget.Fast.quickAccept 1764 12 (by kernel_check_true)

end Levine.WeightedStarTests
