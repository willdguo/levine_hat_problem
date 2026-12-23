import Levine.ChartWalshData.SignedPivot6_172Parts.Part058Image63PageData

namespace Levine.ChartWalshPrice.SignedPivot6_172
open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed

theorem paid63Pages50 : Segment page63Test 50 52 :=
  @segment _ 50 2 (by kernel_check_true)

end Levine.ChartWalshPrice.SignedPivot6_172
