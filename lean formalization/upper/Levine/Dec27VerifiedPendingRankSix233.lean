import Levine.MiddleRankIndex
import Levine.ChartWalshData.SignedPivot6_233

namespace Levine.Dec27VerifiedPendingRankSix233
open SpaceCensus PhysicalChartRanks MiddleRankIndex

/-- This index supplies only the independently verified rank-six row 233.
It has no dependency on GraphBatch and does not claim public coverage. -/
def index : Verified 6 :=
  Verified.single (@ChartWalshPrice.SignedPivot6_233.checked)

theorem bits_eq : index.bits = 2 ^ 233 := rfl

theorem checked (k : Fin (Archive.count 6)) (h : index.bits.testBit k.val = true) :
    Checked (Archive.basis 6 k.val) := by
  intro n
  exact @index.sound k h n

theorem count : ((List.range (Archive.count 6)).filter index.bits.testBit).length = 1 := by
  decide +kernel

end Levine.Dec27VerifiedPendingRankSix233
