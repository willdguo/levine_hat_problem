import Levine.ChartWalshData.SignedPivot4_4314Parts.Part000

namespace Levine.ChartWalshPrice.SignedPivot4_4314

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem valid : fastValid 4 4314 plan = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_4314
