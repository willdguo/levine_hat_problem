import Levine.MiddleRankIndex
import Levine.LocalDoubleData.R5Batch1
import Levine.LocalDoubleData.R6Batch1
import Levine.LocalDoubleData.R5Batch2
import Levine.LocalDoubleData.R5Batch3
import Levine.LocalDoubleData.R5Batch4
import Levine.LocalDoubleData.R5Batch5
import Levine.LocalDoubleData.R4Batch1
import Levine.LocalDoubleData.R4Batch2
import Levine.LocalDoubleData.R4Batch3
import Levine.LocalDoubleData.R4Batch4
import Levine.LocalDoubleData.R4Batch5
import Levine.LocalDoubleData.R4Batch6
import Levine.LocalDoubleData.R5Batch6
import Levine.LocalDoubleData.R4Batch7
import Levine.LocalDoubleData.R5Batch7
import Levine.LocalDoubleData.R4Batch8
import Levine.LocalDoubleData.R4K52
import Levine.LocalDoubleData.R4K1949
import Levine.LocalDoubleData.R5K17
import Levine.LocalDoubleData.R6K7
import Levine.LocalDoubleData.R6K12
import Levine.LocalDoubleData.R6K94
import Levine.LocalDoubleData.R6K103
import Levine.LocalDoubleData.R6K107
import Levine.LocalDoubleData.R6K125
import Levine.LocalDoubleData.R6K290
import Levine.LocalDoubleData.R6K297
import Levine.LocalDoubleData.R6K436
import Levine.LocalDoubleData.R6K474
import Levine.LocalDoubleData.R6K479

/-! Union of the verified singleton indices for each rank. Only the
corresponding proof can introduce a bit into this lookup table. -/
namespace Levine.LocalDoubleCut

open MiddleRankIndex PhysicalChartRanks SpaceCensus

private def group4_0 : Verified 4 := Verified.ofList [
    Verified.single R4K52.result,
    Verified.single R4K88.result,
    Verified.single R4K154.result,
    Verified.single R4K188.result,
    Verified.single R4K239.result,
    Verified.single R4K248.result,
    Verified.single R4K377.result,
    Verified.single R4K471.result,
    Verified.single R4K499.result,
    Verified.single R4K501.result,
    Verified.single R4K529.result,
    Verified.single R4K621.result,
    Verified.single R4K671.result,
    Verified.single R4K682.result,
    Verified.single R4K775.result,
    Verified.single R4K778.result,
    Verified.single R4K794.result,
    Verified.single R4K900.result,
    Verified.single R4K901.result,
    Verified.single R4K904.result,
    Verified.single R4K937.result,
    Verified.single R4K967.result,
    Verified.single R4K1040.result,
    Verified.single R4K1057.result,
    Verified.single R4K1133.result,
    Verified.single R4K1134.result,
    Verified.single R4K1147.result,
    Verified.single R4K1159.result,
    Verified.single R4K1170.result,
    Verified.single R4K1179.result,
    Verified.single R4K1192.result,
    Verified.single R4K1231.result,
    Verified.single R4K1255.result,
    Verified.single R4K1277.result,
    Verified.single R4K1294.result,
    Verified.single R4K1338.result,
    Verified.single R4K1394.result,
    Verified.single R4K1479.result,
    Verified.single R4K1544.result,
    Verified.single R4K1631.result,
    Verified.single R4K1687.result,
    Verified.single R4K1694.result,
    Verified.single R4K1696.result,
    Verified.single R4K1714.result,
    Verified.single R4K1724.result,
    Verified.single R4K1854.result,
    Verified.single R4K1905.result,
    Verified.single R4K1931.result,
    Verified.single R4K1949.result,
    Verified.single R4K1985.result,
    Verified.single R4K2000.result,
    Verified.single R4K2066.result,
    Verified.single R4K2130.result,
    Verified.single R4K2343.result,
    Verified.single R4K2404.result,
    Verified.single R4K2470.result,
    Verified.single R4K2474.result,
    Verified.single R4K2553.result,
    Verified.single R4K2625.result,
    Verified.single R4K2633.result,
    Verified.single R4K2636.result,
    Verified.single R4K2663.result,
    Verified.single R4K2716.result,
    Verified.single R4K2721.result]

private def group4_64 : Verified 4 := Verified.ofList [
    Verified.single R4K2746.result,
    Verified.single R4K2778.result,
    Verified.single R4K2801.result,
    Verified.single R4K2820.result,
    Verified.single R4K2832.result,
    Verified.single R4K2833.result,
    Verified.single R4K2842.result,
    Verified.single R4K2854.result,
    Verified.single R4K2863.result,
    Verified.single R4K2885.result,
    Verified.single R4K2891.result,
    Verified.single R4K2893.result,
    Verified.single R4K2896.result,
    Verified.single R4K2979.result,
    Verified.single R4K3069.result,
    Verified.single R4K3274.result,
    Verified.single R4K3400.result,
    Verified.single R4K3462.result,
    Verified.single R4K3481.result,
    Verified.single R4K3487.result,
    Verified.single R4K3502.result,
    Verified.single R4K3512.result,
    Verified.single R4K3517.result,
    Verified.single R4K3546.result,
    Verified.single R4K3597.result,
    Verified.single R4K3746.result,
    Verified.single R4K4031.result,
    Verified.single R4K4092.result,
    Verified.single R4K4112.result,
    Verified.single R4K4115.result,
    Verified.single R4K4124.result,
    Verified.single R4K4127.result,
    Verified.single R4K4137.result,
    Verified.single R4K4215.result,
    Verified.single R4K4286.result,
    Verified.single R4K4332.result,
    Verified.single R4K4563.result,
    Verified.single R4K4583.result,
    Verified.single R4K4707.result,
    Verified.single R4K5014.result,
    Verified.single R4K5101.result,
    Verified.single R4K5135.result,
    Verified.single R4K5441.result,
    Verified.single R4K5571.result,
    Verified.single R4K5582.result,
    Verified.single R4K5594.result,
    Verified.single R4K5704.result,
    Verified.single R4K5790.result,
    Verified.single R4K5856.result,
    Verified.single R4K5927.result]

private def index : (r : ℕ) → Verified r
  | 4 => Verified.ofList [
      group4_0,
      group4_64]
  | 5 => Verified.ofList [
      Verified.single R5K17.result,
      Verified.single R5K77.result,
      Verified.single R5K86.result,
      Verified.single R5K91.result,
      Verified.single R5K151.result,
      Verified.single R5K220.result,
      Verified.single R5K262.result,
      Verified.single R5K354.result,
      Verified.single R5K372.result,
      Verified.single R5K487.result,
      Verified.single R5K517.result,
      Verified.single R5K568.result,
      Verified.single R5K576.result,
      Verified.single R5K702.result,
      Verified.single R5K756.result,
      Verified.single R5K820.result,
      Verified.single R5K1082.result,
      Verified.single R5K1087.result,
      Verified.single R5K1126.result,
      Verified.single R5K1148.result,
      Verified.single R5K1178.result,
      Verified.single R5K1180.result,
      Verified.single R5K1185.result,
      Verified.single R5K1327.result,
      Verified.single R5K1468.result,
      Verified.single R5K1597.result,
      Verified.single R5K1741.result,
      Verified.single R5K1797.result,
      Verified.single R5K1829.result,
      Verified.single R5K2171.result,
      Verified.single R5K2222.result,
      Verified.single R5K2466.result,
      Verified.single R5K2473.result,
      Verified.single R5K2548.result,
      Verified.single R5K2552.result,
      Verified.single R5K2553.result,
      Verified.single R5K2638.result,
      Verified.single R5K2653.result,
      Verified.single R5K2710.result,
      Verified.single R5K2822.result,
      Verified.single R5K2896.result,
      Verified.single R5K2920.result,
      Verified.single R5K3046.result,
      Verified.single R5K3226.result,
      Verified.single R5K3244.result,
      Verified.single R5K3379.result,
      Verified.single R5K3423.result,
      Verified.single R5K3455.result,
      Verified.single R5K3507.result,
      Verified.single R5K3624.result,
      Verified.single R5K3662.result,
      Verified.single R5K3734.result,
      Verified.single R5K3893.result,
      Verified.single R5K3903.result,
      Verified.single R5K3926.result,
      Verified.single R5K3946.result,
      Verified.single R5K4108.result,
      Verified.single R5K4171.result]
  | 6 => Verified.ofList [
      Verified.single R6K7.result,
      Verified.single R6K12.result,
      Verified.single R6K50.result,
      Verified.single R6K94.result,
      Verified.single R6K103.result,
      Verified.single R6K107.result,
      Verified.single R6K125.result,
      Verified.single R6K146.result,
      Verified.single R6K290.result,
      Verified.single R6K297.result,
      Verified.single R6K390.result,
      Verified.single R6K436.result,
      Verified.single R6K474.result,
      Verified.single R6K479.result,
      Verified.single R6K521.result,
      Verified.single R6K641.result]
  | r => Verified.empty r

def selected (r k : ℕ) : Bool := (index r).bits.testBit k

theorem checked_of_selected {r : ℕ} (k : Fin (Archive.count r)) (h : selected r k.val = true) :
    Checked (Archive.basis r k.val) :=
  (index r).sound k h

end Levine.LocalDoubleCut
