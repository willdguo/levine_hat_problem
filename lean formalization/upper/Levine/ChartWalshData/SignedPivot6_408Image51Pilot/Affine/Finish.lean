import Levine.ChartWalshData.SignedPivot6_408Image51Pilot.Affine.Price19
import Levine.ChartWalshData.SignedPivot6_408Image51Pilot.Affine.Price2
import Levine.ChartWalshData.SignedPivot6_408Image51Pilot.Affine.Tiny
import Levine.ChartWalshAffinePartialPayments

namespace Levine.ChartWalshPrice.SignedPivot6_408.Affine
open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
open GraphCutSpan.Fixed.Symmetry
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
set_option exponentiation.threshold 524288

def seed : ℕ := mask19 ||| mask2 ||| Payments.tinyMask rows
theorem seed_paid : Payments.Paid rotation6 scheme51 (pool.extend plan 51) seed :=
  Payments.join (Payments.join paid19 paid2) tiny_paid

def lift51 : Lift 6 18 := ⟨⟨[1], [(8, 7), (7, 8), (8, 7), (5, 4), (4, 5), (5, 4), (2, 1), (1, 2), (2, 1)]⟩, [(17, 11), (16, 9), (15, 10), (14, 8), (13, 6), (12, 7), (11, 17), (17, 11), (10, 15), (15, 10), (9, 16), (16, 9), (8, 14), (14, 8), (7, 12), (12, 7), (6, 13), (13, 6), (4, 3), (3, 4), (4, 3), (1, 0), (0, 1), (1, 0)], []⟩
theorem scheme_ok : scheme51.valid 6 51 = true := by kernel_check_true
theorem basis_ok : readsBasis 6 scheme51 = true := by kernel_check_true
theorem reject51 : Star.Rejects 6 408 (pool.extend plan 51) 51 :=
  Star.rejects (Archive.dims6 408 (by decide) (by decide)) patterns6 plan pool
    (by decide +kernel) (Star.Pool.of_fast star_ok) valid 51
theorem seed_sealed : Sealed 6 408 scheme51 seed :=
  seal_partial rotation6_ok patterns6 scheme_ok basis_ok reject51 seed_paid
theorem moves_ok : [lift51].all (Lift.valid 408 scheme51) = true := by kernel_check_true
theorem closure_ok : complete seed [lift51] = true := by kernel_check_true
theorem redirected51 : Star.Redirect 6 408 (pool.extend plan 51) 51 :=
  redirect patterns6 scheme_ok seed_sealed moves_ok closure_ok

end Levine.ChartWalshPrice.SignedPivot6_408.Affine
