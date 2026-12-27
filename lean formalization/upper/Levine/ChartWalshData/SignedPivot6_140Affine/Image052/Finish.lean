import Levine.ChartWalshPartialPrices
import Levine.ChartWalshData.SignedPivot6_140Affine.Prefix011
import Levine.ChartWalshData.SignedPivot6_140Affine.Image052.Price1
import Levine.ChartWalshData.SignedPivot6_140Affine.Image052.Price13
import Levine.ChartWalshData.SignedPivot6_140Affine.Image052.Price2
import Levine.ChartWalshAffinePartialPayments

namespace Levine.ChartWalshPrice.SignedPivot6_140.Image052
open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
open GraphCutSpan.Fixed.Symmetry
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
set_option exponentiation.threshold 524288

def rows : Payments.Tiny := [(11, [47677, 52413, 54718, 58813, 60283, 77117, 77310, 77757, 81470, 86973, 86974, 93755, 97597, 103166, 108285, 153341, 159614, 160510, 162237, 164797, 167869, 175421, 177086, 183806, 187963, 187966, 195842, 195901, 201917, 214461, 215874, 216062, 243582, 243965]), (5, [21438, 90363, 94078, 102023, 102215, 126141, 130695, 167559, 188359, 196231, 242622, 255867]), (12, [102907, 105854, 175623, 176071, 187906, 187911, 196098, 196226]), (14, [40834, 129153, 129729, 130881, 196417, 196482, 215745]), (19, [121026]), (20, [167751])]
theorem tiny_ok : Payments.tinyCheck 6 scheme52 (pool.extend plan 52) rows = true := by kernel_check_true
theorem tiny_paid : Payments.Paid rotation6 scheme52 (pool.extend plan 52) (Payments.tinyMask rows) :=
  Payments.tinyPaid rows tiny_ok

end Levine.ChartWalshPrice.SignedPivot6_140.Image052

namespace Levine.ChartWalshPrice.SignedPivot6_140.Image052
open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
open GraphCutSpan.Fixed.Symmetry
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
set_option exponentiation.threshold 524288

def seed : ℕ := (((mask1 ||| mask13) ||| mask2) ||| Payments.tinyMask rows)
theorem seed_paid : Payments.Paid rotation6 scheme52 (pool.extend plan 52) seed :=
  Payments.join (Payments.join (Payments.join paid1 paid13) paid2) tiny_paid

theorem all_ok : Payments.test 6 scheme52 guard addr52 52 seed = true := by kernel_check_true
theorem resolved : Star.Resolved 6 140 (pool.extend plan 52) guard 52 :=
  Payments.resolved (rot:=rotation6) rotation6_ok patterns6 scheme52 (pool.extend plan 52)
    guard addr52 52 seed_paid all_ok
theorem redirected : Star.Redirect 6 140 (pool.extend plan 52) 52 :=
  Star.Redirect.other guard_ok resolved

end Levine.ChartWalshPrice.SignedPivot6_140.Image052
