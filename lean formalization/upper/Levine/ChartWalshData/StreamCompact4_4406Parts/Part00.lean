import Levine.ChartWalshData.StreamCompact4_4406Parts.Segment00_03
import Levine.ChartWalshData.StreamCompact4_4406Parts.Segment03_06
import Levine.ChartWalshData.StreamCompact4_4406Parts.Segment06_09
import Levine.ChartWalshData.StreamCompact4_4406Parts.Segment09_12
import Levine.ChartWalshData.StreamCompact4_4406Parts.Segment12_14

namespace Levine.ChartWalshPrice.StreamCompact4_4406
open Adaptive SpaceCensus
open GraphCutSpan.Kernel ChartWalsh.Intervals

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

theorem part0 : Segment testImage 0 14 :=
  (combine (combine piece0_3 piece3_6) (combine piece6_9 (combine piece9_12 piece12_14)))

end Levine.ChartWalshPrice.StreamCompact4_4406
