import Levine.ChartWalshData.SignedPivot6_583Parts.Part076

namespace Levine.ChartWalshPrice.SignedPivot6_583

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem page144 : Segment checkPage 144 154 :=
  @segment _ 144 10 (by kernel_check_true)

end Levine.ChartWalshPrice.SignedPivot6_583
