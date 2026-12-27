import Levine.ChartWalshData.SignedPivot6_383EndGroups.Group010

namespace Levine.ChartWalshPrice.SignedPivot6_383

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem paidBulk54_1_ok : Payments.check rotation6 scheme54 (pool.extend plan 54) [8] paidBulk54_1 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot6_383


namespace Levine.ChartWalshPrice.SignedPivot6_383

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem paidBulk54_1_paid : Payments.Paid rotation6 scheme54 (pool.extend plan 54) paidBulk54_1 :=
  Payments.paid [8] paidBulk54_1_ok

end Levine.ChartWalshPrice.SignedPivot6_383


namespace Levine.ChartWalshPrice.SignedPivot6_383

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def paidTiny54_2 : Payments.Tiny := [
  (9, [82158, 85907, 86232, 167251, 167282, 167865, 221435]),
  (6, [97581, 122151, 167827])]

end Levine.ChartWalshPrice.SignedPivot6_383
