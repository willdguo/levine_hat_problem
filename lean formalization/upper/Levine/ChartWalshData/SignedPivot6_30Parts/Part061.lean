import Levine.ChartWalshData.SignedPivot6_30Parts.Part060

namespace Levine.ChartWalshPrice.SignedPivot6_30

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem page83 : Segment checkPage 83 89 :=
  @segment _ 83 6 (by kernel_check_true)

end Levine.ChartWalshPrice.SignedPivot6_30
