import Levine.MiddleRankIndex
import Levine.ChartWalshData.LocalVerifiedRankFive
import Levine.ChartWalshData.Mixed5_2995
import Levine.ChartWalshData.Mixed5_3126

namespace Levine.ChartWalshData
open MiddleRankIndex (Verified)

def overnightRank5 : Verified 5 := Verified.ofList [
  localVerifiedRankFive,
  Verified.single ChartWalshPrice.Mixed5_2995.checked,
  Verified.single ChartWalshPrice.Mixed5_3126.checked]
def overnightRank5Ids : List ℕ := [463, 769, 1204, 1255, 2070, 2293, 2370, 2464, 2508, 2925, 2995, 3126]
theorem overnightRank5Accepted : overnightRank5Ids.all (fun k => overnightRank5.bits.testBit k) = true := by
  decide +kernel

end Levine.ChartWalshData
