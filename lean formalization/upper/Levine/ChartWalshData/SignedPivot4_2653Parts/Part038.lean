import Levine.ChartWalshData.SignedPivot4_2653Parts.Part037

namespace Levine.ChartWalshPrice.SignedPivot4_2653

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent0_ok : descent0.valid 2653 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_2653
