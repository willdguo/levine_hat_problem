import Levine.ChartWalshData.SignedPivot6_502Parts.Part023Image55PageData

namespace Levine.ChartWalshPrice.SignedPivot6_502
open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed

theorem paid55Pages36 : Segment page55Test 36 38 :=
  @segment _ 36 2 (by kernel_check_true)

end Levine.ChartWalshPrice.SignedPivot6_502
