import Levine.ChartWalshData.SignedPivot6_59CompactParts.Setup008

namespace Levine.ChartWalshPrice.SignedPivot6_59

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem page137 : Segment checkPage 137 139 :=
  @segment _ 137 2 (by kernel_check_true)

end Levine.ChartWalshPrice.SignedPivot6_59
