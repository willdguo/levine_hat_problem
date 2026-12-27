import Levine.ChartWalshPartialPrices
import Levine.ChartWalshData.SignedPivot6_140Affine.Prefix011
import Levine.ChartWalshData.SignedPivot6_140Affine.Image051.Price0
import Levine.ChartWalshData.SignedPivot6_140Affine.Image051.Price1
import Levine.ChartWalshData.SignedPivot6_140Affine.Image051.Price11
import Levine.ChartWalshData.SignedPivot6_140Affine.Image051.Price12
import Levine.ChartWalshAffinePartialPayments

namespace Levine.ChartWalshPrice.SignedPivot6_140.Image051
open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
open GraphCutSpan.Fixed.Symmetry
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
set_option exponentiation.threshold 524288

def rows : Payments.Tiny := [(10, [29179, 31803, 47547, 54717, 55037, 55741, 56061, 57085, 71367, 75463, 76798, 86779, 86974, 87815, 89275, 89915, 89979, 91911, 111550, 129149, 141117, 147265, 152510, 177086, 178247, 178311, 181374, 182599, 182663, 191675, 192321, 192379, 197115, 200445, 202619, 203195, 242622, 244798, 245569, 248251, 255170, 255810, 255867, 256443, 257730]), (2, [43079, 74311, 77575, 81729, 81794, 89799, 200455, 229063, 244103, 245191, 247879, 248839, 252097, 256194]), (13, [43399, 77511, 86599, 89863, 243783, 248199]), (14, [48955, 225089, 229121, 243521, 249282, 257346]), (4, [53693, 200391, 229127, 246523]), (3, [21438, 249287]), (16, [192194, 244743])]
theorem tiny_ok : Payments.tinyCheck 6 scheme51 (pool.extend plan 51) rows = true := by kernel_check_true
theorem tiny_paid : Payments.Paid rotation6 scheme51 (pool.extend plan 51) (Payments.tinyMask rows) :=
  Payments.tinyPaid rows tiny_ok

end Levine.ChartWalshPrice.SignedPivot6_140.Image051

namespace Levine.ChartWalshPrice.SignedPivot6_140.Image051
open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
open GraphCutSpan.Fixed.Symmetry
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
set_option exponentiation.threshold 524288

def seed : ℕ := ((((mask0 ||| mask1) ||| mask11) ||| mask12) ||| Payments.tinyMask rows)
theorem seed_paid : Payments.Paid rotation6 scheme51 (pool.extend plan 51) seed :=
  Payments.join (Payments.join (Payments.join (Payments.join paid0 paid1) paid11) paid12) tiny_paid
def lift0 : Lift 6 18 := ⟨⟨[1], [(9, 8), (8, 9), (9, 8), (5, 4), (4, 5), (5, 4), (2, 1), (1, 2), (2, 1)]⟩, [(17, 10), (16, 11), (15, 9), (14, 8), (13, 6), (12, 7), (11, 16), (16, 11), (10, 17), (17, 10), (9, 15), (15, 9), (8, 14), (14, 8), (7, 12), (12, 7), (6, 13), (13, 6), (5, 4), (4, 5), (5, 4), (1, 0), (0, 1), (1, 0)], []⟩

theorem scheme_ok : scheme51.valid 6 51 = true := by kernel_check_true
theorem basis_ok : readsBasis 6 scheme51 = true := by kernel_check_true
theorem reject : Star.Rejects 6 140 (pool.extend plan 51) 51 :=
  Star.rejects (Archive.dims6 140 (by decide) (by decide)) patterns6 plan pool
    (by decide +kernel) (Star.Pool.of_fast star_ok) valid 51
theorem seed_sealed : Sealed 6 140 scheme51 seed :=
  seal_partial rotation6_ok patterns6 scheme_ok basis_ok reject seed_paid

theorem moves_ok : [lift0].all (Lift.valid 140 scheme51) = true := by kernel_check_true
theorem closure_ok : complete seed [lift0] = true := by kernel_check_true
theorem redirected : Star.Redirect 6 140 (pool.extend plan 51) 51 :=
  redirect patterns6 scheme_ok seed_sealed moves_ok closure_ok

end Levine.ChartWalshPrice.SignedPivot6_140.Image051
