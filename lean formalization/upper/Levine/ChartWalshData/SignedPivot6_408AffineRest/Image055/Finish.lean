import Levine.ChartWalshData.SignedPivot6_408AffineRest.Image055.Price1
import Levine.ChartWalshData.SignedPivot6_408AffineRest.Image055.Price19
import Levine.ChartWalshData.SignedPivot6_408AffineRest.Image055.Price2
import Levine.ChartWalshData.SignedPivot6_408AffineRest.Image055.Tiny
import Levine.ChartWalshAffinePartialPayments

namespace Levine.ChartWalshPrice.SignedPivot6_408.Image055
open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
open GraphCutSpan.Fixed.Symmetry
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
set_option exponentiation.threshold 524288

def seed : ℕ := (((mask1 ||| mask19) ||| mask2) ||| Payments.tinyMask rows)
theorem seed_paid : Payments.Paid rotation6 scheme55 (pool.extend plan 55) seed :=
  Payments.join (Payments.join (Payments.join paid1 paid19) paid2) tiny_paid
def lift0 : Lift 6 18 := ⟨⟨[1], [(8, 7), (7, 8), (8, 7), (5, 4), (4, 5), (5, 4), (2, 1), (1, 2), (2, 1)]⟩, [(16, 15), (15, 16), (16, 15), (13, 12), (12, 13), (13, 12), (11, 5), (10, 3), (9, 4), (8, 2), (7, 0), (6, 1), (5, 11), (11, 5), (4, 9), (9, 4), (3, 10), (10, 3), (2, 8), (8, 2), (1, 6), (6, 1), (0, 7), (7, 0)], []⟩

theorem scheme_ok : scheme55.valid 6 55 = true := by kernel_check_true
theorem basis_ok : readsBasis 6 scheme55 = true := by kernel_check_true
theorem reject : Star.Rejects 6 408 (pool.extend plan 55) 55 :=
  Star.rejects (Archive.dims6 408 (by decide) (by decide)) patterns6 plan pool
    (by decide +kernel) (Star.Pool.of_fast star_ok) valid 55
theorem seed_sealed : Sealed 6 408 scheme55 seed :=
  seal_partial rotation6_ok patterns6 scheme_ok basis_ok reject seed_paid

theorem moves_ok : [lift0].all (Lift.valid 408 scheme55) = true := by kernel_check_true
theorem closure_ok : complete seed [lift0] = true := by kernel_check_true
theorem redirected : Star.Redirect 6 408 (pool.extend plan 55) 55 :=
  redirect patterns6 scheme_ok seed_sealed moves_ok closure_ok

end Levine.ChartWalshPrice.SignedPivot6_408.Image055
