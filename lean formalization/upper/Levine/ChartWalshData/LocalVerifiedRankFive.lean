import Levine.MiddleRankIndex
import Levine.ChartWalshData.Mixed5_463
import Levine.ChartWalshData.Mixed5_769
import Levine.ChartWalshData.Mixed5_1204
import Levine.ChartWalshData.Mixed5_1255
import Levine.ChartWalshData.Mixed5_2293
import Levine.ChartWalshData.Mixed5_2464
import Levine.ChartWalshData.Mixed5_2925
import Levine.ChartWalshData.Mixed5_2370
import Levine.ChartWalshData.Mixed5_2508
import Levine.ChartWalshData.Mixed5_2070

namespace Levine.ChartWalshData
open MiddleRankIndex (Verified)

def localVerifiedRankFive : Verified 5 := Verified.ofList [
  Verified.single ChartWalshPrice.Mixed5_463.checked,
  Verified.single ChartWalshPrice.Mixed5_769.checked,
  Verified.single ChartWalshPrice.Mixed5_1204.checked,
  Verified.single ChartWalshPrice.Mixed5_1255.checked,
  Verified.single ChartWalshPrice.Mixed5_2293.checked,
  Verified.single ChartWalshPrice.Mixed5_2464.checked,
  Verified.single ChartWalshPrice.Mixed5_2925.checked,
  Verified.single ChartWalshPrice.Mixed5_2370.checked,
  Verified.single ChartWalshPrice.Mixed5_2508.checked,
  Verified.single ChartWalshPrice.Mixed5_2070.checked]
def localVerifiedRankFiveIds : List ℕ := [463, 769, 1204, 1255, 2070, 2293, 2370, 2464, 2508, 2925]
theorem localVerifiedRankFiveAccepted : localVerifiedRankFiveIds.all (fun k => localVerifiedRankFive.bits.testBit k) = true := by
  decide +kernel

end Levine.ChartWalshData
