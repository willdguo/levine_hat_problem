import Levine.WeightedStarQuick

namespace Levine.WeightedStarTests
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false


theorem w4_1584 : Holds (test 4) 1584 1596 := by
  rw [← WeightedStarBudget.Fast.quickAccept_eq]
  exact @tile WeightedStarBudget.Fast.quickAccept 1584 12 (by kernel_check_true)
theorem w4_1596 : Holds (test 4) 1596 1608 := by
  rw [← WeightedStarBudget.Fast.quickAccept_eq]
  exact @tile WeightedStarBudget.Fast.quickAccept 1596 12 (by kernel_check_true)
theorem w4_1608 : Holds (test 4) 1608 1620 := by
  rw [← WeightedStarBudget.Fast.quickAccept_eq]
  exact @tile WeightedStarBudget.Fast.quickAccept 1608 12 (by kernel_check_true)
theorem w4_1620 : Holds (test 4) 1620 1632 := by
  rw [← WeightedStarBudget.Fast.quickAccept_eq]
  exact @tile WeightedStarBudget.Fast.quickAccept 1620 12 (by kernel_check_true)

end Levine.WeightedStarTests
