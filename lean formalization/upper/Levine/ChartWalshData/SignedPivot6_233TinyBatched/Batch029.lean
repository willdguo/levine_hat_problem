import Levine.ChartWalshData.SignedPivot6_233TinyBatched.Batch028

namespace Levine.ChartWalshPrice.SignedPivot6_233

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem paidTiny52_10_ok : Payments.tinyCheck 6 scheme52 (pool.extend plan 52) paidTiny52_10 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot6_233


namespace Levine.ChartWalshPrice.SignedPivot6_233

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem paidTiny52_10_paid : Payments.Paid rotation6 scheme52 (pool.extend plan 52) (Payments.tinyMask paidTiny52_10) :=
  Payments.tinyPaid paidTiny52_10 paidTiny52_10_ok

end Levine.ChartWalshPrice.SignedPivot6_233


namespace Levine.ChartWalshPrice.SignedPivot6_233

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def covered52 : ℕ := (((paidBulk52_0 ||| paidBulk52_1) ||| (paidBulk52_2 ||| (paidBulk52_3 ||| paidBulk52_4))) ||| ((paidBulk52_5 ||| (paidBulk52_6 ||| paidBulk52_7)) ||| (paidBulk52_8 ||| ((Payments.tinyMask paidTiny52_9) ||| (Payments.tinyMask paidTiny52_10)))))

end Levine.ChartWalshPrice.SignedPivot6_233


namespace Levine.ChartWalshPrice.SignedPivot6_233

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem covered52_paid : Payments.Paid rotation6 scheme52 (pool.extend plan 52) covered52 :=
  (Payments.join (Payments.join (Payments.join paidBulk52_0_paid paidBulk52_1_paid) (Payments.join paidBulk52_2_paid (Payments.join paidBulk52_3_paid paidBulk52_4_paid))) (Payments.join (Payments.join paidBulk52_5_paid (Payments.join paidBulk52_6_paid paidBulk52_7_paid)) (Payments.join paidBulk52_8_paid (Payments.join paidTiny52_9_paid paidTiny52_10_paid))))

end Levine.ChartWalshPrice.SignedPivot6_233
