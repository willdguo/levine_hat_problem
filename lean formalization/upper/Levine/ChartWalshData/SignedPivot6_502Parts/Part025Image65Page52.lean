import Levine.ChartWalshData.SignedPivot6_502Parts.Part025Image65PageData

namespace Levine.ChartWalshPrice.SignedPivot6_502
open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed

theorem paid65Pages52 : Segment page65Test 52 54 :=
  @segment _ 52 2 (by kernel_check_true)

end Levine.ChartWalshPrice.SignedPivot6_502
