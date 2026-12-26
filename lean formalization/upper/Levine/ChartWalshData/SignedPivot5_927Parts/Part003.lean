import Levine.ChartWalshData.SignedPivot5_927Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot5_927

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem star_ok : pool.fast 5 927 = true := by kernel_check_true

-- Generated with --small-sections.

end Levine.ChartWalshPrice.SignedPivot5_927
