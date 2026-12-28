import Levine.ChartWalshData.SignedPivot6_233TinyBatched.Batch063

namespace Levine.ChartWalshPrice.SignedPivot6_233

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem rest65 : Payments.test 6 scheme65 guard addr65 65 covered65 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot6_233


namespace Levine.ChartWalshPrice.SignedPivot6_233

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem resolved65 : Star.Resolved 6 233 (pool.extend plan 65) guard 65 :=
  Payments.resolved (rot:=rotation6) rotation6_ok patterns6 scheme65 (pool.extend plan 65)
    guard addr65 65 covered65_paid rest65

end Levine.ChartWalshPrice.SignedPivot6_233
