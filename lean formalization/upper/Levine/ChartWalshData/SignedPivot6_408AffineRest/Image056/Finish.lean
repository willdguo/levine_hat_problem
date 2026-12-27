import Levine.ChartWalshData.SignedPivot6_408AffineRest.Image056.Price19
import Levine.ChartWalshData.SignedPivot6_408AffineRest.Image056.Price4
import Levine.ChartWalshData.SignedPivot6_408AffineRest.Image056.Price12
import Levine.ChartWalshData.SignedPivot6_408AffineRest.Image056.Tiny
import Levine.ChartWalshAffinePartialPayments

namespace Levine.ChartWalshPrice.SignedPivot6_408.Image056
open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
open GraphCutSpan.Fixed.Symmetry
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
set_option exponentiation.threshold 524288

def seed : ℕ := (((mask19 ||| mask4) ||| mask12) ||| Payments.tinyMask rows)
theorem seed_paid : Payments.Paid rotation6 scheme56 (pool.extend plan 56) seed :=
  Payments.join (Payments.join (Payments.join paid19 paid4) paid12) tiny_paid
def lift0 : Lift 6 18 := ⟨⟨[0, 2, 3, 1, 0, 2, 3, 1, 2, 3, 0, 1, 2, 3, 0], [(9, 8), (9, 7), (9, 5), (9, 4), (9, 0), (8, 6), (7, 6), (3, 2), (3, 1), (3, 0), (2, 1), (1, 2), (1, 0), (2, 1)]⟩, [(17, 5), (16, 17), (16, 4), (15, 17), (15, 3), (14, 16), (14, 15), (14, 2), (13, 17), (13, 1), (12, 17), (12, 0), (11, 17), (10, 17), (10, 16), (10, 11), (9, 17), (9, 15), (9, 11), (8, 16), (8, 15), (8, 14), (8, 10), (8, 9), (7, 17), (7, 13), (7, 11), (6, 17), (6, 12), (6, 11), (5, 17), (17, 5), (4, 17), (4, 16), (16, 4), (3, 17), (3, 15), (15, 3), (2, 16), (2, 15), (2, 14), (14, 2), (1, 17), (1, 13), (13, 1), (0, 17), (0, 12), (12, 0)], [11, 17]⟩

theorem scheme_ok : scheme56.valid 6 56 = true := by kernel_check_true
theorem basis_ok : readsBasis 6 scheme56 = true := by kernel_check_true
theorem reject : Star.Rejects 6 408 (pool.extend plan 56) 56 :=
  Star.rejects (Archive.dims6 408 (by decide) (by decide)) patterns6 plan pool
    (by decide +kernel) (Star.Pool.of_fast star_ok) valid 56
theorem seed_sealed : Sealed 6 408 scheme56 seed :=
  seal_partial rotation6_ok patterns6 scheme_ok basis_ok reject seed_paid

theorem moves_ok : [lift0].all (Lift.valid 408 scheme56) = true := by kernel_check_true
theorem closure_ok : complete seed [lift0] = true := by kernel_check_true
theorem redirected : Star.Redirect 6 408 (pool.extend plan 56) 56 :=
  redirect patterns6 scheme_ok seed_sealed moves_ok closure_ok

end Levine.ChartWalshPrice.SignedPivot6_408.Image056
