import Levine.ChartWalshData.SignedPivot3_834Parts.Group028


namespace Levine.ChartWalshPrice.SignedPivot3_834

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem verified : symmetries.all (Symmetry.Action.valid 834) = true :=
  by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot3_834
