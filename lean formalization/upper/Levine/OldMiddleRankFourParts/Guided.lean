import Levine.MiddleRankIndex
import Levine.ChartWalshData.Guided4_3228
import Levine.ChartWalshData.Guided4_2552
import Levine.ChartWalshData.Guided4_1892
import Levine.ChartWalshData.Guided4_5740
import Levine.ChartWalshData.Guided4_4688
import Levine.ChartWalshData.Guided4_3249
import Levine.ChartWalshData.Guided4_5687
import Levine.ChartWalshData.Guided4_1318
import Levine.ChartWalshData.Guided4_1999
import Levine.ChartWalshData.Guided4_60
import Levine.ChartWalshData.Guided4_2127
import Levine.ChartWalshData.Guided4_1143
import Levine.ChartWalshData.Guided4_4569
import Levine.ChartWalshData.Guided4_3414
import Levine.ChartWalshData.Guided4_2537
import Levine.ChartWalshData.Guided4_4619
import Levine.ChartWalshData.Guided4_2554
import Levine.ChartWalshData.Guided4_5239
import Levine.ChartWalshData.Guided4_868
import Levine.ChartWalshData.Guided4_4670
import Levine.ChartWalshData.Guided4_2656
import Levine.ChartWalshData.Guided4_5516
import Levine.ChartWalshData.Guided4_5738
import Levine.ChartWalshData.Guided4_2328
import Levine.ChartWalshData.Guided4_5443
import Levine.ChartWalshData.Guided4_3220
import Levine.ChartWalshData.Guided4_3616
import Levine.ChartWalshData.Guided4_5093
import Levine.ChartWalshData.Parallel4_2383

namespace Levine.OldMiddleRankFour
open SpaceCensus PhysicalChartRanks MiddleRankIndex
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

def guided : Verified 4 := Verified.ofList [
      Verified.single ChartWalshPrice.Guided4_3228.checked,
      Verified.single ChartWalshPrice.Guided4_2552.checked,
      Verified.single ChartWalshPrice.Guided4_1892.checked,
      Verified.single ChartWalshPrice.Guided4_5740.checked,
      Verified.single ChartWalshPrice.Guided4_4688.checked,
      Verified.single ChartWalshPrice.Guided4_3249.checked,
      Verified.single ChartWalshPrice.Guided4_5687.checked,
      Verified.single ChartWalshPrice.Guided4_1318.checked,
      Verified.single ChartWalshPrice.Guided4_1999.checked,
      Verified.single ChartWalshPrice.Guided4_60.checked,
      Verified.single ChartWalshPrice.Guided4_2127.checked,
      Verified.single ChartWalshPrice.Guided4_1143.checked,
      Verified.single ChartWalshPrice.Guided4_4569.checked,
      Verified.single ChartWalshPrice.Guided4_3414.checked,
      Verified.single ChartWalshPrice.Guided4_2537.checked,
      Verified.single ChartWalshPrice.Guided4_4619.checked,
      Verified.single ChartWalshPrice.Guided4_2554.checked,
      Verified.single ChartWalshPrice.Guided4_5239.checked,
      Verified.single ChartWalshPrice.Guided4_868.checked,
      Verified.single ChartWalshPrice.Guided4_4670.checked,
      Verified.single ChartWalshPrice.Guided4_2656.checked,
      Verified.single ChartWalshPrice.Guided4_5516.checked,
      Verified.single ChartWalshPrice.Guided4_5738.checked,
      Verified.single ChartWalshPrice.Guided4_2328.checked,
      Verified.single ChartWalshPrice.Guided4_5443.checked,
      Verified.single ChartWalshPrice.Guided4_3220.checked,
      Verified.single ChartWalshPrice.Guided4_3616.checked,
      Verified.single ChartWalshPrice.Guided4_5093.checked]

def parallel : Verified 4 := Verified.single ChartWalshPrice.Parallel4_2383.checked
end Levine.OldMiddleRankFour
