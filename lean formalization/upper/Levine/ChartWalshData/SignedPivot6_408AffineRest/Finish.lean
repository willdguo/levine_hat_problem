import Levine.ChartWalshData.SignedPivot6_408Image51Pilot.Affine.Finish
import Levine.ChartWalshData.SignedPivot6_408AffineRest.Image052.Finish
import Levine.ChartWalshData.SignedPivot6_408AffineRest.Image054.Finish
import Levine.ChartWalshData.SignedPivot6_408AffineRest.Image055.Finish
import Levine.ChartWalshData.SignedPivot6_408AffineRest.Image056.Finish
import Levine.ChartWalshData.SignedPivot6_408AffineRest.Image058.Finish
import Levine.ChartWalshData.SignedPivot6_408AffineRest.Image063.Finish
import Levine.ChartWalshData.SignedPivot6_408AffineRest.Image064.Finish
import Levine.ChartWalshData.SignedPivot6_408AffineRest.Low064
import Levine.ChartWalshData.SignedPivot6_408AffineRest.Low065
import Levine.ChartWalshData.SignedPivot6_408AffineRest.Low066
import Levine.ChartWalshData.SignedPivot6_408AffineRest.Low067
import Levine.ChartWalshData.SignedPivot6_408AffineRest.Low068
import Levine.ChartWalshData.SignedPivot6_408AffineRest.Descents

namespace Levine.ChartWalshPrice.SignedPivot6_408

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem finished : Star.Tail (fun p =>
    (Star.test rotation6 plan pool guard hints bank p = true ∨
      Star.Resolved 6 408 (pool.extend plan p) guard p) ∨ Star.Redirect 6 408 (pool.extend plan p) p) 0 :=
    (Star.Tail.step (a:=0) (by decide) (Or.inl (Or.inl paidImage0))
      (Star.Tail.step (a:=1) (by decide) (Or.inl (Or.inl paidImage1))
      (Star.Tail.step (a:=2) (by decide) (Or.inl (Or.inl paidImage2))
      (Star.Tail.step (a:=3) (by decide) (Or.inl (Or.inl paidImage3))
      (Star.Tail.step (a:=4) (by decide) (Or.inr (Star.smaller descent0_ok (by kernel_check_true)))
      (Star.Tail.step (a:=5) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=6) (by decide) (Or.inl (Or.inl paidImage6))
      (Star.Tail.step (a:=7) (by decide) (Or.inl (Or.inl paidImage7))
      (Star.Tail.step (a:=8) (by decide) (Or.inl (Or.inl paidImage8))
      (Star.Tail.step (a:=9) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=10) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=11) (by decide) (Or.inl (Or.inl paidImage11))
      (Star.Tail.step (a:=12) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=13) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=14) (by decide) (Or.inl (Or.inl paidImage14))
      (Star.Tail.step (a:=15) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=16) (by decide) (Or.inl (Or.inl paidImage16))
      (Star.Tail.step (a:=17) (by decide) (Or.inr (Star.smaller descent0_ok (by kernel_check_true)))
      (Star.Tail.step (a:=18) (by decide) (Or.inl (Or.inl paidImage18))
      (Star.Tail.step (a:=19) (by decide) (Or.inl (Or.inl paidImage19))
      (Star.Tail.step (a:=20) (by decide) (Or.inl (Or.inl paidImage20))
      (Star.Tail.step (a:=21) (by decide) (Or.inr (Star.smaller descent0_ok (by kernel_check_true)))
      (Star.Tail.step (a:=22) (by decide) (Or.inl (Or.inl paidImage22))
      (Star.Tail.step (a:=23) (by decide) (Or.inl (Or.inl paidImage23))
      (Star.Tail.step (a:=24) (by decide) (Or.inl (Or.inl paidImage24))
      (Star.Tail.step (a:=25) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=26) (by decide) (Or.inl (Or.inl paidImage26))
      (Star.Tail.step (a:=27) (by decide) (Or.inl (Or.inl paidImage27))
      (Star.Tail.step (a:=28) (by decide) (Or.inl (Or.inl paidImage28))
      (Star.Tail.step (a:=29) (by decide) (Or.inr (Star.smaller descent0_ok (by kernel_check_true)))
      (Star.Tail.step (a:=30) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=31) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=32) (by decide) (Or.inr (Star.smaller descent1_ok (by kernel_check_true)))
      (Star.Tail.step (a:=33) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=34) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=35) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=36) (by decide) (Or.inl (Or.inl paidImage36))
      (Star.Tail.step (a:=37) (by decide) (Or.inr (Star.smaller descent0_ok (by kernel_check_true)))
      (Star.Tail.step (a:=38) (by decide) (Or.inl (Or.inl paidImage38))
      (Star.Tail.step (a:=39) (by decide) (Or.inl (Or.inl paidImage39))
      (Star.Tail.step (a:=40) (by decide) (Or.inl (Or.inl paidImage40))
      (Star.Tail.step (a:=41) (by decide) (Or.inl (Or.inl paidImage41))
      (Star.Tail.step (a:=42) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=43) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=44) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=45) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=46) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=47) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=48) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=49) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=50) (by decide) (Or.inl (Or.inl paidImage50))
      (Star.Tail.step (a:=51) (by decide) (Or.inr Affine.redirected51)
      (Star.Tail.step (a:=52) (by decide) (Or.inr Image052.redirected)
      (Star.Tail.step (a:=53) (by decide) (Or.inr (Star.smaller descent0_ok (by kernel_check_true)))
      (Star.Tail.step (a:=54) (by decide) (Or.inr Image054.redirected)
      (Star.Tail.step (a:=55) (by decide) (Or.inr Image055.redirected)
      (Star.Tail.step (a:=56) (by decide) (Or.inr Image056.redirected)
      (Star.Tail.step (a:=57) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=58) (by decide) (Or.inr Image058.redirected)
      (Star.Tail.step (a:=59) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=60) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=61) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=62) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=63) (by decide) (Or.inr Image063.redirected)
      (Star.Tail.step (a:=64) (by decide) (Or.inr Image064.redirected)
      (Star.Tail.step (a:=65) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=66) (by decide) (Or.inl (Or.inl paidImage66))
      Star.Tail.done)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))

end Levine.ChartWalshPrice.SignedPivot6_408


namespace Levine.ChartWalshPrice.SignedPivot6_408

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem checked : PhysicalChartRanks.Checked (Archive.basis 6 408) :=
  Star.checked_of_descent (Archive.dims6 408 (by decide) (by decide))
    patterns6 plan pool guard hints (by decide +kernel) (Star.Pool.of_fast star_ok) valid guard_ok
    (rot:=rotation6) rotation6_ok bank (fun p => finished p (Nat.zero_le _))

end Levine.ChartWalshPrice.SignedPivot6_408
