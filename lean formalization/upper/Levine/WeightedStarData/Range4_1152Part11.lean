import Levine.WeightedStarQuick

namespace Levine.WeightedStarTests
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false


theorem w4_1680 : Holds (test 4) 1680 1692 := by
  rw [← WeightedStarBudget.Fast.quickAccept_eq]
  exact @tile WeightedStarBudget.Fast.quickAccept 1680 12 (by kernel_check_true)
theorem w4_1692 : Holds (test 4) 1692 1704 := by
  rw [← WeightedStarBudget.Fast.quickAccept_eq]
  exact @tile WeightedStarBudget.Fast.quickAccept 1692 12 (by kernel_check_true)
theorem w4_1704 : Holds (test 4) 1704 1716 := by
  rw [← WeightedStarBudget.Fast.quickAccept_eq]
  exact @tile WeightedStarBudget.Fast.quickAccept 1704 12 (by kernel_check_true)
theorem w4_1716 : Holds (test 4) 1716 1728 := by
  rw [← WeightedStarBudget.Fast.quickAccept_eq]
  exact @tile WeightedStarBudget.Fast.quickAccept 1716 12 (by kernel_check_true)

end Levine.WeightedStarTests
