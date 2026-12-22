import Levine.ChartWalshData.SignedPivot4_5253Parts.Part008

namespace Levine.ChartWalshPrice.SignedPivot4_5253

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem finished : Star.Tail (fun p =>
    (Star.test grid4.rotate plan pool guard hints bank p = true ∨
      Star.Resolved 4 5253 (pool.extend plan p) guard p) ∨ Star.Redirect 4 5253 (pool.extend plan p) p) 0 :=
    (Star.Tail.step (a:=0) (by decide) (Or.inl (Or.inl paidImage0))
      (Star.Tail.step (a:=1) (by decide) (Or.inl (Or.inr resolved1))
      (Star.Tail.step (a:=2) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=3) (by decide) (Or.inl (Or.inr resolved3))
      (Star.Tail.step (a:=4) (by decide) (Or.inr (Star.smaller descent1_ok (by kernel_check_true)))
      (Star.Tail.step (a:=5) (by decide) (Or.inr (Star.smaller descent1_ok (by kernel_check_true)))
      (Star.Tail.step (a:=6) (by decide) (Or.inl (Or.inr resolved6))
      (Star.Tail.step (a:=7) (by decide) (Or.inr (Star.smaller descent1_ok (by kernel_check_true)))
      (Star.Tail.step (a:=8) (by decide) (Or.inl (Or.inr resolved8))
      (Star.Tail.step (a:=9) (by decide) (Or.inr (Star.smaller descent0_ok (by kernel_check_true)))
      (Star.Tail.step (a:=10) (by decide) (Or.inr (Star.smaller descent1_ok (by kernel_check_true)))
      (Star.Tail.step (a:=11) (by decide) (Or.inl (Or.inr resolved11))
      (Star.Tail.step (a:=12) (by decide) (Or.inr (Star.smaller descent0_ok (by kernel_check_true)))
      (Star.Tail.step (a:=13) (by decide) (Or.inr (Star.smaller descent0_ok (by kernel_check_true)))
      (Star.Tail.step (a:=14) (by decide) (Or.inr (Star.smaller descent1_ok (by kernel_check_true)))
      (Star.Tail.step (a:=15) (by decide) (Or.inr (Star.smaller descent1_ok (by kernel_check_true)))
      (Star.Tail.step (a:=16) (by decide) (Or.inl (Or.inr resolved16))
      (Star.Tail.step (a:=17) (by decide) (Or.inr (Star.smaller descent1_ok (by kernel_check_true)))
      (Star.Tail.step (a:=18) (by decide) (Or.inl (Or.inr resolved18))
      (Star.Tail.step (a:=19) (by decide) (Or.inl (Or.inr resolved19))
      (Star.Tail.step (a:=20) (by decide) (Or.inr (Star.smaller descent1_ok (by kernel_check_true)))
      (Star.Tail.step (a:=21) (by decide) (Or.inr (Star.smaller descent1_ok (by kernel_check_true)))
      (Star.Tail.step (a:=22) (by decide) (Or.inr (Star.smaller descent1_ok (by kernel_check_true)))
      (Star.Tail.step (a:=23) (by decide) (Or.inl (Or.inr resolved23))
      (Star.Tail.step (a:=24) (by decide) (Or.inl (Or.inr resolved24))
      (Star.Tail.step (a:=25) (by decide) (Or.inr (Star.smaller descent0_ok (by kernel_check_true)))
      (Star.Tail.step (a:=26) (by decide) (Or.inl (Or.inr resolved26))
      (Star.Tail.step (a:=27) (by decide) (Or.inl (Or.inr resolved27))
      (Star.Tail.step (a:=28) (by decide) (Or.inr (Star.smaller descent1_ok (by kernel_check_true)))
      (Star.Tail.step (a:=29) (by decide) (Or.inr (Star.smaller descent0_ok (by kernel_check_true)))
      (Star.Tail.step (a:=30) (by decide) (Or.inr (Star.smaller descent0_ok (by kernel_check_true)))
      (Star.Tail.step (a:=31) (by decide) (Or.inr (Star.smaller descent0_ok (by kernel_check_true)))
      (Star.Tail.step (a:=32) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=33) (by decide) (Or.inr (Star.smaller descent0_ok (by kernel_check_true)))
      (Star.Tail.step (a:=34) (by decide) (Or.inr (Star.smaller descent0_ok (by kernel_check_true)))
      (Star.Tail.step (a:=35) (by decide) (Or.inr (Star.smaller descent1_ok (by kernel_check_true)))
      (Star.Tail.step (a:=36) (by decide) (Or.inl (Or.inr resolved36))
      (Star.Tail.step (a:=37) (by decide) (Or.inr (Star.smaller descent0_ok (by kernel_check_true)))
      (Star.Tail.step (a:=38) (by decide) (Or.inl (Or.inr resolved38))
      (Star.Tail.step (a:=39) (by decide) (Or.inr (Star.smaller descent1_ok (by kernel_check_true)))
      (Star.Tail.step (a:=40) (by decide) (Or.inr (Star.smaller descent1_ok (by kernel_check_true)))
      (Star.Tail.step (a:=41) (by decide) (Or.inr (Star.smaller descent1_ok (by kernel_check_true)))
      (Star.Tail.step (a:=42) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=43) (by decide) (Or.inr (Star.smaller descent1_ok (by kernel_check_true)))
      (Star.Tail.step (a:=44) (by decide) (Or.inr (Star.smaller descent1_ok (by kernel_check_true)))
      (Star.Tail.step (a:=45) (by decide) (Or.inr (Star.smaller descent1_ok (by kernel_check_true)))
      (Star.Tail.step (a:=46) (by decide) (Or.inr (Star.smaller descent1_ok (by kernel_check_true)))
      (Star.Tail.step (a:=47) (by decide) (Or.inr (Star.smaller descent1_ok (by kernel_check_true)))
      (Star.Tail.step (a:=48) (by decide) (Or.inr (Star.smaller descent1_ok (by kernel_check_true)))
      (Star.Tail.step (a:=49) (by decide) (Or.inr (Star.smaller descent1_ok (by kernel_check_true)))
      (Star.Tail.step (a:=50) (by decide) (Or.inr (Star.smaller descent1_ok (by kernel_check_true)))
      (Star.Tail.step (a:=51) (by decide) (Or.inl (Or.inl paidImage51))
      (Star.Tail.step (a:=52) (by decide) (Or.inl (Or.inl paidImage52))
      (Star.Tail.step (a:=53) (by decide) (Or.inl (Or.inl paidImage53))
      (Star.Tail.step (a:=54) (by decide) (Or.inl (Or.inl paidImage54))
      (Star.Tail.step (a:=55) (by decide) (Or.inl (Or.inl paidImage55))
      (Star.Tail.step (a:=56) (by decide) (Or.inl (Or.inl paidImage56))
      (Star.Tail.step (a:=57) (by decide) (Or.inl (Or.inl paidImage57))
      (Star.Tail.step (a:=58) (by decide) (Or.inl (Or.inl paidImage58))
      (Star.Tail.step (a:=59) (by decide) (Or.inl (Or.inl paidImage59))
      (Star.Tail.step (a:=60) (by decide) (Or.inl (Or.inl paidImage60))
      (Star.Tail.step (a:=61) (by decide) (Or.inl (Or.inl paidImage61))
      (Star.Tail.step (a:=62) (by decide) (Or.inl (Or.inl paidImage62))
      (Star.Tail.step (a:=63) (by decide) (Or.inl (Or.inl paidImage63))
      (Star.Tail.step (a:=64) (by decide) (Or.inl (Or.inl paidImage64))
      (Star.Tail.step (a:=65) (by decide) (Or.inl (Or.inl paidImage65))
      (Star.Tail.step (a:=66) (by decide) (Or.inl (Or.inl paidImage66))
      Star.Tail.done)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))


end Levine.ChartWalshPrice.SignedPivot4_5253
