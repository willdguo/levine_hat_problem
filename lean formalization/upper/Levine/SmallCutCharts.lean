import Levine.SmallCutCriteria
import Levine.SmallCutTests

namespace Levine.SmallCutCharts
open SpaceCensus PhysicalChartRanks

theorem checked {r : ℕ} (hr : r=4 ∨ r=6) (k : Fin (Archive.count r))
    (selected : SmallCutTests.selected r k.val=true) : Checked (Archive.basis r k.val) := by
  apply checked_of_test hr k selected
  rcases hr with rfl | rfl
  · exact SmallCutTests.rows4 k.val (Nat.zero_le _) k.isLt
  · exact SmallCutTests.rows6 k.val (Nat.zero_le _) k.isLt

end Levine.SmallCutCharts
