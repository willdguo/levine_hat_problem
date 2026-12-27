import Levine.ChartWalshData.SignedPivot6_383EndGroups.Group038

namespace Levine.ChartWalshPrice.SignedPivot6_383

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem paidTiny65_4_ok : Payments.tinyCheck 6 scheme65 (pool.extend plan 65) paidTiny65_4 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot6_383


namespace Levine.ChartWalshPrice.SignedPivot6_383

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem paidTiny65_4_paid : Payments.Paid rotation6 scheme65 (pool.extend plan 65) (Payments.tinyMask paidTiny65_4) :=
  Payments.tinyPaid paidTiny65_4 paidTiny65_4_ok

end Levine.ChartWalshPrice.SignedPivot6_383


namespace Levine.ChartWalshPrice.SignedPivot6_383

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def covered65 : ℕ := ((paidBulk65_0 ||| paidBulk65_1) ||| (paidBulk65_2 ||| ((Payments.tinyMask paidTiny65_3) ||| (Payments.tinyMask paidTiny65_4))))

end Levine.ChartWalshPrice.SignedPivot6_383


namespace Levine.ChartWalshPrice.SignedPivot6_383

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem covered65_paid : Payments.Paid rotation6 scheme65 (pool.extend plan 65) covered65 :=
  (Payments.join (Payments.join paidBulk65_0_paid paidBulk65_1_paid) (Payments.join paidBulk65_2_paid (Payments.join paidTiny65_3_paid paidTiny65_4_paid)))

end Levine.ChartWalshPrice.SignedPivot6_383

namespace Levine.ChartWalshPrice.SignedPivot6_383

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem rest65 : Payments.test 6 scheme65 guard addr65 65 covered65 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot6_383


namespace Levine.ChartWalshPrice.SignedPivot6_383

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem resolved65 : Star.Resolved 6 383 (pool.extend plan 65) guard 65 :=
  Payments.resolved (rot:=rotation6) rotation6_ok patterns6 scheme65 (pool.extend plan 65)
    guard addr65 65 covered65_paid rest65

end Levine.ChartWalshPrice.SignedPivot6_383
