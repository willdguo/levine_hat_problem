import Levine.ChartWalshData.SignedPivot6_437Parts.Part014

namespace Levine.ChartWalshPrice.SignedPivot6_437

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent1_ok : descent1.valid 437 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot6_437
