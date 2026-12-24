import Levine.WeightedStarQuick

namespace Levine.WeightedStarTests
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false


theorem w4_1824 : Holds (test 4) 1824 1836 := by
  rw [← WeightedStarBudget.Fast.quickAccept_eq]
  exact @tile WeightedStarBudget.Fast.quickAccept 1824 12 (by kernel_check_true)
theorem w4_1836 : Holds (test 4) 1836 1848 := by
  rw [← WeightedStarBudget.Fast.quickAccept_eq]
  exact @tile WeightedStarBudget.Fast.quickAccept 1836 12 (by kernel_check_true)
theorem w4_1848 : Holds (test 4) 1848 1860 := by
  rw [← WeightedStarBudget.Fast.quickAccept_eq]
  exact @tile WeightedStarBudget.Fast.quickAccept 1848 12 (by kernel_check_true)
theorem w4_1860 : Holds (test 4) 1860 1872 := by
  rw [← WeightedStarBudget.Fast.quickAccept_eq]
  exact @tile WeightedStarBudget.Fast.quickAccept 1860 12 (by kernel_check_true)

end Levine.WeightedStarTests
