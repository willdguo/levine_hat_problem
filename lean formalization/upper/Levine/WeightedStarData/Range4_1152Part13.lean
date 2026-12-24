import Levine.WeightedStarQuick

namespace Levine.WeightedStarTests
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false


theorem w4_1776 : Holds (test 4) 1776 1788 := by
  rw [← WeightedStarBudget.Fast.quickAccept_eq]
  exact @tile WeightedStarBudget.Fast.quickAccept 1776 12 (by kernel_check_true)
theorem w4_1788 : Holds (test 4) 1788 1800 := by
  rw [← WeightedStarBudget.Fast.quickAccept_eq]
  exact @tile WeightedStarBudget.Fast.quickAccept 1788 12 (by kernel_check_true)
theorem w4_1800 : Holds (test 4) 1800 1812 := by
  rw [← WeightedStarBudget.Fast.quickAccept_eq]
  exact @tile WeightedStarBudget.Fast.quickAccept 1800 12 (by kernel_check_true)
theorem w4_1812 : Holds (test 4) 1812 1824 := by
  rw [← WeightedStarBudget.Fast.quickAccept_eq]
  exact @tile WeightedStarBudget.Fast.quickAccept 1812 12 (by kernel_check_true)

end Levine.WeightedStarTests
