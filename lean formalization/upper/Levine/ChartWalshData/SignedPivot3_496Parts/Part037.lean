import Levine.ChartWalshData.SignedPivot3_496Parts.Part036

namespace Levine.ChartWalshPrice.SignedPivot3_496

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent0_ok : descent0.valid 496 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot3_496
