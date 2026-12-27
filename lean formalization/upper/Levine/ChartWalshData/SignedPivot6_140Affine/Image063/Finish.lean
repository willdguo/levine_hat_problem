import Levine.ChartWalshPartialPrices
import Levine.ChartWalshData.SignedPivot6_140Affine.Prefix011
import Levine.ChartWalshData.SignedPivot6_140Affine.Image063.Price5
import Levine.ChartWalshData.SignedPivot6_140Affine.Image063.Price1
import Levine.ChartWalshData.SignedPivot6_140Affine.Image063.Price12
import Levine.ChartWalshAffinePartialPayments

namespace Levine.ChartWalshPrice.SignedPivot6_140.Image063
open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
open GraphCutSpan.Fixed.Symmetry
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
set_option exponentiation.threshold 524288

def rows : Payments.Tiny := [(0, [32455, 48839, 52935, 52999, 74311, 102279, 114375, 118471, 122567, 127687, 130759, 130951, 135815, 167751, 179911, 184007, 192199, 193223, 196295, 196423, 200775, 201799, 202183, 202823, 203143, 204935, 205959, 206151, 206983, 207303, 242375]), (11, [46653, 47678, 74494, 86781, 90878, 100551, 100615, 102142, 129223, 129287, 135933, 152317, 156414, 165063, 165127, 167677, 193735, 193799, 213697, 213698, 220926, 225021, 225985, 225986, 226045, 226046]), (25, [242429, 242430])]
theorem tiny_ok : Payments.tinyCheck 6 scheme63 (pool.extend plan 63) rows = true := by kernel_check_true
theorem tiny_paid : Payments.Paid rotation6 scheme63 (pool.extend plan 63) (Payments.tinyMask rows) :=
  Payments.tinyPaid rows tiny_ok

end Levine.ChartWalshPrice.SignedPivot6_140.Image063

namespace Levine.ChartWalshPrice.SignedPivot6_140.Image063
open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
open GraphCutSpan.Fixed.Symmetry
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
set_option exponentiation.threshold 524288

def seed : ℕ := (((mask5 ||| mask1) ||| mask12) ||| Payments.tinyMask rows)
theorem seed_paid : Payments.Paid rotation6 scheme63 (pool.extend plan 63) seed :=
  Payments.join (Payments.join (Payments.join paid5 paid1) paid12) tiny_paid
def lift0 : Lift 6 18 := ⟨⟨[1], [(9, 8), (8, 9), (9, 8), (5, 4), (4, 5), (5, 4), (2, 1), (1, 2), (2, 1)]⟩, [(17, 16), (16, 17), (17, 16), (13, 12), (12, 13), (13, 12), (11, 10), (10, 11), (11, 10), (7, 6), (6, 7), (7, 6), (5, 4), (4, 5), (5, 4), (1, 0), (0, 1), (1, 0)], []⟩

theorem scheme_ok : scheme63.valid 6 63 = true := by kernel_check_true
theorem basis_ok : readsBasis 6 scheme63 = true := by kernel_check_true
theorem reject : Star.Rejects 6 140 (pool.extend plan 63) 63 :=
  Star.rejects (Archive.dims6 140 (by decide) (by decide)) patterns6 plan pool
    (by decide +kernel) (Star.Pool.of_fast star_ok) valid 63
theorem seed_sealed : Sealed 6 140 scheme63 seed :=
  seal_partial rotation6_ok patterns6 scheme_ok basis_ok reject seed_paid

theorem moves_ok : [lift0].all (Lift.valid 140 scheme63) = true := by kernel_check_true
theorem closure_ok : complete seed [lift0] = true := by kernel_check_true
theorem redirected : Star.Redirect 6 140 (pool.extend plan 63) 63 :=
  redirect patterns6 scheme_ok seed_sealed moves_ok closure_ok

end Levine.ChartWalshPrice.SignedPivot6_140.Image063
