import Levine.ChartWalshData.StreamLinearPivot4_2051Parts.Segment38_41
import Levine.ChartWalshData.StreamLinearPivot4_2051Parts.Segment41_44
import Levine.ChartWalshData.StreamLinearPivot4_2051Parts.Segment44_45

namespace Levine.ChartWalshPrice.StreamLinearPivot4_2051
open Adaptive SpaceCensus
open GraphCutSpan.Kernel ChartWalsh.Intervals

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

theorem part38 : Segment testImage 38 45 :=
  (combine piece38_41 (combine piece41_44 piece44_45))

end Levine.ChartWalshPrice.StreamLinearPivot4_2051
