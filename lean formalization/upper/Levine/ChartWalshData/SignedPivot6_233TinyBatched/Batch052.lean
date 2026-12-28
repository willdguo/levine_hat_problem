import Levine.ChartWalshData.SignedPivot6_233TinyBatched.Batch051

namespace Levine.ChartWalshPrice.SignedPivot6_233

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem paidTiny57_6_ok : Payments.tinyCheck 6 scheme57 (pool.extend plan 57) paidTiny57_6 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot6_233


namespace Levine.ChartWalshPrice.SignedPivot6_233

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem paidTiny57_6_paid : Payments.Paid rotation6 scheme57 (pool.extend plan 57) (Payments.tinyMask paidTiny57_6) :=
  Payments.tinyPaid paidTiny57_6 paidTiny57_6_ok

end Levine.ChartWalshPrice.SignedPivot6_233


namespace Levine.ChartWalshPrice.SignedPivot6_233

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def covered57 : ℕ := ((paidBulk57_0 ||| (paidBulk57_1 ||| paidBulk57_2)) ||| ((paidBulk57_3 ||| paidBulk57_4) ||| (paidBulk57_5 ||| (Payments.tinyMask paidTiny57_6))))

end Levine.ChartWalshPrice.SignedPivot6_233


namespace Levine.ChartWalshPrice.SignedPivot6_233

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem covered57_paid : Payments.Paid rotation6 scheme57 (pool.extend plan 57) covered57 :=
  (Payments.join (Payments.join paidBulk57_0_paid (Payments.join paidBulk57_1_paid paidBulk57_2_paid)) (Payments.join (Payments.join paidBulk57_3_paid paidBulk57_4_paid) (Payments.join paidBulk57_5_paid paidTiny57_6_paid)))

end Levine.ChartWalshPrice.SignedPivot6_233
