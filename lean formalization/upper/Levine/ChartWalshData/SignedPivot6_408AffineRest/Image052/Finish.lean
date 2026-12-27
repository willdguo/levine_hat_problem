import Levine.ChartWalshData.SignedPivot6_408AffineRest.Image052.Price19
import Levine.ChartWalshData.SignedPivot6_408AffineRest.Image052.Price2
import Levine.ChartWalshData.SignedPivot6_408AffineRest.Image052.Price3
import Levine.ChartWalshData.SignedPivot6_408AffineRest.Image052.Price8
import Levine.ChartWalshData.SignedPivot6_408AffineRest.Image052.Tiny
import Levine.ChartWalshAffinePartialPayments

namespace Levine.ChartWalshPrice.SignedPivot6_408.Image052
open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
open GraphCutSpan.Fixed.Symmetry
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
set_option exponentiation.threshold 524288

def seed : ℕ := ((((mask19 ||| mask2) ||| mask3) ||| mask8) ||| Payments.tinyMask rows)
theorem seed_paid : Payments.Paid rotation6 scheme52 (pool.extend plan 52) seed :=
  Payments.join (Payments.join (Payments.join (Payments.join paid19 paid2) paid3) paid8) tiny_paid

theorem all_ok : Payments.test 6 scheme52 guard addr52 52 seed = true := by kernel_check_true
theorem resolved : Star.Resolved 6 408 (pool.extend plan 52) guard 52 :=
  Payments.resolved (rot:=rotation6) rotation6_ok patterns6 scheme52 (pool.extend plan 52)
    guard addr52 52 seed_paid all_ok
theorem redirected : Star.Redirect 6 408 (pool.extend plan 52) 52 :=
  Star.Redirect.other guard_ok resolved

end Levine.ChartWalshPrice.SignedPivot6_408.Image052
