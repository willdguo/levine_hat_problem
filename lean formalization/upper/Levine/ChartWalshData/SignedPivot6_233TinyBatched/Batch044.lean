import Levine.ChartWalshData.SignedPivot6_233TinyBatched.Batch043

namespace Levine.ChartWalshPrice.SignedPivot6_233

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem paidTiny56_3_ok : Payments.tinyCheck 6 scheme56 (pool.extend plan 56) paidTiny56_3 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot6_233


namespace Levine.ChartWalshPrice.SignedPivot6_233

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem paidTiny56_3_paid : Payments.Paid rotation6 scheme56 (pool.extend plan 56) (Payments.tinyMask paidTiny56_3) :=
  Payments.tinyPaid paidTiny56_3 paidTiny56_3_ok

end Levine.ChartWalshPrice.SignedPivot6_233


namespace Levine.ChartWalshPrice.SignedPivot6_233

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def covered56 : ℕ := ((paidBulk56_0 ||| paidBulk56_1) ||| (paidBulk56_2 ||| (Payments.tinyMask paidTiny56_3)))

end Levine.ChartWalshPrice.SignedPivot6_233


namespace Levine.ChartWalshPrice.SignedPivot6_233

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem covered56_paid : Payments.Paid rotation6 scheme56 (pool.extend plan 56) covered56 :=
  (Payments.join (Payments.join paidBulk56_0_paid paidBulk56_1_paid) (Payments.join paidBulk56_2_paid paidTiny56_3_paid))

end Levine.ChartWalshPrice.SignedPivot6_233
