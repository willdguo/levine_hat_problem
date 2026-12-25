import Levine.ChartWalshData.SignedPivot6_110Parts.Part117

namespace Levine.ChartWalshPrice.SignedPivot6_110

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem page101 : Segment checkPage 101 102 :=
  @segment _ 101 1 (by kernel_check_true)

end Levine.ChartWalshPrice.SignedPivot6_110
