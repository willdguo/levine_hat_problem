import Levine.ChartWalshData.SignedPivot5_4229Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot5_4229

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem star_ok : pool.fast 5 4229 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_4229
