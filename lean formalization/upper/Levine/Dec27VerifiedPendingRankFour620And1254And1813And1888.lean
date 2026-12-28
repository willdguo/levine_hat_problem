import Levine.MiddleRankIndex
import Levine.ChartWalshData.SignedPivot4_620
import Levine.ChartWalshData.SignedPivot4_1254
import Levine.ChartWalshData.SignedPivot4_1813
import Levine.ChartWalshData.SignedPivot4_1888
namespace Levine.Dec27VerifiedPendingRankFour620And1254And1813And1888
open SpaceCensus PhysicalChartRanks MiddleRankIndex
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 8192

def index : Verified 4 := Verified.ofList [
  Verified.single (@ChartWalshPrice.SignedPivot4_620.checked),
  Verified.single (@ChartWalshPrice.SignedPivot4_1254.checked),
  Verified.single (@ChartWalshPrice.SignedPivot4_1813.checked),
  Verified.single (@ChartWalshPrice.SignedPivot4_1888.checked)]
theorem bits_eq : index.bits = (2 ^ 620 ||| 2 ^ 1254 ||| 2 ^ 1813 ||| 2 ^ 1888) := by decide +kernel
theorem checked (k : Fin (Archive.count 4)) (h : index.bits.testBit k.val = true) :
    Checked (Archive.basis 4 k.val) := by
  intro n
  exact @index.sound k h n
theorem count : ((List.range (Archive.count 4)).filter index.bits.testBit).length = 4 := by decide +kernel
end Levine.Dec27VerifiedPendingRankFour620And1254And1813And1888
