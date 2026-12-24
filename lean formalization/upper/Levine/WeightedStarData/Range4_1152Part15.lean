import Levine.WeightedStarQuick

namespace Levine.WeightedStarTests
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false


theorem w4_1872 : Holds (test 4) 1872 1884 := by
  rw [← WeightedStarBudget.Fast.quickAccept_eq]
  exact @tile WeightedStarBudget.Fast.quickAccept 1872 12 (by kernel_check_true)
theorem w4_1884 : Holds (test 4) 1884 1896 := by
  rw [← WeightedStarBudget.Fast.quickAccept_eq]
  exact @tile WeightedStarBudget.Fast.quickAccept 1884 12 (by kernel_check_true)
theorem w4_1896 : Holds (test 4) 1896 1908 := by
  rw [← WeightedStarBudget.Fast.quickAccept_eq]
  exact @tile WeightedStarBudget.Fast.quickAccept 1896 12 (by kernel_check_true)
theorem w4_1908 : Holds (test 4) 1908 1920 := by
  rw [← WeightedStarBudget.Fast.quickAccept_eq]
  exact @tile WeightedStarBudget.Fast.quickAccept 1908 12 (by kernel_check_true)

end Levine.WeightedStarTests
