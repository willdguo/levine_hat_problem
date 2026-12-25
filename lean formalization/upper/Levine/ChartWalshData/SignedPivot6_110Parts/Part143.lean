import Levine.ChartWalshData.SignedPivot6_110Parts.Part142

namespace Levine.ChartWalshPrice.SignedPivot6_110

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem page126 : Segment checkPage 126 127 :=
  @segment _ 126 1 (by kernel_check_true)

end Levine.ChartWalshPrice.SignedPivot6_110
