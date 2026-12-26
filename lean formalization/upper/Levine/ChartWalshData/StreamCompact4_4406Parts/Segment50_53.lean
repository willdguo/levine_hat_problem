import Levine.ChartWalshData.StreamCompact4_4406Parts.Payload

namespace Levine.ChartWalshPrice.StreamCompact4_4406
open Adaptive SpaceCensus
open GraphCutSpan.Kernel ChartWalsh.Intervals

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

theorem piece50_53 : Segment testImage 50 53 :=
  @segment _ 50 3 (by kernel_check_true)

end Levine.ChartWalshPrice.StreamCompact4_4406
