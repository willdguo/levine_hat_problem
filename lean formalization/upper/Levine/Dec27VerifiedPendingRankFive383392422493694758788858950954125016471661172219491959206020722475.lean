import Levine.MiddleRankIndex
import Levine.ChartWalshData.SignedPivot5_383
import Levine.ChartWalshData.SignedPivot5_392
import Levine.ChartWalshData.SignedPivot5_422
import Levine.ChartWalshData.SignedPivot5_493
import Levine.ChartWalshData.SignedPivot5_694
import Levine.ChartWalshData.SignedPivot5_758
import Levine.ChartWalshData.SignedPivot5_788
import Levine.ChartWalshData.SignedPivot5_858
import Levine.ChartWalshData.SignedPivot5_950
import Levine.ChartWalshData.SignedPivot5_954
import Levine.ChartWalshData.SignedPivot5_1250
import Levine.ChartWalshData.SignedPivot5_1647
import Levine.ChartWalshData.SignedPivot5_1661
import Levine.ChartWalshData.SignedPivot5_1722
import Levine.ChartWalshData.SignedPivot5_1949
import Levine.ChartWalshData.SignedPivot5_1959
import Levine.ChartWalshData.SignedPivot5_2060
import Levine.ChartWalshData.SignedPivot5_2072
import Levine.ChartWalshData.SignedPivot5_2475
namespace Levine.Dec27VerifiedPendingRankFive383392422493694758788858950954125016471661172219491959206020722475
open SpaceCensus PhysicalChartRanks MiddleRankIndex
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 8192

def index : Verified 5 := Verified.ofList [
  Verified.single (@ChartWalshPrice.SignedPivot5_383.checked),
  Verified.single (@ChartWalshPrice.SignedPivot5_392.checked),
  Verified.single (@ChartWalshPrice.SignedPivot5_422.checked),
  Verified.single (@ChartWalshPrice.SignedPivot5_493.checked),
  Verified.single (@ChartWalshPrice.SignedPivot5_694.checked),
  Verified.single (@ChartWalshPrice.SignedPivot5_758.checked),
  Verified.single (@ChartWalshPrice.SignedPivot5_788.checked),
  Verified.single (@ChartWalshPrice.SignedPivot5_858.checked),
  Verified.single (@ChartWalshPrice.SignedPivot5_950.checked),
  Verified.single (@ChartWalshPrice.SignedPivot5_954.checked),
  Verified.single (@ChartWalshPrice.SignedPivot5_1250.checked),
  Verified.single (@ChartWalshPrice.SignedPivot5_1647.checked),
  Verified.single (@ChartWalshPrice.SignedPivot5_1661.checked),
  Verified.single (@ChartWalshPrice.SignedPivot5_1722.checked),
  Verified.single (@ChartWalshPrice.SignedPivot5_1949.checked),
  Verified.single (@ChartWalshPrice.SignedPivot5_1959.checked),
  Verified.single (@ChartWalshPrice.SignedPivot5_2060.checked),
  Verified.single (@ChartWalshPrice.SignedPivot5_2072.checked),
  Verified.single (@ChartWalshPrice.SignedPivot5_2475.checked)]
theorem bits_eq : index.bits = (2 ^ 383 ||| 2 ^ 392 ||| 2 ^ 422 ||| 2 ^ 493 ||| 2 ^ 694 ||| 2 ^ 758 ||| 2 ^ 788 ||| 2 ^ 858 ||| 2 ^ 950 ||| 2 ^ 954 ||| 2 ^ 1250 ||| 2 ^ 1647 ||| 2 ^ 1661 ||| 2 ^ 1722 ||| 2 ^ 1949 ||| 2 ^ 1959 ||| 2 ^ 2060 ||| 2 ^ 2072 ||| 2 ^ 2475) := by decide +kernel
theorem checked (k : Fin (Archive.count 5)) (h : index.bits.testBit k.val = true) :
    Checked (Archive.basis 5 k.val) := by
  intro n
  exact @index.sound k h n
theorem count : ((List.range (Archive.count 5)).filter index.bits.testBit).length = 19 := by decide +kernel
end Levine.Dec27VerifiedPendingRankFive383392422493694758788858950954125016471661172219491959206020722475
