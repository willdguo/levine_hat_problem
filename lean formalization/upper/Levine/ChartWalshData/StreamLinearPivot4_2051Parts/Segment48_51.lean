import Levine.ChartWalshData.StreamLinearPivot4_2051Parts.Payload

namespace Levine.ChartWalshPrice.StreamLinearPivot4_2051
open Adaptive SpaceCensus
open GraphCutSpan.Kernel ChartWalsh.Intervals

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

theorem piece48_51 : Segment testImage 48 51 :=
  @segment _ 48 3 (by kernel_check_true)

end Levine.ChartWalshPrice.StreamLinearPivot4_2051
