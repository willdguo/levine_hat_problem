import Levine.ChartWalshData.SignedPivot6_59CompactParts.Setup008

namespace Levine.ChartWalshPrice.SignedPivot6_59

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem page102 : Segment checkPage 102 103 :=
  @segment _ 102 1 (by kernel_check_true)

end Levine.ChartWalshPrice.SignedPivot6_59
