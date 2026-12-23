import Levine.ChartWalshData.SignedPivot6_30Parts.Part045

namespace Levine.ChartWalshPrice.SignedPivot6_30

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem page37 : Segment checkPage 37 43 :=
  @segment _ 37 6 (by kernel_check_true)

end Levine.ChartWalshPrice.SignedPivot6_30
