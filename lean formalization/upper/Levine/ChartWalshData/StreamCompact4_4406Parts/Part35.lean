import Levine.ChartWalshData.StreamCompact4_4406Parts.Payload

namespace Levine.ChartWalshPrice.StreamCompact4_4406
open Adaptive SpaceCensus
open GraphCutSpan.Kernel ChartWalsh.Intervals

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

theorem part35 : Segment testImage 35 36 :=
  @segment _ 35 1 (by kernel_check_true)

end Levine.ChartWalshPrice.StreamCompact4_4406
