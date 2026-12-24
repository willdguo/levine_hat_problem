import Levine.ChartWalshData.SignedPivot3_307Parts.Group000


namespace Levine.ChartWalshPrice.SignedPivot3_307

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem valid : fastValid 3 307 plan = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot3_307


namespace Levine.ChartWalshPrice.SignedPivot3_307

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem star_ok : pool.fast 3 307 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot3_307
