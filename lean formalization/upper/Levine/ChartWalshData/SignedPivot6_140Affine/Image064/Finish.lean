import Levine.ChartWalshPartialPrices
import Levine.ChartWalshData.SignedPivot6_140Affine.Prefix011
import Levine.ChartWalshData.SignedPivot6_140Affine.Image064.Price1
import Levine.ChartWalshData.SignedPivot6_140Affine.Image064.Price10
import Levine.ChartWalshData.SignedPivot6_140Affine.Image064.Price2
import Levine.ChartWalshAffinePartialPayments

namespace Levine.ChartWalshPrice.SignedPivot6_140.Image064
open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
open GraphCutSpan.Fixed.Symmetry
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
set_option exponentiation.threshold 524288

def rows : Payments.Tiny := [(5, [7677, 28359, 28423, 41725, 57287, 70397, 75006, 76926, 90237, 100935, 101255, 105346, 114114, 129159, 129607, 129927, 143303, 144957, 145339, 145597, 155591, 169479, 169927, 171778, 180989, 180990, 181314, 181954, 183229, 185537, 189959, 190407, 212094, 227010, 230023, 242557, 258695, 260231, 260423]), (12, [56839, 89726, 89915, 142855, 155143, 171906, 180098, 231559, 231751]), (6, [100487, 100679, 129351]), (14, [77633, 251073])]
theorem tiny_ok : Payments.tinyCheck 6 scheme64 (pool.extend plan 64) rows = true := by kernel_check_true
theorem tiny_paid : Payments.Paid rotation6 scheme64 (pool.extend plan 64) (Payments.tinyMask rows) :=
  Payments.tinyPaid rows tiny_ok

end Levine.ChartWalshPrice.SignedPivot6_140.Image064

namespace Levine.ChartWalshPrice.SignedPivot6_140.Image064
open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
open GraphCutSpan.Fixed.Symmetry
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
set_option exponentiation.threshold 524288

def seed : ℕ := (((mask1 ||| mask10) ||| mask2) ||| Payments.tinyMask rows)
theorem seed_paid : Payments.Paid rotation6 scheme64 (pool.extend plan 64) seed :=
  Payments.join (Payments.join (Payments.join paid1 paid10) paid2) tiny_paid

theorem all_ok : Payments.test 6 scheme64 guard addr64 64 seed = true := by kernel_check_true
theorem resolved : Star.Resolved 6 140 (pool.extend plan 64) guard 64 :=
  Payments.resolved (rot:=rotation6) rotation6_ok patterns6 scheme64 (pool.extend plan 64)
    guard addr64 64 seed_paid all_ok
theorem redirected : Star.Redirect 6 140 (pool.extend plan 64) 64 :=
  Star.Redirect.other guard_ok resolved

end Levine.ChartWalshPrice.SignedPivot6_140.Image064
