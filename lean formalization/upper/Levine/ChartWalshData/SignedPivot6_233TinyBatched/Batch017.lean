import Levine.ChartWalshData.SignedPivot6_233TinyBatched.Batch016

namespace Levine.ChartWalshPrice.SignedPivot6_233

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem paidTiny51_11_ok : Payments.tinyCheck 6 scheme51 (pool.extend plan 51) paidTiny51_11 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot6_233


namespace Levine.ChartWalshPrice.SignedPivot6_233

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem paidTiny51_11_paid : Payments.Paid rotation6 scheme51 (pool.extend plan 51) (Payments.tinyMask paidTiny51_11) :=
  Payments.tinyPaid paidTiny51_11 paidTiny51_11_ok

end Levine.ChartWalshPrice.SignedPivot6_233


namespace Levine.ChartWalshPrice.SignedPivot6_233

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def covered51 : ℕ := (((paidBulk51_0 ||| (paidBulk51_1 ||| paidBulk51_2)) ||| (paidBulk51_3 ||| (paidBulk51_4 ||| paidBulk51_5))) ||| ((paidBulk51_6 ||| (paidBulk51_7 ||| paidBulk51_8)) ||| ((Payments.tinyMask paidTiny51_9) ||| ((Payments.tinyMask paidTiny51_10) ||| (Payments.tinyMask paidTiny51_11)))))

end Levine.ChartWalshPrice.SignedPivot6_233


namespace Levine.ChartWalshPrice.SignedPivot6_233

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem covered51_paid : Payments.Paid rotation6 scheme51 (pool.extend plan 51) covered51 :=
  (Payments.join (Payments.join (Payments.join paidBulk51_0_paid (Payments.join paidBulk51_1_paid paidBulk51_2_paid)) (Payments.join paidBulk51_3_paid (Payments.join paidBulk51_4_paid paidBulk51_5_paid))) (Payments.join (Payments.join paidBulk51_6_paid (Payments.join paidBulk51_7_paid paidBulk51_8_paid)) (Payments.join paidTiny51_9_paid (Payments.join paidTiny51_10_paid paidTiny51_11_paid))))

end Levine.ChartWalshPrice.SignedPivot6_233
