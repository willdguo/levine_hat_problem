import Levine.ChartWalshPartialPrices
import Levine.ChartWalshData.SignedPivot6_140Affine.Prefix011
import Levine.ChartWalshData.SignedPivot6_140Affine.Image054.Price5
import Levine.ChartWalshData.SignedPivot6_140Affine.Image054.Price12
import Levine.ChartWalshAffinePartialPayments

namespace Levine.ChartWalshPrice.SignedPivot6_140.Image054
open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
open GraphCutSpan.Fixed.Symmetry
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
set_option exponentiation.threshold 524288

def rows : Payments.Tiny := [(0, [7421, 32073, 32455, 32642, 48839, 65345, 65403, 81729, 90043, 111099, 114555, 122754, 153085, 153147, 163527, 180731, 181314, 184007, 200391, 201474, 201666, 203262, 204030, 204170, 204674, 204731, 209403, 213499, 238017, 238075, 241473, 242171, 246267, 249543, 250817, 254402, 254459, 254721, 256129, 256571]), (10, [7547, 32123, 48894, 55870, 81661, 88638, 91709, 102142, 181819, 182205, 193665, 197319, 200445, 201595, 203646, 204219, 215611, 216507, 242375, 246715, 255549, 256066]), (11, [181767, 215559])]
theorem tiny_ok : Payments.tinyCheck 6 scheme54 (pool.extend plan 54) rows = true := by kernel_check_true
theorem tiny_paid : Payments.Paid rotation6 scheme54 (pool.extend plan 54) (Payments.tinyMask rows) :=
  Payments.tinyPaid rows tiny_ok

end Levine.ChartWalshPrice.SignedPivot6_140.Image054

namespace Levine.ChartWalshPrice.SignedPivot6_140.Image054
open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
open GraphCutSpan.Fixed.Symmetry
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
set_option exponentiation.threshold 524288

def seed : ℕ := ((mask5 ||| mask12) ||| Payments.tinyMask rows)
theorem seed_paid : Payments.Paid rotation6 scheme54 (pool.extend plan 54) seed :=
  Payments.join (Payments.join paid5 paid12) tiny_paid
def lift0 : Lift 6 18 := ⟨⟨[1], [(9, 8), (8, 9), (9, 8), (5, 4), (4, 5), (5, 4), (2, 1), (1, 2), (2, 1)]⟩, [(17, 16), (16, 17), (17, 16), (13, 12), (12, 13), (13, 12), (11, 17), (11, 16), (11, 10), (10, 17), (10, 11), (11, 10), (9, 15), (8, 14), (7, 13), (7, 12), (7, 6), (6, 13), (6, 7), (7, 6), (5, 4), (4, 5), (5, 4), (1, 0), (0, 1), (1, 0)], []⟩

theorem scheme_ok : scheme54.valid 6 54 = true := by kernel_check_true
theorem basis_ok : readsBasis 6 scheme54 = true := by kernel_check_true
theorem reject : Star.Rejects 6 140 (pool.extend plan 54) 54 :=
  Star.rejects (Archive.dims6 140 (by decide) (by decide)) patterns6 plan pool
    (by decide +kernel) (Star.Pool.of_fast star_ok) valid 54
theorem seed_sealed : Sealed 6 140 scheme54 seed :=
  seal_partial rotation6_ok patterns6 scheme_ok basis_ok reject seed_paid

theorem moves_ok : [lift0].all (Lift.valid 140 scheme54) = true := by kernel_check_true
theorem closure_ok : complete seed [lift0] = true := by kernel_check_true
theorem redirected : Star.Redirect 6 140 (pool.extend plan 54) 54 :=
  redirect patterns6 scheme_ok seed_sealed moves_ok closure_ok

end Levine.ChartWalshPrice.SignedPivot6_140.Image054
