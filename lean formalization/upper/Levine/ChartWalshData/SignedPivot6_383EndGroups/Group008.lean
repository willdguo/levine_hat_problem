import Levine.ChartWalshData.SignedPivot6_383EndGroups.Group007

namespace Levine.ChartWalshPrice.SignedPivot6_383

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem paidBulk53_1_ok : Payments.check rotation6 scheme53 (pool.extend plan 53) [8] paidBulk53_1 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot6_383


namespace Levine.ChartWalshPrice.SignedPivot6_383

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem paidBulk53_1_paid : Payments.Paid rotation6 scheme53 (pool.extend plan 53) paidBulk53_1 :=
  Payments.paid [8] paidBulk53_1_ok

end Levine.ChartWalshPrice.SignedPivot6_383


namespace Levine.ChartWalshPrice.SignedPivot6_383

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def paidTiny53_2 : Payments.Tiny := [
  (9, [46936, 53682, 53695, 56719, 57039, 223960, 227987, 250255, 250414, 250418, 252569, 253375]),
  (7, [144311, 221733, 221753, 222573, 223207])]

end Levine.ChartWalshPrice.SignedPivot6_383
