import Levine.ChartWalshData.SignedPivot4_4817Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_4817

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem star_ok : pool.fast 4 4817 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_4817
