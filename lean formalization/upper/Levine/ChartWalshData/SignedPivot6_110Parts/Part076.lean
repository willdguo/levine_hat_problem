import Levine.ChartWalshData.SignedPivot6_110Parts.Part075

namespace Levine.ChartWalshPrice.SignedPivot6_110

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem page59 : Segment checkPage 59 60 :=
  @segment _ 59 1 (by kernel_check_true)

end Levine.ChartWalshPrice.SignedPivot6_110
