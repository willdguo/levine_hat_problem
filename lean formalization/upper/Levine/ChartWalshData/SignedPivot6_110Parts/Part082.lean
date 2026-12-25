import Levine.ChartWalshData.SignedPivot6_110Parts.Part081

namespace Levine.ChartWalshPrice.SignedPivot6_110

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem page65 : Segment checkPage 65 66 :=
  @segment _ 65 1 (by kernel_check_true)

end Levine.ChartWalshPrice.SignedPivot6_110
