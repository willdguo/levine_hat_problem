import Levine.ChartWalshData.SignedPivot6_233TinyBatched.Batch033

namespace Levine.ChartWalshPrice.SignedPivot6_233

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem paidTiny53_3_ok : Payments.tinyCheck 6 scheme53 (pool.extend plan 53) paidTiny53_3 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot6_233


namespace Levine.ChartWalshPrice.SignedPivot6_233

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem paidTiny53_3_paid : Payments.Paid rotation6 scheme53 (pool.extend plan 53) (Payments.tinyMask paidTiny53_3) :=
  Payments.tinyPaid paidTiny53_3 paidTiny53_3_ok

end Levine.ChartWalshPrice.SignedPivot6_233


namespace Levine.ChartWalshPrice.SignedPivot6_233

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def covered53 : ℕ := ((paidBulk53_0 ||| paidBulk53_1) ||| (paidBulk53_2 ||| (Payments.tinyMask paidTiny53_3)))

end Levine.ChartWalshPrice.SignedPivot6_233


namespace Levine.ChartWalshPrice.SignedPivot6_233

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem covered53_paid : Payments.Paid rotation6 scheme53 (pool.extend plan 53) covered53 :=
  (Payments.join (Payments.join paidBulk53_0_paid paidBulk53_1_paid) (Payments.join paidBulk53_2_paid paidTiny53_3_paid))

end Levine.ChartWalshPrice.SignedPivot6_233
