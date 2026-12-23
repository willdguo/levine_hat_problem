import Levine.ChartWalshData.SignedPivot6_444CompactParts.Setup006

namespace Levine.ChartWalshPrice.SignedPivot6_444

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem page107 : Segment checkPage 107 128 :=
  @segment _ 107 21 (by kernel_check_true)

end Levine.ChartWalshPrice.SignedPivot6_444
