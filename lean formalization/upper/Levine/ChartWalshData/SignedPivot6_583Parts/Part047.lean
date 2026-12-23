import Levine.ChartWalshData.SignedPivot6_583Parts.Part046

namespace Levine.ChartWalshPrice.SignedPivot6_583

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem page64 : Segment checkPage 64 66 :=
  @segment _ 64 2 (by kernel_check_true)

end Levine.ChartWalshPrice.SignedPivot6_583
