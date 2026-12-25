import Levine.ChartWalshData.SignedPivot5_3827Parts.Part033

namespace Levine.ChartWalshPrice.SignedPivot5_3827

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem verified : symmetries.all (Symmetry.Action.valid 3827) = true :=
  by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_3827
