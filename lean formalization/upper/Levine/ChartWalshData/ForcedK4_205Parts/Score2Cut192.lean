import Levine.ChartWalshData.ForcedK4_205Parts.ScoreCut

namespace Levine.ChartWalshPrice.ForcedK4_205
open Adaptive SpaceCensus GraphCutSpan.Kernel ChartWalsh.Intervals
open Levine.ChartForcedK4
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

theorem score2_192 : Segment (scoreCut 2) 192 256 :=
  @segment _ 192 64 (by kernel_check_true)

end Levine.ChartWalshPrice.ForcedK4_205
