import Levine.ChartWalshData.SignedPivot6_618Parts.Part015

namespace Levine.ChartWalshPrice.SignedPivot6_618

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent2_ok : descent2.valid 618 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot6_618
