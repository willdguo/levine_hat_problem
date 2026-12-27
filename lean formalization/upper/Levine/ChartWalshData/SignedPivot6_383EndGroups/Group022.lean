import Levine.ChartWalshData.SignedPivot6_383EndGroups.Group021

namespace Levine.ChartWalshPrice.SignedPivot6_383

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem paidTiny56_4_ok : Payments.tinyCheck 6 scheme56 (pool.extend plan 56) paidTiny56_4 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot6_383


namespace Levine.ChartWalshPrice.SignedPivot6_383

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem paidTiny56_4_paid : Payments.Paid rotation6 scheme56 (pool.extend plan 56) (Payments.tinyMask paidTiny56_4) :=
  Payments.tinyPaid paidTiny56_4 paidTiny56_4_ok

end Levine.ChartWalshPrice.SignedPivot6_383


namespace Levine.ChartWalshPrice.SignedPivot6_383

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def paidTiny56_5 : Payments.Tiny := [
  (2, [70047, 72631, 233911, 236447]),
  (13, [234806, 236493])]

end Levine.ChartWalshPrice.SignedPivot6_383
