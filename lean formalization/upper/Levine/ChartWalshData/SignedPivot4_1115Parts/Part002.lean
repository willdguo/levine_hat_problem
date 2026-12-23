import Levine.ChartWalshData.SignedPivot4_1115Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot4_1115

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem star_ok : pool.fast 4 1115 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_1115
