import Levine.WeightedStarQuick

namespace Levine.WeightedStarTests
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false


theorem w4_2880 : Holds (test 4) 2880 2892 := by
  rw [← WeightedStarBudget.Fast.quickAccept_eq]
  exact @tile WeightedStarBudget.Fast.quickAccept 2880 12 (by kernel_check_true)
theorem w4_2892 : Holds (test 4) 2892 2904 := by
  rw [← WeightedStarBudget.Fast.quickAccept_eq]
  exact @tile WeightedStarBudget.Fast.quickAccept 2892 12 (by kernel_check_true)
theorem w4_2904 : Holds (test 4) 2904 2916 := by
  rw [← WeightedStarBudget.Fast.quickAccept_eq]
  exact @tile WeightedStarBudget.Fast.quickAccept 2904 12 (by kernel_check_true)
theorem w4_2916 : Holds (test 4) 2916 2928 := by
  rw [← WeightedStarBudget.Fast.quickAccept_eq]
  exact @tile WeightedStarBudget.Fast.quickAccept 2916 12 (by kernel_check_true)

end Levine.WeightedStarTests
