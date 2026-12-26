import Levine.ChartWalshData.StreamLinearPivot4_2051Parts.Segment18_21
import Levine.ChartWalshData.StreamLinearPivot4_2051Parts.Segment21_24
import Levine.ChartWalshData.StreamLinearPivot4_2051Parts.Segment24_25

namespace Levine.ChartWalshPrice.StreamLinearPivot4_2051
open Adaptive SpaceCensus
open GraphCutSpan.Kernel ChartWalsh.Intervals

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

theorem part18 : Segment testImage 18 25 :=
  (combine piece18_21 (combine piece21_24 piece24_25))

end Levine.ChartWalshPrice.StreamLinearPivot4_2051
