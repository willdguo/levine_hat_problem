import Levine.ChartWalshData.SignedPivot6_233TinyBatched.Batch015

namespace Levine.ChartWalshPrice.SignedPivot6_233

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem paidTiny51_10_ok : Payments.tinyCheck 6 scheme51 (pool.extend plan 51) paidTiny51_10 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot6_233


namespace Levine.ChartWalshPrice.SignedPivot6_233

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem paidTiny51_10_paid : Payments.Paid rotation6 scheme51 (pool.extend plan 51) (Payments.tinyMask paidTiny51_10) :=
  Payments.tinyPaid paidTiny51_10 paidTiny51_10_ok

end Levine.ChartWalshPrice.SignedPivot6_233


namespace Levine.ChartWalshPrice.SignedPivot6_233

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def paidTiny51_11 : Payments.Tiny := [
  (52, [24043]),
  (53, [54488]),
  (14, [87810]),
  (15, [5260]),
  (55, [140502])]

end Levine.ChartWalshPrice.SignedPivot6_233
