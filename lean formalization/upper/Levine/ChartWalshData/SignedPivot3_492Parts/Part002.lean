import Levine.ChartWalshData.SignedPivot3_492Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot3_492

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem star_ok : pool.fast 3 492 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot3_492
