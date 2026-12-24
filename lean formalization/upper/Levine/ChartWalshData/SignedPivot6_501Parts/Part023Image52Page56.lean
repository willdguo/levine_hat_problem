import Levine.ChartWalshData.SignedPivot6_501Parts.Part023Image52PageData

namespace Levine.ChartWalshPrice.SignedPivot6_501
open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed

theorem paid52Pages56 : Segment page52Test 56 58 :=
  @segment _ 56 2 (by kernel_check_true)

end Levine.ChartWalshPrice.SignedPivot6_501
