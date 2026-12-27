import Levine.ChartWalshData.SignedPivot6_408AffineRest.Image064.Price8
import Levine.ChartWalshData.SignedPivot6_408AffineRest.Image064.Price19
import Levine.ChartWalshData.SignedPivot6_408AffineRest.Image064.Price3
import Levine.ChartWalshData.SignedPivot6_408AffineRest.Image064.Tiny
import Levine.ChartWalshAffinePartialPayments

namespace Levine.ChartWalshPrice.SignedPivot6_408.Image064
open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
open GraphCutSpan.Fixed.Symmetry
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
set_option exponentiation.threshold 524288

def seed : ℕ := (((mask8 ||| mask19) ||| mask3) ||| Payments.tinyMask rows)
theorem seed_paid : Payments.Paid rotation6 scheme64 (pool.extend plan 64) seed :=
  Payments.join (Payments.join (Payments.join paid8 paid19) paid3) tiny_paid
def lift0 : Lift 6 18 := ⟨⟨[0, 2, 3, 1, 0, 2, 3, 1, 2, 3, 0, 1, 2, 3, 0], [(9, 8), (9, 7), (9, 5), (9, 4), (9, 0), (8, 6), (7, 6), (3, 2), (3, 1), (3, 0), (2, 1), (1, 2), (1, 0), (2, 1)]⟩, [(17, 11), (16, 17), (16, 10), (15, 17), (15, 9), (14, 16), (14, 15), (14, 8), (13, 17), (13, 7), (12, 17), (12, 6), (11, 17), (11, 5), (17, 11), (10, 17), (10, 16), (10, 4), (16, 10), (9, 17), (9, 15), (9, 3), (15, 9), (8, 16), (8, 15), (8, 14), (8, 2), (14, 8), (7, 17), (7, 13), (7, 1), (13, 7), (6, 17), (6, 12), (6, 0), (12, 6), (4, 5), (3, 5), (2, 4), (2, 3), (1, 5), (0, 5)], [5]⟩

theorem scheme_ok : scheme64.valid 6 64 = true := by kernel_check_true
theorem basis_ok : readsBasis 6 scheme64 = true := by kernel_check_true
theorem reject : Star.Rejects 6 408 (pool.extend plan 64) 64 :=
  Star.rejects (Archive.dims6 408 (by decide) (by decide)) patterns6 plan pool
    (by decide +kernel) (Star.Pool.of_fast star_ok) valid 64
theorem seed_sealed : Sealed 6 408 scheme64 seed :=
  seal_partial rotation6_ok patterns6 scheme_ok basis_ok reject seed_paid

theorem moves_ok : [lift0].all (Lift.valid 408 scheme64) = true := by kernel_check_true
theorem closure_ok : complete seed [lift0] = true := by kernel_check_true
theorem redirected : Star.Redirect 6 408 (pool.extend plan 64) 64 :=
  redirect patterns6 scheme_ok seed_sealed moves_ok closure_ok

end Levine.ChartWalshPrice.SignedPivot6_408.Image064
