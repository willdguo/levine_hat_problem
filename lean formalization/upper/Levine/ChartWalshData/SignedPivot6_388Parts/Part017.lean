import Levine.ChartWalshData.SignedPivot6_388Parts.Part016

namespace Levine.ChartWalshPrice.SignedPivot6_388

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent2_ok : descent2.valid 388 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot6_388
