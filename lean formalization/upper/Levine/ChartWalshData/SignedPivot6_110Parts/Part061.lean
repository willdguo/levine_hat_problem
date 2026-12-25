import Levine.ChartWalshData.SignedPivot6_110Parts.Part060

namespace Levine.ChartWalshPrice.SignedPivot6_110

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem page44 : Segment checkPage 44 45 :=
  @segment _ 44 1 (by kernel_check_true)

end Levine.ChartWalshPrice.SignedPivot6_110
