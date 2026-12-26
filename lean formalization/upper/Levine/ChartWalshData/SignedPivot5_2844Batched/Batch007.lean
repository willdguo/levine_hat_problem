import Levine.ChartWalshData.SignedPivot5_2844Batched.Batch006

namespace Levine.ChartWalshPrice.SignedPivot5_2844

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent3_ok : descent3.valid 2844 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_2844
