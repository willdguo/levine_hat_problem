import Levine.ChartWalshData.SignedPivot6_583Parts.Part020

namespace Levine.ChartWalshPrice.SignedPivot6_583

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem page2 : Segment checkPage 2 3 :=
  @segment _ 2 1 (by kernel_check_true)

end Levine.ChartWalshPrice.SignedPivot6_583
