import Levine.ChartWalshData.SignedPivot6_245Parts.Part009Image53PageData

namespace Levine.ChartWalshPrice.SignedPivot6_245
open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed

theorem paid53Pages50 : Segment page53Test 50 52 :=
  @segment _ 50 2 (by kernel_check_true)

end Levine.ChartWalshPrice.SignedPivot6_245
