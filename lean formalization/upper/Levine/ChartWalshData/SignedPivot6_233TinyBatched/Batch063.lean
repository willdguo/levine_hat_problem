import Levine.ChartWalshData.SignedPivot6_233TinyBatched.Batch062

namespace Levine.ChartWalshPrice.SignedPivot6_233

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem paidTiny65_9_ok : Payments.tinyCheck 6 scheme65 (pool.extend plan 65) paidTiny65_9 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot6_233


namespace Levine.ChartWalshPrice.SignedPivot6_233

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem paidTiny65_9_paid : Payments.Paid rotation6 scheme65 (pool.extend plan 65) (Payments.tinyMask paidTiny65_9) :=
  Payments.tinyPaid paidTiny65_9 paidTiny65_9_ok

end Levine.ChartWalshPrice.SignedPivot6_233


namespace Levine.ChartWalshPrice.SignedPivot6_233

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def covered65 : ℕ := (((paidBulk65_0 ||| paidBulk65_1) ||| (paidBulk65_2 ||| (paidBulk65_3 ||| paidBulk65_4))) ||| ((paidBulk65_5 ||| paidBulk65_6) ||| (paidBulk65_7 ||| ((Payments.tinyMask paidTiny65_8) ||| (Payments.tinyMask paidTiny65_9)))))

end Levine.ChartWalshPrice.SignedPivot6_233


namespace Levine.ChartWalshPrice.SignedPivot6_233

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem covered65_paid : Payments.Paid rotation6 scheme65 (pool.extend plan 65) covered65 :=
  (Payments.join (Payments.join (Payments.join paidBulk65_0_paid paidBulk65_1_paid) (Payments.join paidBulk65_2_paid (Payments.join paidBulk65_3_paid paidBulk65_4_paid))) (Payments.join (Payments.join paidBulk65_5_paid paidBulk65_6_paid) (Payments.join paidBulk65_7_paid (Payments.join paidTiny65_8_paid paidTiny65_9_paid))))

end Levine.ChartWalshPrice.SignedPivot6_233
