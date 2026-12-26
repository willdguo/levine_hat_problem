import Levine.ChartWalshData.SignedPivot4_465Parts.Part051

namespace Levine.ChartWalshPrice.SignedPivot4_465

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem verified : symmetries.all (Symmetry.Action.valid 465) = true :=
  by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_465
