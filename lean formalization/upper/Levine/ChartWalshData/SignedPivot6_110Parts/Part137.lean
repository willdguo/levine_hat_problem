import Levine.ChartWalshData.SignedPivot6_110Parts.Part136

namespace Levine.ChartWalshPrice.SignedPivot6_110

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem page120 : Segment checkPage 120 121 :=
  @segment _ 120 1 (by kernel_check_true)

end Levine.ChartWalshPrice.SignedPivot6_110
