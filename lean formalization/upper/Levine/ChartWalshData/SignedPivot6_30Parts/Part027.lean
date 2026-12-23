import Levine.ChartWalshData.SignedPivot6_30Parts.Part026

namespace Levine.ChartWalshPrice.SignedPivot6_30

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem page9 : Segment checkPage 9 11 :=
  @segment _ 9 2 (by kernel_check_true)

end Levine.ChartWalshPrice.SignedPivot6_30
