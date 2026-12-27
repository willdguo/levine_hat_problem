import Levine.ChartWalshData.SignedPivot6_383EndGroups.Group004

namespace Levine.ChartWalshPrice.SignedPivot6_383

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem paidBulk52_1_ok : Payments.check rotation6 scheme52 (pool.extend plan 52) [8] paidBulk52_1 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot6_383


namespace Levine.ChartWalshPrice.SignedPivot6_383

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem paidBulk52_1_paid : Payments.Paid rotation6 scheme52 (pool.extend plan 52) paidBulk52_1 :=
  Payments.paid [8] paidBulk52_1_ok

end Levine.ChartWalshPrice.SignedPivot6_383


namespace Levine.ChartWalshPrice.SignedPivot6_383

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def paidTiny52_2 : Payments.Tiny := [
  (7, [47000, 56217, 171847, 222552, 223123, 223161, 226585, 227219, 251155, 251182, 251219, 251250, 252526, 252538, 253349])]

end Levine.ChartWalshPrice.SignedPivot6_383
