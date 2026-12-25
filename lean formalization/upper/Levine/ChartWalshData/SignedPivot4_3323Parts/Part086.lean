import Levine.ChartWalshData.SignedPivot4_3323Parts.Part085

namespace Levine.ChartWalshPrice.SignedPivot4_3323

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent1_ok : descent1.valid 3323 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_3323
