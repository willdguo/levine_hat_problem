import Levine.ChartWalshData.SignedPivot6_502Parts.Part023Image55PageData

namespace Levine.ChartWalshPrice.SignedPivot6_502
open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed

theorem paid55Pages24 : Segment page55Test 24 26 :=
  @segment _ 24 2 (by kernel_check_true)

end Levine.ChartWalshPrice.SignedPivot6_502
