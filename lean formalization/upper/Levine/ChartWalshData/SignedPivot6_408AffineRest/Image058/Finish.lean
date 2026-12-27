import Levine.ChartWalshData.SignedPivot6_408AffineRest.Image058.Price1
import Levine.ChartWalshData.SignedPivot6_408AffineRest.Image058.Price9
import Levine.ChartWalshData.SignedPivot6_408AffineRest.Image058.Price20
import Levine.ChartWalshData.SignedPivot6_408AffineRest.Image058.Tiny
import Levine.ChartWalshAffinePartialPayments

namespace Levine.ChartWalshPrice.SignedPivot6_408.Image058
open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
open GraphCutSpan.Fixed.Symmetry
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
set_option exponentiation.threshold 524288

def seed : ℕ := (((mask1 ||| mask9) ||| mask20) ||| Payments.tinyMask rows)
theorem seed_paid : Payments.Paid rotation6 scheme58 (pool.extend plan 58) seed :=
  Payments.join (Payments.join (Payments.join paid1 paid9) paid20) tiny_paid
def lift0 : Lift 6 18 := ⟨⟨[1], [(8, 7), (7, 8), (8, 7), (5, 4), (4, 5), (5, 4), (2, 1), (1, 2), (2, 1)]⟩, [(16, 15), (15, 16), (16, 15), (13, 12), (12, 13), (13, 12), (11, 5), (10, 3), (9, 4), (8, 2), (7, 0), (6, 1), (5, 11), (11, 5), (4, 9), (9, 4), (3, 10), (10, 3), (2, 8), (8, 2), (1, 6), (6, 1), (0, 7), (7, 0)], []⟩
def lift1 : Lift 6 18 := ⟨⟨[0, 2, 3, 1, 0, 2, 3, 1, 2, 3, 0, 1, 2, 3, 0], [(9, 8), (9, 7), (9, 5), (9, 4), (9, 0), (8, 6), (7, 6), (3, 2), (3, 1), (3, 0), (2, 1), (1, 2), (1, 0), (2, 1)]⟩, [(16, 17), (15, 17), (14, 16), (14, 15), (13, 17), (12, 17), (10, 11), (9, 11), (8, 10), (8, 9), (7, 11), (6, 11), (4, 5), (3, 5), (2, 4), (2, 3), (1, 5), (0, 5)], [5, 11]⟩

theorem scheme_ok : scheme58.valid 6 58 = true := by kernel_check_true
theorem basis_ok : readsBasis 6 scheme58 = true := by kernel_check_true
theorem reject : Star.Rejects 6 408 (pool.extend plan 58) 58 :=
  Star.rejects (Archive.dims6 408 (by decide) (by decide)) patterns6 plan pool
    (by decide +kernel) (Star.Pool.of_fast star_ok) valid 58
theorem seed_sealed : Sealed 6 408 scheme58 seed :=
  seal_partial rotation6_ok patterns6 scheme_ok basis_ok reject seed_paid

theorem moves_ok : [lift0, lift1].all (Lift.valid 408 scheme58) = true := by kernel_check_true
theorem closure_ok : complete seed [lift0, lift1] = true := by kernel_check_true
theorem redirected : Star.Redirect 6 408 (pool.extend plan 58) 58 :=
  redirect patterns6 scheme_ok seed_sealed moves_ok closure_ok

end Levine.ChartWalshPrice.SignedPivot6_408.Image058
