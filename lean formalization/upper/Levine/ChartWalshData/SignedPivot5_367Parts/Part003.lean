import Levine.ChartWalshData.SignedPivot5_367Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot5_367

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem star_ok : pool.fast 5 367 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_367
