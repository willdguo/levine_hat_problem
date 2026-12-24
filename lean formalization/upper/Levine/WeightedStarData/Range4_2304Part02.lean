import Levine.WeightedStarQuick

namespace Levine.WeightedStarTests
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false


theorem w4_2400 : Holds (test 4) 2400 2412 := by
  rw [← WeightedStarBudget.Fast.quickAccept_eq]
  exact @tile WeightedStarBudget.Fast.quickAccept 2400 12 (by kernel_check_true)
theorem w4_2412 : Holds (test 4) 2412 2424 := by
  rw [← WeightedStarBudget.Fast.quickAccept_eq]
  exact @tile WeightedStarBudget.Fast.quickAccept 2412 12 (by kernel_check_true)
theorem w4_2424 : Holds (test 4) 2424 2436 := by
  rw [← WeightedStarBudget.Fast.quickAccept_eq]
  exact @tile WeightedStarBudget.Fast.quickAccept 2424 12 (by kernel_check_true)
theorem w4_2436 : Holds (test 4) 2436 2448 := by
  rw [← WeightedStarBudget.Fast.quickAccept_eq]
  exact @tile WeightedStarBudget.Fast.quickAccept 2436 12 (by kernel_check_true)

end Levine.WeightedStarTests
