import Levine.ChartWalshData.StreamLinearPivot4_2051Parts.Segment31_34
import Levine.ChartWalshData.StreamLinearPivot4_2051Parts.Segment34_37
import Levine.ChartWalshData.StreamLinearPivot4_2051Parts.Segment37_38

namespace Levine.ChartWalshPrice.StreamLinearPivot4_2051
open Adaptive SpaceCensus
open GraphCutSpan.Kernel ChartWalsh.Intervals

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

theorem part31 : Segment testImage 31 38 :=
  (combine piece31_34 (combine piece34_37 piece37_38))

end Levine.ChartWalshPrice.StreamLinearPivot4_2051
