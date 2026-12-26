import Levine.ChartWalshData.SignedPivot5_1527Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot5_1527

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem valid : fastValid 5 1527 plan = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_1527
