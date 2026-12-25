import Levine.MiddleRankIndex
import Levine.ChartWalshData.Adaptive5_460
import Levine.ChartWalshData.Adaptive5_1094
import Levine.ChartWalshData.Group5_2383
import Levine.ChartWalshData.Group5_3923
import Levine.ChartWalshData.Group5_2820
import Levine.ChartWalshData.Group5_3050
import Levine.ChartWalshData.Group5_1416
import Levine.ChartWalshData.Group5_3687
import Levine.ChartWalshData.Group5_3554
import Levine.ChartWalshData.Group5_3915
import Levine.ChartWalshData.Group5_4230
import Levine.ChartWalshData.Group5_2739
import Levine.ChartWalshData.Group5_3834
import Levine.ChartWalshData.Group5_1607
import Levine.ChartWalshData.Group5_2651

namespace Levine.OldMiddleRankFive
open SpaceCensus PhysicalChartRanks MiddleRankIndex
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

def walsh : Verified 5 := Verified.ofList [
      Verified.single ChartWalshPrice.Adaptive.checked5_460,
      Verified.single ChartWalshPrice.Adaptive.checked5_1094,
      Verified.single ChartWalshPrice.Adaptive.checked5_2383,
      Verified.single ChartWalshPrice.Adaptive.checked5_2540,
      Verified.single ChartWalshPrice.Adaptive.checked5_2937,
      Verified.single ChartWalshPrice.Adaptive.checked5_3200,
      Verified.single ChartWalshPrice.Adaptive.checked5_3923,
      Verified.single ChartWalshPrice.Adaptive.checked5_3924,
      Verified.single ChartWalshPrice.Adaptive.checked5_3937,
      Verified.single ChartWalshPrice.Adaptive.checked5_4154,
      Verified.single ChartWalshPrice.Adaptive.checked5_2820,
      Verified.single ChartWalshPrice.Adaptive.checked5_3105,
      Verified.single ChartWalshPrice.Adaptive.checked5_2102,
      Verified.single ChartWalshPrice.Adaptive.checked5_3050,
      Verified.single ChartWalshPrice.Adaptive.checked5_326,
      Verified.single ChartWalshPrice.Adaptive.checked5_2105,
      Verified.single ChartWalshPrice.Adaptive.checked5_1416,
      Verified.single ChartWalshPrice.Adaptive.checked5_1549,
      Verified.single ChartWalshPrice.Adaptive.checked5_2789,
      Verified.single ChartWalshPrice.Adaptive.checked5_3687,
      Verified.single ChartWalshPrice.Adaptive.checked5_3739,
      Verified.single ChartWalshPrice.Adaptive.checked5_2855,
      Verified.single ChartWalshPrice.Adaptive.checked5_3554,
      Verified.single ChartWalshPrice.Adaptive.checked5_3576,
      Verified.single ChartWalshPrice.Adaptive.checked5_3520,
      Verified.single ChartWalshPrice.Adaptive.checked5_3915,
      Verified.single ChartWalshPrice.Adaptive.checked5_2323,
      Verified.single ChartWalshPrice.Adaptive.checked5_2763,
      Verified.single ChartWalshPrice.Adaptive.checked5_4230,
      Verified.single ChartWalshPrice.Adaptive.checked5_2872,
      Verified.single ChartWalshPrice.Adaptive.checked5_3139,
      Verified.single ChartWalshPrice.Adaptive.checked5_2739,
      Verified.single ChartWalshPrice.Adaptive.checked5_371,
      Verified.single ChartWalshPrice.Adaptive.checked5_3257,
      Verified.single ChartWalshPrice.Adaptive.checked5_3834,
      Verified.single ChartWalshPrice.Adaptive.checked5_293,
      Verified.single ChartWalshPrice.Adaptive.checked5_2953,
      Verified.single ChartWalshPrice.Adaptive.checked5_1607,
      Verified.single ChartWalshPrice.Adaptive.checked5_3215,
      Verified.single ChartWalshPrice.Adaptive.checked5_2322,
      Verified.single ChartWalshPrice.Adaptive.checked5_2651,
      Verified.single ChartWalshPrice.Adaptive.checked5_2004,
      Verified.single ChartWalshPrice.Adaptive.checked5_2924]
end Levine.OldMiddleRankFive
