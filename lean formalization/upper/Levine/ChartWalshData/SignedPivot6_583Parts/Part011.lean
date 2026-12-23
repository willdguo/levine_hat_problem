import Levine.ChartWalshData.SignedPivot6_583Parts.Part010

namespace Levine.ChartWalshPrice.SignedPivot6_583

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem split_ok : Pages.valid 6 4 8 layout scheme = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot6_583
