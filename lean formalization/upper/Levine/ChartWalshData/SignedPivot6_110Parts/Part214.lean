import Levine.ChartWalshData.SignedPivot6_110Parts.Part213

namespace Levine.ChartWalshPrice.SignedPivot6_110

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem page197 : Segment checkPage 197 198 :=
  @segment _ 197 1 (by kernel_check_true)

end Levine.ChartWalshPrice.SignedPivot6_110
