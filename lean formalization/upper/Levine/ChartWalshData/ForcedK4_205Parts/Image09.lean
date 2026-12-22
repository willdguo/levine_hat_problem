import Levine.ChartWalshData.ForcedK4_205Parts.Data

namespace Levine.ChartWalshPrice.ForcedK4_205
open Adaptive SpaceCensus GraphCutSpan.Kernel ChartWalsh.Intervals
open Levine.ChartForcedK4
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

theorem part27 : Segment testImage 27 30 :=
  @segment _ 27 3 (by kernel_check_true)

end Levine.ChartWalshPrice.ForcedK4_205
