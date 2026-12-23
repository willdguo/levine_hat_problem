import Levine.ChartWalshData.SignedPivot6_583Parts.Part056

namespace Levine.ChartWalshPrice.SignedPivot6_583

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem page77 : Segment checkPage 77 79 :=
  @segment _ 77 2 (by kernel_check_true)

end Levine.ChartWalshPrice.SignedPivot6_583
