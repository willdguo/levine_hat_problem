import Levine.ChartWalshData.SignedPivot6_211Parts.Part028Image63PageData

namespace Levine.ChartWalshPrice.SignedPivot6_211
open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed

theorem paid63Pages12 : Segment page63Test 12 14 :=
  @segment _ 12 2 (by kernel_check_true)

end Levine.ChartWalshPrice.SignedPivot6_211
