import Levine.ChartWalshData.SignedPivot6_30Parts.Part067

namespace Levine.ChartWalshPrice.SignedPivot6_30

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem page106 : Segment checkPage 106 112 :=
  @segment _ 106 6 (by kernel_check_true)

end Levine.ChartWalshPrice.SignedPivot6_30
