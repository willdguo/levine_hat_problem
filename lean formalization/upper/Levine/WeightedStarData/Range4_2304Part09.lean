import Levine.WeightedStarQuick

namespace Levine.WeightedStarTests
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false


theorem w4_2736 : Holds (test 4) 2736 2748 := by
  rw [← WeightedStarBudget.Fast.quickAccept_eq]
  exact @tile WeightedStarBudget.Fast.quickAccept 2736 12 (by kernel_check_true)
theorem w4_2748 : Holds (test 4) 2748 2760 := by
  rw [← WeightedStarBudget.Fast.quickAccept_eq]
  exact @tile WeightedStarBudget.Fast.quickAccept 2748 12 (by kernel_check_true)
theorem w4_2760 : Holds (test 4) 2760 2772 := by
  rw [← WeightedStarBudget.Fast.quickAccept_eq]
  exact @tile WeightedStarBudget.Fast.quickAccept 2760 12 (by kernel_check_true)
theorem w4_2772 : Holds (test 4) 2772 2784 := by
  rw [← WeightedStarBudget.Fast.quickAccept_eq]
  exact @tile WeightedStarBudget.Fast.quickAccept 2772 12 (by kernel_check_true)

end Levine.WeightedStarTests
