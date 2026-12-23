import Levine.ChartWalshData.SignedPivot5_4233Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot5_4233

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem valid : fastValid 5 4233 plan = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_4233
