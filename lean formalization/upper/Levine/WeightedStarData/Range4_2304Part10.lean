import Levine.WeightedStarQuick

namespace Levine.WeightedStarTests
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false


theorem w4_2784 : Holds (test 4) 2784 2796 := by
  rw [← WeightedStarBudget.Fast.quickAccept_eq]
  exact @tile WeightedStarBudget.Fast.quickAccept 2784 12 (by kernel_check_true)
theorem w4_2796 : Holds (test 4) 2796 2808 := by
  rw [← WeightedStarBudget.Fast.quickAccept_eq]
  exact @tile WeightedStarBudget.Fast.quickAccept 2796 12 (by kernel_check_true)
theorem w4_2808 : Holds (test 4) 2808 2820 := by
  rw [← WeightedStarBudget.Fast.quickAccept_eq]
  exact @tile WeightedStarBudget.Fast.quickAccept 2808 12 (by kernel_check_true)
theorem w4_2820 : Holds (test 4) 2820 2832 := by
  rw [← WeightedStarBudget.Fast.quickAccept_eq]
  exact @tile WeightedStarBudget.Fast.quickAccept 2820 12 (by kernel_check_true)

end Levine.WeightedStarTests
