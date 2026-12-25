import Levine.ChartWalshData.SignedPivot6_110Parts.Part134

namespace Levine.ChartWalshPrice.SignedPivot6_110

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem page118 : Segment checkPage 118 119 :=
  @segment _ 118 1 (by kernel_check_true)

end Levine.ChartWalshPrice.SignedPivot6_110
