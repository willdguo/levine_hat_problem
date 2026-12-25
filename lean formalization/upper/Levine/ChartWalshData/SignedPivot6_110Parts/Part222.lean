import Levine.ChartWalshData.SignedPivot6_110Parts.Part221

namespace Levine.ChartWalshPrice.SignedPivot6_110

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem page205 : Segment checkPage 205 206 :=
  @segment _ 205 1 (by kernel_check_true)

end Levine.ChartWalshPrice.SignedPivot6_110
