import Levine.ChartWalshData.SignedPivot6_110Parts.Part074

namespace Levine.ChartWalshPrice.SignedPivot6_110

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem page58 : Segment checkPage 58 59 :=
  @segment _ 58 1 (by kernel_check_true)

end Levine.ChartWalshPrice.SignedPivot6_110
