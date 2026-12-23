import Levine.ChartWalshData.SignedPivot6_560Parts.Part000

namespace Levine.ChartWalshPrice.SignedPivot6_560

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem valid : fastValid 6 560 plan = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot6_560
