import Levine.WeightedStarCriteria
import Levine.WeightedStarTests

namespace Levine.WeightedStarCharts
open SpaceCensus PhysicalChartRanks

theorem checked {r : ℕ} (hr : r=3 ∨ r=4) (k : Fin (Archive.count r))
    (selected : WeightedStarData.selected r k.val=true) : Checked (Archive.basis r k.val) := by
  apply checked_of_test hr k selected
  rcases hr with rfl | rfl
  · exact WeightedStarTests.rows3 k.val (Nat.zero_le _) k.isLt
  · exact WeightedStarTests.rows4 k.val (Nat.zero_le _) k.isLt

end Levine.WeightedStarCharts
