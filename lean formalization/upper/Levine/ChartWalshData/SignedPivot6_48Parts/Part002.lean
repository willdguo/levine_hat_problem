import Levine.ChartWalshData.SignedPivot6_48Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot6_48

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem valid : fastValid 6 48 plan = true := by kernel_check_true
theorem star_ok : pool.fast 6 48 = true := by kernel_check_true


end Levine.ChartWalshPrice.SignedPivot6_48
