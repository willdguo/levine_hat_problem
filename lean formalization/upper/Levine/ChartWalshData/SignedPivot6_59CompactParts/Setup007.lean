import Levine.ChartWalshData.SignedPivot6_59CompactParts.Setup006

namespace Levine.ChartWalshPrice.SignedPivot6_59

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem step_ok : pageSteps.all (Symmetry.PageMove.valid 59 layout scheme) = true :=
  by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot6_59
