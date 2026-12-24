import Levine.ChartWalshData.SignedPivot6_412Parts.Part023Image52PageData

namespace Levine.ChartWalshPrice.SignedPivot6_412
open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed

theorem paid52Pages0 : Segment page52Test 0 2 :=
  @segment _ 0 2 (by kernel_check_true)

end Levine.ChartWalshPrice.SignedPivot6_412
