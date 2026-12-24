import Levine.ChartWalshData.SignedPivot6_361Parts.Part042Image53PageData

namespace Levine.ChartWalshPrice.SignedPivot6_361
open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed

theorem paid53Pages10 : Segment page53Test 10 12 :=
  @segment _ 10 2 (by kernel_check_true)

end Levine.ChartWalshPrice.SignedPivot6_361
