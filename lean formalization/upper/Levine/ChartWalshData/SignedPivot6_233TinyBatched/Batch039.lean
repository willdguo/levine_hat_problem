import Levine.ChartWalshData.SignedPivot6_233TinyBatched.Batch038

namespace Levine.ChartWalshPrice.SignedPivot6_233

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem paidTiny55_3_ok : Payments.tinyCheck 6 scheme55 (pool.extend plan 55) paidTiny55_3 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot6_233


namespace Levine.ChartWalshPrice.SignedPivot6_233

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem paidTiny55_3_paid : Payments.Paid rotation6 scheme55 (pool.extend plan 55) (Payments.tinyMask paidTiny55_3) :=
  Payments.tinyPaid paidTiny55_3 paidTiny55_3_ok

end Levine.ChartWalshPrice.SignedPivot6_233


namespace Levine.ChartWalshPrice.SignedPivot6_233

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def covered55 : ℕ := ((paidBulk55_0 ||| paidBulk55_1) ||| (paidBulk55_2 ||| (Payments.tinyMask paidTiny55_3)))

end Levine.ChartWalshPrice.SignedPivot6_233


namespace Levine.ChartWalshPrice.SignedPivot6_233

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem covered55_paid : Payments.Paid rotation6 scheme55 (pool.extend plan 55) covered55 :=
  (Payments.join (Payments.join paidBulk55_0_paid paidBulk55_1_paid) (Payments.join paidBulk55_2_paid paidTiny55_3_paid))

end Levine.ChartWalshPrice.SignedPivot6_233
