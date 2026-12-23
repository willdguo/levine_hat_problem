import Levine.ChartWalshData.SignedPivot6_583Parts.Part058

namespace Levine.ChartWalshPrice.SignedPivot6_583

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem page80 : Segment checkPage 80 82 :=
  @segment _ 80 2 (by kernel_check_true)

end Levine.ChartWalshPrice.SignedPivot6_583
