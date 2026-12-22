import Levine.ChartWalshData.ForcedK4_96Parts.Data

namespace Levine.ChartWalshPrice.ForcedK4_96
open Adaptive SpaceCensus GraphCutSpan.Kernel ChartWalsh.Intervals
open Levine.ChartForcedK4
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

theorem part42 : Segment testImage 42 45 :=
  @segment _ 42 3 (by kernel_check_true)

end Levine.ChartWalshPrice.ForcedK4_96
