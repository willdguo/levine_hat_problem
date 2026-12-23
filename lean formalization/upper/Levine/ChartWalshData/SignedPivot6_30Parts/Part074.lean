import Levine.ChartWalshData.SignedPivot6_30Parts.Part073

namespace Levine.ChartWalshPrice.SignedPivot6_30

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem page192 : Segment checkPage 192 209 :=
  @segment _ 192 17 (by kernel_check_true)

end Levine.ChartWalshPrice.SignedPivot6_30
