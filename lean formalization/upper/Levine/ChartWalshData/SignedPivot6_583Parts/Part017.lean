import Levine.ChartWalshData.SignedPivot6_583Parts.Part016

namespace Levine.ChartWalshPrice.SignedPivot6_583

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem step_ok : pageSteps.all (Symmetry.PageMove.valid 583 layout scheme) = true :=
  by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot6_583
