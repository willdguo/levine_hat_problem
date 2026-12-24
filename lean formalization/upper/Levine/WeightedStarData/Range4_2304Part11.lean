import Levine.WeightedStarQuick

namespace Levine.WeightedStarTests
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false


theorem w4_2832 : Holds (test 4) 2832 2844 := by
  rw [← WeightedStarBudget.Fast.quickAccept_eq]
  exact @tile WeightedStarBudget.Fast.quickAccept 2832 12 (by kernel_check_true)
theorem w4_2844 : Holds (test 4) 2844 2856 := by
  rw [← WeightedStarBudget.Fast.quickAccept_eq]
  exact @tile WeightedStarBudget.Fast.quickAccept 2844 12 (by kernel_check_true)
theorem w4_2856 : Holds (test 4) 2856 2868 := by
  rw [← WeightedStarBudget.Fast.quickAccept_eq]
  exact @tile WeightedStarBudget.Fast.quickAccept 2856 12 (by kernel_check_true)
theorem w4_2868 : Holds (test 4) 2868 2880 := by
  rw [← WeightedStarBudget.Fast.quickAccept_eq]
  exact @tile WeightedStarBudget.Fast.quickAccept 2868 12 (by kernel_check_true)

end Levine.WeightedStarTests
