import Levine.ChartWalshData.SignedPivot6_583Parts.Part068

namespace Levine.ChartWalshPrice.SignedPivot6_583

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem page128 : Segment checkPage 128 129 :=
  @segment _ 128 1 (by kernel_check_true)

end Levine.ChartWalshPrice.SignedPivot6_583
