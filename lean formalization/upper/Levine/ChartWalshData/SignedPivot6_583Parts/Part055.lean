import Levine.ChartWalshData.SignedPivot6_583Parts.Part054

namespace Levine.ChartWalshPrice.SignedPivot6_583

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem page74 : Segment checkPage 74 76 :=
  @segment _ 74 2 (by kernel_check_true)

end Levine.ChartWalshPrice.SignedPivot6_583
