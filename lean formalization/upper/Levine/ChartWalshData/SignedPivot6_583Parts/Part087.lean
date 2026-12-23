import Levine.ChartWalshData.SignedPivot6_583Parts.Part086

namespace Levine.ChartWalshPrice.SignedPivot6_583

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem page202 : Segment checkPage 202 207 :=
  @segment _ 202 5 (by kernel_check_true)

end Levine.ChartWalshPrice.SignedPivot6_583
