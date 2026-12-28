import Levine.MiddleRankIndex
import Levine.ChartWalshData.SignedPivot5_2475
namespace Levine.Dec27VerifiedPendingRankFive2475
open SpaceCensus PhysicalChartRanks MiddleRankIndex
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 8192

def index : Verified 5 := Verified.single (@ChartWalshPrice.SignedPivot5_2475.checked)
theorem bits_eq : index.bits = (2 ^ 2475) := by decide +kernel
theorem checked (k : Fin (Archive.count 5)) (h : index.bits.testBit k.val = true) :
    Checked (Archive.basis 5 k.val) := by
  intro n
  exact @index.sound k h n
theorem count : ((List.range (Archive.count 5)).filter index.bits.testBit).length = 1 := by decide +kernel
end Levine.Dec27VerifiedPendingRankFive2475
