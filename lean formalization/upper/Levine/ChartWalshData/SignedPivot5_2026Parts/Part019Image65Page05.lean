import Levine.ChartWalshData.SignedPivot5_2026Parts.Part019Image65PageData

namespace Levine.ChartWalshPrice.SignedPivot5_2026
open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed

theorem paid65Pages5 : Segment page65Test 5 6 :=
  @segment _ 5 1 (by kernel_check_true)

end Levine.ChartWalshPrice.SignedPivot5_2026
