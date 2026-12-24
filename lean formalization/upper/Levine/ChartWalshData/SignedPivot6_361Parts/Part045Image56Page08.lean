import Levine.ChartWalshData.SignedPivot6_361Parts.Part045Image56PageData

namespace Levine.ChartWalshPrice.SignedPivot6_361
open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed

theorem paid56Pages8 : Segment page56Test 8 10 :=
  @segment _ 8 2 (by kernel_check_true)

end Levine.ChartWalshPrice.SignedPivot6_361
