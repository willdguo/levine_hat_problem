import Levine.ChartWalshData.SignedPivot6_408AffineRest.Image054.Price1
import Levine.ChartWalshData.SignedPivot6_408AffineRest.Image054.Price19
import Levine.ChartWalshData.SignedPivot6_408AffineRest.Image054.Price9
import Levine.ChartWalshData.SignedPivot6_408AffineRest.Image054.Tiny
import Levine.ChartWalshAffinePartialPayments

namespace Levine.ChartWalshPrice.SignedPivot6_408.Image054
open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
open GraphCutSpan.Fixed.Symmetry
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
set_option exponentiation.threshold 524288

def seed : ℕ := (((mask1 ||| mask19) ||| mask9) ||| Payments.tinyMask rows)
theorem seed_paid : Payments.Paid rotation6 scheme54 (pool.extend plan 54) seed :=
  Payments.join (Payments.join (Payments.join paid1 paid19) paid9) tiny_paid
def lift0 : Lift 6 18 := ⟨⟨[1], [(8, 7), (7, 8), (8, 7), (5, 4), (4, 5), (5, 4), (2, 1), (1, 2), (2, 1)]⟩, [(16, 15), (15, 16), (16, 15), (13, 12), (12, 13), (13, 12), (11, 17), (10, 16), (10, 15), (10, 9), (9, 16), (9, 10), (10, 9), (8, 14), (7, 13), (7, 12), (7, 6), (6, 13), (6, 7), (7, 6), (4, 3), (3, 4), (4, 3), (1, 0), (0, 1), (1, 0)], []⟩

theorem scheme_ok : scheme54.valid 6 54 = true := by kernel_check_true
theorem basis_ok : readsBasis 6 scheme54 = true := by kernel_check_true
theorem reject : Star.Rejects 6 408 (pool.extend plan 54) 54 :=
  Star.rejects (Archive.dims6 408 (by decide) (by decide)) patterns6 plan pool
    (by decide +kernel) (Star.Pool.of_fast star_ok) valid 54
theorem seed_sealed : Sealed 6 408 scheme54 seed :=
  seal_partial rotation6_ok patterns6 scheme_ok basis_ok reject seed_paid

theorem moves_ok : [lift0].all (Lift.valid 408 scheme54) = true := by kernel_check_true
theorem closure_ok : complete seed [lift0] = true := by kernel_check_true
theorem redirected : Star.Redirect 6 408 (pool.extend plan 54) 54 :=
  redirect patterns6 scheme_ok seed_sealed moves_ok closure_ok

end Levine.ChartWalshPrice.SignedPivot6_408.Image054
