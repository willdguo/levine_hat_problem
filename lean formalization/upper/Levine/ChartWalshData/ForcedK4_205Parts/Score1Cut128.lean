import Levine.ChartWalshData.ForcedK4_205Parts.ScoreCut

namespace Levine.ChartWalshPrice.ForcedK4_205
open Adaptive SpaceCensus GraphCutSpan.Kernel ChartWalsh.Intervals
open Levine.ChartForcedK4
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

theorem score1_128 : Segment (scoreCut 1) 128 192 :=
  @segment _ 128 64 (by kernel_check_true)

end Levine.ChartWalshPrice.ForcedK4_205
