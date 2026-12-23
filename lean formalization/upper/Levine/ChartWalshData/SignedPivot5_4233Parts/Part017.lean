import Levine.ChartWalshData.SignedPivot5_4233Parts.Part016

namespace Levine.ChartWalshPrice.SignedPivot5_4233

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent2_ok : descent2.valid 4233 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_4233
