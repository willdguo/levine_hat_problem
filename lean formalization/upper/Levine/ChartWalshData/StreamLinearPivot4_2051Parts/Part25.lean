import Levine.ChartWalshData.StreamLinearPivot4_2051Parts.Segment25_28
import Levine.ChartWalshData.StreamLinearPivot4_2051Parts.Segment28_31

namespace Levine.ChartWalshPrice.StreamLinearPivot4_2051
open Adaptive SpaceCensus
open GraphCutSpan.Kernel ChartWalsh.Intervals

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

theorem part25 : Segment testImage 25 31 :=
  (combine piece25_28 piece28_31)

end Levine.ChartWalshPrice.StreamLinearPivot4_2051
