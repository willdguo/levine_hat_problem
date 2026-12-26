import Levine.ChartWalshData.StreamLinearPivot4_2051Parts.Segment00_03
import Levine.ChartWalshData.StreamLinearPivot4_2051Parts.Segment03_06
import Levine.ChartWalshData.StreamLinearPivot4_2051Parts.Segment06_09
import Levine.ChartWalshData.StreamLinearPivot4_2051Parts.Segment09_12
import Levine.ChartWalshData.StreamLinearPivot4_2051Parts.Segment12_15
import Levine.ChartWalshData.StreamLinearPivot4_2051Parts.Segment15_18

namespace Levine.ChartWalshPrice.StreamLinearPivot4_2051
open Adaptive SpaceCensus
open GraphCutSpan.Kernel ChartWalsh.Intervals

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

theorem part0 : Segment testImage 0 18 :=
  (combine (combine piece0_3 (combine piece3_6 piece6_9)) (combine piece9_12 (combine piece12_15 piece15_18)))

end Levine.ChartWalshPrice.StreamLinearPivot4_2051
