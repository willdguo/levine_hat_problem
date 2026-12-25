import Levine.ChartWalshData.SignedPivot6_110Parts.Part046

namespace Levine.ChartWalshPrice.SignedPivot6_110

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem page30 : Segment checkPage 30 31 :=
  @segment _ 30 1 (by kernel_check_true)

end Levine.ChartWalshPrice.SignedPivot6_110
