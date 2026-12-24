import Levine.WeightedStarQuick

namespace Levine.WeightedStarTests
open SpaceCensus.CensusTable
open WeightedStarBudget.Fast (quickAccept quickAccept_eq)
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem quick_1584 : Holds (test 4) 1584 1596 := by
  rw [← quickAccept_eq]
  exact @tile quickAccept 1584 12 (by kernel_check_true)
end Levine.WeightedStarTests
