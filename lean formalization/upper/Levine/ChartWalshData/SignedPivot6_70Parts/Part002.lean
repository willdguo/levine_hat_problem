import Levine.ChartWalshData.SignedPivot6_70Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot6_70

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem valid : fastValid 6 70 plan = true := by kernel_check_true
theorem star_ok : pool.fast 6 70 = true := by kernel_check_true

-- Generated with --small-sections.

end Levine.ChartWalshPrice.SignedPivot6_70
