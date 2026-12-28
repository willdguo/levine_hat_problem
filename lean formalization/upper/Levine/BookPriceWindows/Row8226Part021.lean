import Levine.BookPairClassNumbers.Part073
import Levine.BookPairPriceData.Part073
import Levine.BookPairProjectedBatch
import Levine.ResidualTransfers.WindowRanges

namespace Levine.BookPair.IntegerChecks

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false


private theorem join_windows {n : Nat} {a : Fin 3} {b : Int} {L : PriceSearch.PriceLedger}
    {step j : Nat}
    (x : Projected.window n a b L step (2*j) = true)
    (y : Projected.window n a b L step (2*j+1) = true) :
    Projected.window n a b L (2*step) j = true := by
  simp only [Projected.window, List.all_eq_true, List.mem_range] at x y ⊢
  intro i hi
  by_cases h : i < step
  · rw [show 2*step*j = step*(2*j) by rw [Nat.mul_comm 2 step, Nat.mul_assoc]]
    exact x i h
  · rw [show 2*step*j+i = step*(2*j+1)+(i-step) by
          rw [Nat.mul_add, Nat.mul_one, ← Nat.mul_assoc, Nat.mul_comm step 2]
          omega]
    exact y (i-step) (by omega)


private theorem batch8226Part021_initial : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 882 0 = true := rfl
private theorem batch8226Part021_window0_piece3528 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3528=true := by kernel_check_true
private theorem batch8226Part021_window0_piece3529 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3529=true := by kernel_check_true
private theorem batch8226Part021_window0_piece3530 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3530=true := by kernel_check_true
private theorem batch8226Part021_window0_piece3531 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3531=true := by kernel_check_true
private theorem batch8226Part021_window0 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 882 = true :=
  (join_windows (step := 48) (j := 882) (join_windows (step := 24) (j := 1764) batch8226Part021_window0_piece3528 batch8226Part021_window0_piece3529) (join_windows (step := 24) (j := 1765) batch8226Part021_window0_piece3530 batch8226Part021_window0_piece3531))
private theorem batch8226Part021_through0 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 882 1 = true := Projected.grow batch8226Part021_initial batch8226Part021_window0
private theorem batch8226Part021_window1_piece3532 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3532=true := by kernel_check_true
private theorem batch8226Part021_window1_piece3533 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3533=true := by kernel_check_true
private theorem batch8226Part021_window1_piece3534 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3534=true := by kernel_check_true
private theorem batch8226Part021_window1_piece3535 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3535=true := by kernel_check_true
private theorem batch8226Part021_window1 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 883 = true :=
  (join_windows (step := 48) (j := 883) (join_windows (step := 24) (j := 1766) batch8226Part021_window1_piece3532 batch8226Part021_window1_piece3533) (join_windows (step := 24) (j := 1767) batch8226Part021_window1_piece3534 batch8226Part021_window1_piece3535))
private theorem batch8226Part021_through1 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 882 2 = true := Projected.grow batch8226Part021_through0 batch8226Part021_window1
private theorem batch8226Part021_window2_piece3536 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3536=true := by kernel_check_true
private theorem batch8226Part021_window2_piece3537 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3537=true := by kernel_check_true
private theorem batch8226Part021_window2_piece3538 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3538=true := by kernel_check_true
private theorem batch8226Part021_window2_piece3539 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3539=true := by kernel_check_true
private theorem batch8226Part021_window2 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 884 = true :=
  (join_windows (step := 48) (j := 884) (join_windows (step := 24) (j := 1768) batch8226Part021_window2_piece3536 batch8226Part021_window2_piece3537) (join_windows (step := 24) (j := 1769) batch8226Part021_window2_piece3538 batch8226Part021_window2_piece3539))
private theorem batch8226Part021_through2 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 882 3 = true := Projected.grow batch8226Part021_through1 batch8226Part021_window2
private theorem batch8226Part021_window3_piece3540 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3540=true := by kernel_check_true
private theorem batch8226Part021_window3_piece3541 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3541=true := by kernel_check_true
private theorem batch8226Part021_window3_piece3542 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3542=true := by kernel_check_true
private theorem batch8226Part021_window3_piece3543 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3543=true := by kernel_check_true
private theorem batch8226Part021_window3 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 885 = true :=
  (join_windows (step := 48) (j := 885) (join_windows (step := 24) (j := 1770) batch8226Part021_window3_piece3540 batch8226Part021_window3_piece3541) (join_windows (step := 24) (j := 1771) batch8226Part021_window3_piece3542 batch8226Part021_window3_piece3543))
private theorem batch8226Part021_through3 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 882 4 = true := Projected.grow batch8226Part021_through2 batch8226Part021_window3
private theorem batch8226Part021_window4_piece3544 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3544=true := by kernel_check_true
private theorem batch8226Part021_window4_piece3545 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3545=true := by kernel_check_true
private theorem batch8226Part021_window4_piece3546 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3546=true := by kernel_check_true
private theorem batch8226Part021_window4_piece3547 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3547=true := by kernel_check_true
private theorem batch8226Part021_window4 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 886 = true :=
  (join_windows (step := 48) (j := 886) (join_windows (step := 24) (j := 1772) batch8226Part021_window4_piece3544 batch8226Part021_window4_piece3545) (join_windows (step := 24) (j := 1773) batch8226Part021_window4_piece3546 batch8226Part021_window4_piece3547))
private theorem batch8226Part021_through4 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 882 5 = true := Projected.grow batch8226Part021_through3 batch8226Part021_window4
private theorem batch8226Part021_window5_piece3548 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3548=true := by kernel_check_true
private theorem batch8226Part021_window5_piece3549 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3549=true := by kernel_check_true
private theorem batch8226Part021_window5_piece3550 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3550=true := by kernel_check_true
private theorem batch8226Part021_window5_piece3551 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3551=true := by kernel_check_true
private theorem batch8226Part021_window5 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 887 = true :=
  (join_windows (step := 48) (j := 887) (join_windows (step := 24) (j := 1774) batch8226Part021_window5_piece3548 batch8226Part021_window5_piece3549) (join_windows (step := 24) (j := 1775) batch8226Part021_window5_piece3550 batch8226Part021_window5_piece3551))
private theorem batch8226Part021_through5 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 882 6 = true := Projected.grow batch8226Part021_through4 batch8226Part021_window5
private theorem batch8226Part021_window6_piece3552 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3552=true := by kernel_check_true
private theorem batch8226Part021_window6_piece3553 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3553=true := by kernel_check_true
private theorem batch8226Part021_window6_piece3554 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3554=true := by kernel_check_true
private theorem batch8226Part021_window6_piece3555 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3555=true := by kernel_check_true
private theorem batch8226Part021_window6 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 888 = true :=
  (join_windows (step := 48) (j := 888) (join_windows (step := 24) (j := 1776) batch8226Part021_window6_piece3552 batch8226Part021_window6_piece3553) (join_windows (step := 24) (j := 1777) batch8226Part021_window6_piece3554 batch8226Part021_window6_piece3555))
private theorem batch8226Part021_through6 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 882 7 = true := Projected.grow batch8226Part021_through5 batch8226Part021_window6
private theorem batch8226Part021_window7_piece3556 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3556=true := by kernel_check_true
private theorem batch8226Part021_window7_piece3557 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3557=true := by kernel_check_true
private theorem batch8226Part021_window7_piece3558 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3558=true := by kernel_check_true
private theorem batch8226Part021_window7_piece3559 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3559=true := by kernel_check_true
private theorem batch8226Part021_window7 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 889 = true :=
  (join_windows (step := 48) (j := 889) (join_windows (step := 24) (j := 1778) batch8226Part021_window7_piece3556 batch8226Part021_window7_piece3557) (join_windows (step := 24) (j := 1779) batch8226Part021_window7_piece3558 batch8226Part021_window7_piece3559))
private theorem batch8226Part021_through7 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 882 8 = true := Projected.grow batch8226Part021_through6 batch8226Part021_window7
private theorem batch8226Part021_window8_piece3560 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3560=true := by kernel_check_true
private theorem batch8226Part021_window8_piece3561 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3561=true := by kernel_check_true
private theorem batch8226Part021_window8_piece3562 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3562=true := by kernel_check_true
private theorem batch8226Part021_window8_piece3563 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3563=true := by kernel_check_true
private theorem batch8226Part021_window8 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 890 = true :=
  (join_windows (step := 48) (j := 890) (join_windows (step := 24) (j := 1780) batch8226Part021_window8_piece3560 batch8226Part021_window8_piece3561) (join_windows (step := 24) (j := 1781) batch8226Part021_window8_piece3562 batch8226Part021_window8_piece3563))
private theorem batch8226Part021_through8 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 882 9 = true := Projected.grow batch8226Part021_through7 batch8226Part021_window8
private theorem batch8226Part021_window9_piece3564 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3564=true := by kernel_check_true
private theorem batch8226Part021_window9_piece3565 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3565=true := by kernel_check_true
private theorem batch8226Part021_window9_piece3566 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3566=true := by kernel_check_true
private theorem batch8226Part021_window9_piece3567 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3567=true := by kernel_check_true
private theorem batch8226Part021_window9 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 891 = true :=
  (join_windows (step := 48) (j := 891) (join_windows (step := 24) (j := 1782) batch8226Part021_window9_piece3564 batch8226Part021_window9_piece3565) (join_windows (step := 24) (j := 1783) batch8226Part021_window9_piece3566 batch8226Part021_window9_piece3567))
private theorem batch8226Part021_through9 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 882 10 = true := Projected.grow batch8226Part021_through8 batch8226Part021_window9
private theorem batch8226Part021_window10_piece3568 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3568=true := by kernel_check_true
private theorem batch8226Part021_window10_piece3569 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3569=true := by kernel_check_true
private theorem batch8226Part021_window10_piece3570 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3570=true := by kernel_check_true
private theorem batch8226Part021_window10_piece3571 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3571=true := by kernel_check_true
private theorem batch8226Part021_window10 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 892 = true :=
  (join_windows (step := 48) (j := 892) (join_windows (step := 24) (j := 1784) batch8226Part021_window10_piece3568 batch8226Part021_window10_piece3569) (join_windows (step := 24) (j := 1785) batch8226Part021_window10_piece3570 batch8226Part021_window10_piece3571))
private theorem batch8226Part021_through10 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 882 11 = true := Projected.grow batch8226Part021_through9 batch8226Part021_window10
private theorem batch8226Part021_window11_piece3572 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3572=true := by kernel_check_true
private theorem batch8226Part021_window11_piece3573 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3573=true := by kernel_check_true
private theorem batch8226Part021_window11_piece3574 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3574=true := by kernel_check_true
private theorem batch8226Part021_window11_piece3575 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3575=true := by kernel_check_true
private theorem batch8226Part021_window11 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 893 = true :=
  (join_windows (step := 48) (j := 893) (join_windows (step := 24) (j := 1786) batch8226Part021_window11_piece3572 batch8226Part021_window11_piece3573) (join_windows (step := 24) (j := 1787) batch8226Part021_window11_piece3574 batch8226Part021_window11_piece3575))
private theorem batch8226Part021_through11 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 882 12 = true := Projected.grow batch8226Part021_through10 batch8226Part021_window11
private theorem batch8226Part021_window12_piece3576 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3576=true := by kernel_check_true
private theorem batch8226Part021_window12_piece3577 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3577=true := by kernel_check_true
private theorem batch8226Part021_window12_piece3578 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3578=true := by kernel_check_true
private theorem batch8226Part021_window12_piece3579 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3579=true := by kernel_check_true
private theorem batch8226Part021_window12 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 894 = true :=
  (join_windows (step := 48) (j := 894) (join_windows (step := 24) (j := 1788) batch8226Part021_window12_piece3576 batch8226Part021_window12_piece3577) (join_windows (step := 24) (j := 1789) batch8226Part021_window12_piece3578 batch8226Part021_window12_piece3579))
private theorem batch8226Part021_through12 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 882 13 = true := Projected.grow batch8226Part021_through11 batch8226Part021_window12
private theorem batch8226Part021_window13_piece3580 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3580=true := by kernel_check_true
private theorem batch8226Part021_window13_piece3581 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3581=true := by kernel_check_true
private theorem batch8226Part021_window13_piece3582 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3582=true := by kernel_check_true
private theorem batch8226Part021_window13_piece3583 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3583=true := by kernel_check_true
private theorem batch8226Part021_window13 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 895 = true :=
  (join_windows (step := 48) (j := 895) (join_windows (step := 24) (j := 1790) batch8226Part021_window13_piece3580 batch8226Part021_window13_piece3581) (join_windows (step := 24) (j := 1791) batch8226Part021_window13_piece3582 batch8226Part021_window13_piece3583))
private theorem batch8226Part021_through13 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 882 14 = true := Projected.grow batch8226Part021_through12 batch8226Part021_window13
private theorem batch8226Part021_window14_piece3584 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3584=true := by kernel_check_true
private theorem batch8226Part021_window14_piece3585 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3585=true := by kernel_check_true
private theorem batch8226Part021_window14_piece3586 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3586=true := by kernel_check_true
private theorem batch8226Part021_window14_piece3587 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3587=true := by kernel_check_true
private theorem batch8226Part021_window14 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 896 = true :=
  (join_windows (step := 48) (j := 896) (join_windows (step := 24) (j := 1792) batch8226Part021_window14_piece3584 batch8226Part021_window14_piece3585) (join_windows (step := 24) (j := 1793) batch8226Part021_window14_piece3586 batch8226Part021_window14_piece3587))
private theorem batch8226Part021_through14 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 882 15 = true := Projected.grow batch8226Part021_through13 batch8226Part021_window14
private theorem batch8226Part021_window15_piece3588 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3588=true := by kernel_check_true
private theorem batch8226Part021_window15_piece3589 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3589=true := by kernel_check_true
private theorem batch8226Part021_window15_piece3590 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3590=true := by kernel_check_true
private theorem batch8226Part021_window15_piece3591 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3591=true := by kernel_check_true
private theorem batch8226Part021_window15 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 897 = true :=
  (join_windows (step := 48) (j := 897) (join_windows (step := 24) (j := 1794) batch8226Part021_window15_piece3588 batch8226Part021_window15_piece3589) (join_windows (step := 24) (j := 1795) batch8226Part021_window15_piece3590 batch8226Part021_window15_piece3591))
private theorem batch8226Part021_through15 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 882 16 = true := Projected.grow batch8226Part021_through14 batch8226Part021_window15
private theorem batch8226Part021_window16_piece3592 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3592=true := by kernel_check_true
private theorem batch8226Part021_window16_piece3593 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3593=true := by kernel_check_true
private theorem batch8226Part021_window16_piece3594 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3594=true := by kernel_check_true
private theorem batch8226Part021_window16_piece3595 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3595=true := by kernel_check_true
private theorem batch8226Part021_window16 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 898 = true :=
  (join_windows (step := 48) (j := 898) (join_windows (step := 24) (j := 1796) batch8226Part021_window16_piece3592 batch8226Part021_window16_piece3593) (join_windows (step := 24) (j := 1797) batch8226Part021_window16_piece3594 batch8226Part021_window16_piece3595))
private theorem batch8226Part021_through16 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 882 17 = true := Projected.grow batch8226Part021_through15 batch8226Part021_window16
private theorem batch8226Part021_window17_piece3596 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3596=true := by kernel_check_true
private theorem batch8226Part021_window17_piece3597 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3597=true := by kernel_check_true
private theorem batch8226Part021_window17_piece3598 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3598=true := by kernel_check_true
private theorem batch8226Part021_window17_piece3599 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3599=true := by kernel_check_true
private theorem batch8226Part021_window17 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 899 = true :=
  (join_windows (step := 48) (j := 899) (join_windows (step := 24) (j := 1798) batch8226Part021_window17_piece3596 batch8226Part021_window17_piece3597) (join_windows (step := 24) (j := 1799) batch8226Part021_window17_piece3598 batch8226Part021_window17_piece3599))
private theorem batch8226Part021_through17 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 882 18 = true := Projected.grow batch8226Part021_through16 batch8226Part021_window17
private theorem batch8226Part021_window18_piece3600 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3600=true := by kernel_check_true
private theorem batch8226Part021_window18_piece3601 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3601=true := by kernel_check_true
private theorem batch8226Part021_window18_piece3602 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3602=true := by kernel_check_true
private theorem batch8226Part021_window18_piece3603 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3603=true := by kernel_check_true
private theorem batch8226Part021_window18 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 900 = true :=
  (join_windows (step := 48) (j := 900) (join_windows (step := 24) (j := 1800) batch8226Part021_window18_piece3600 batch8226Part021_window18_piece3601) (join_windows (step := 24) (j := 1801) batch8226Part021_window18_piece3602 batch8226Part021_window18_piece3603))
private theorem batch8226Part021_through18 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 882 19 = true := Projected.grow batch8226Part021_through17 batch8226Part021_window18
private theorem batch8226Part021_window19_piece3604 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3604=true := by kernel_check_true
private theorem batch8226Part021_window19_piece3605 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3605=true := by kernel_check_true
private theorem batch8226Part021_window19_piece3606 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3606=true := by kernel_check_true
private theorem batch8226Part021_window19_piece3607 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3607=true := by kernel_check_true
private theorem batch8226Part021_window19 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 901 = true :=
  (join_windows (step := 48) (j := 901) (join_windows (step := 24) (j := 1802) batch8226Part021_window19_piece3604 batch8226Part021_window19_piece3605) (join_windows (step := 24) (j := 1803) batch8226Part021_window19_piece3606 batch8226Part021_window19_piece3607))
private theorem batch8226Part021_through19 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 882 20 = true := Projected.grow batch8226Part021_through18 batch8226Part021_window19
private theorem batch8226Part021_window20_piece3608 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3608=true := by kernel_check_true
private theorem batch8226Part021_window20_piece3609 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3609=true := by kernel_check_true
private theorem batch8226Part021_window20_piece3610 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3610=true := by kernel_check_true
private theorem batch8226Part021_window20_piece3611 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3611=true := by kernel_check_true
private theorem batch8226Part021_window20 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 902 = true :=
  (join_windows (step := 48) (j := 902) (join_windows (step := 24) (j := 1804) batch8226Part021_window20_piece3608 batch8226Part021_window20_piece3609) (join_windows (step := 24) (j := 1805) batch8226Part021_window20_piece3610 batch8226Part021_window20_piece3611))
private theorem batch8226Part021_through20 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 882 21 = true := Projected.grow batch8226Part021_through19 batch8226Part021_window20
private theorem batch8226Part021_window21_piece3612 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3612=true := by kernel_check_true
private theorem batch8226Part021_window21_piece3613 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3613=true := by kernel_check_true
private theorem batch8226Part021_window21_piece3614 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3614=true := by kernel_check_true
private theorem batch8226Part021_window21_piece3615 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3615=true := by kernel_check_true
private theorem batch8226Part021_window21 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 903 = true :=
  (join_windows (step := 48) (j := 903) (join_windows (step := 24) (j := 1806) batch8226Part021_window21_piece3612 batch8226Part021_window21_piece3613) (join_windows (step := 24) (j := 1807) batch8226Part021_window21_piece3614 batch8226Part021_window21_piece3615))
private theorem batch8226Part021_through21 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 882 22 = true := Projected.grow batch8226Part021_through20 batch8226Part021_window21
private theorem batch8226Part021_window22_piece3616 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3616=true := by kernel_check_true
private theorem batch8226Part021_window22_piece3617 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3617=true := by kernel_check_true
private theorem batch8226Part021_window22_piece3618 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3618=true := by kernel_check_true
private theorem batch8226Part021_window22_piece3619 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3619=true := by kernel_check_true
private theorem batch8226Part021_window22 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 904 = true :=
  (join_windows (step := 48) (j := 904) (join_windows (step := 24) (j := 1808) batch8226Part021_window22_piece3616 batch8226Part021_window22_piece3617) (join_windows (step := 24) (j := 1809) batch8226Part021_window22_piece3618 batch8226Part021_window22_piece3619))
private theorem batch8226Part021_through22 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 882 23 = true := Projected.grow batch8226Part021_through21 batch8226Part021_window22
private theorem batch8226Part021_window23_piece3620 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3620=true := by kernel_check_true
private theorem batch8226Part021_window23_piece3621 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3621=true := by kernel_check_true
private theorem batch8226Part021_window23_piece3622 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3622=true := by kernel_check_true
private theorem batch8226Part021_window23_piece3623 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3623=true := by kernel_check_true
private theorem batch8226Part021_window23 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 905 = true :=
  (join_windows (step := 48) (j := 905) (join_windows (step := 24) (j := 1810) batch8226Part021_window23_piece3620 batch8226Part021_window23_piece3621) (join_windows (step := 24) (j := 1811) batch8226Part021_window23_piece3622 batch8226Part021_window23_piece3623))
private theorem batch8226Part021_through23 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 882 24 = true := Projected.grow batch8226Part021_through22 batch8226Part021_window23
private theorem batch8226Part021_window24_piece3624 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3624=true := by kernel_check_true
private theorem batch8226Part021_window24_piece3625 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3625=true := by kernel_check_true
private theorem batch8226Part021_window24_piece3626 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3626=true := by kernel_check_true
private theorem batch8226Part021_window24_piece3627 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3627=true := by kernel_check_true
private theorem batch8226Part021_window24 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 906 = true :=
  (join_windows (step := 48) (j := 906) (join_windows (step := 24) (j := 1812) batch8226Part021_window24_piece3624 batch8226Part021_window24_piece3625) (join_windows (step := 24) (j := 1813) batch8226Part021_window24_piece3626 batch8226Part021_window24_piece3627))
private theorem batch8226Part021_through24 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 882 25 = true := Projected.grow batch8226Part021_through23 batch8226Part021_window24
private theorem batch8226Part021_window25_piece3628 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3628=true := by kernel_check_true
private theorem batch8226Part021_window25_piece3629 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3629=true := by kernel_check_true
private theorem batch8226Part021_window25_piece3630 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3630=true := by kernel_check_true
private theorem batch8226Part021_window25_piece3631 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3631=true := by kernel_check_true
private theorem batch8226Part021_window25 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 907 = true :=
  (join_windows (step := 48) (j := 907) (join_windows (step := 24) (j := 1814) batch8226Part021_window25_piece3628 batch8226Part021_window25_piece3629) (join_windows (step := 24) (j := 1815) batch8226Part021_window25_piece3630 batch8226Part021_window25_piece3631))
private theorem batch8226Part021_through25 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 882 26 = true := Projected.grow batch8226Part021_through24 batch8226Part021_window25
private theorem batch8226Part021_window26_piece3632 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3632=true := by kernel_check_true
private theorem batch8226Part021_window26_piece3633 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3633=true := by kernel_check_true
private theorem batch8226Part021_window26_piece3634 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3634=true := by kernel_check_true
private theorem batch8226Part021_window26_piece3635 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3635=true := by kernel_check_true
private theorem batch8226Part021_window26 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 908 = true :=
  (join_windows (step := 48) (j := 908) (join_windows (step := 24) (j := 1816) batch8226Part021_window26_piece3632 batch8226Part021_window26_piece3633) (join_windows (step := 24) (j := 1817) batch8226Part021_window26_piece3634 batch8226Part021_window26_piece3635))
private theorem batch8226Part021_through26 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 882 27 = true := Projected.grow batch8226Part021_through25 batch8226Part021_window26
private theorem batch8226Part021_window27_piece3636 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3636=true := by kernel_check_true
private theorem batch8226Part021_window27_piece3637 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3637=true := by kernel_check_true
private theorem batch8226Part021_window27_piece3638 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3638=true := by kernel_check_true
private theorem batch8226Part021_window27_piece3639 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3639=true := by kernel_check_true
private theorem batch8226Part021_window27 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 909 = true :=
  (join_windows (step := 48) (j := 909) (join_windows (step := 24) (j := 1818) batch8226Part021_window27_piece3636 batch8226Part021_window27_piece3637) (join_windows (step := 24) (j := 1819) batch8226Part021_window27_piece3638 batch8226Part021_window27_piece3639))
private theorem batch8226Part021_through27 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 882 28 = true := Projected.grow batch8226Part021_through26 batch8226Part021_window27
private theorem batch8226Part021_window28_piece3640 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3640=true := by kernel_check_true
private theorem batch8226Part021_window28_piece3641 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3641=true := by kernel_check_true
private theorem batch8226Part021_window28_piece3642 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3642=true := by kernel_check_true
private theorem batch8226Part021_window28_piece3643 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3643=true := by kernel_check_true
private theorem batch8226Part021_window28 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 910 = true :=
  (join_windows (step := 48) (j := 910) (join_windows (step := 24) (j := 1820) batch8226Part021_window28_piece3640 batch8226Part021_window28_piece3641) (join_windows (step := 24) (j := 1821) batch8226Part021_window28_piece3642 batch8226Part021_window28_piece3643))
private theorem batch8226Part021_through28 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 882 29 = true := Projected.grow batch8226Part021_through27 batch8226Part021_window28
private theorem batch8226Part021_window29_piece3644 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3644=true := by kernel_check_true
private theorem batch8226Part021_window29_piece3645 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3645=true := by kernel_check_true
private theorem batch8226Part021_window29_piece3646 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3646=true := by kernel_check_true
private theorem batch8226Part021_window29_piece3647 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3647=true := by kernel_check_true
private theorem batch8226Part021_window29 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 911 = true :=
  (join_windows (step := 48) (j := 911) (join_windows (step := 24) (j := 1822) batch8226Part021_window29_piece3644 batch8226Part021_window29_piece3645) (join_windows (step := 24) (j := 1823) batch8226Part021_window29_piece3646 batch8226Part021_window29_piece3647))
private theorem batch8226Part021_through29 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 882 30 = true := Projected.grow batch8226Part021_through28 batch8226Part021_window29
private theorem batch8226Part021_window30_piece3648 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3648=true := by kernel_check_true
private theorem batch8226Part021_window30_piece3649 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3649=true := by kernel_check_true
private theorem batch8226Part021_window30_piece3650 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3650=true := by kernel_check_true
private theorem batch8226Part021_window30_piece3651 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3651=true := by kernel_check_true
private theorem batch8226Part021_window30 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 912 = true :=
  (join_windows (step := 48) (j := 912) (join_windows (step := 24) (j := 1824) batch8226Part021_window30_piece3648 batch8226Part021_window30_piece3649) (join_windows (step := 24) (j := 1825) batch8226Part021_window30_piece3650 batch8226Part021_window30_piece3651))
private theorem batch8226Part021_through30 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 882 31 = true := Projected.grow batch8226Part021_through29 batch8226Part021_window30
private theorem batch8226Part021_window31_piece3652 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3652=true := by kernel_check_true
private theorem batch8226Part021_window31_piece3653 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3653=true := by kernel_check_true
private theorem batch8226Part021_window31_piece3654 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3654=true := by kernel_check_true
private theorem batch8226Part021_window31_piece3655 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3655=true := by kernel_check_true
private theorem batch8226Part021_window31 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 913 = true :=
  (join_windows (step := 48) (j := 913) (join_windows (step := 24) (j := 1826) batch8226Part021_window31_piece3652 batch8226Part021_window31_piece3653) (join_windows (step := 24) (j := 1827) batch8226Part021_window31_piece3654 batch8226Part021_window31_piece3655))
private theorem batch8226Part021_through31 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 882 32 = true := Projected.grow batch8226Part021_through30 batch8226Part021_window31
private theorem batch8226Part021_window32_piece3656 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3656=true := by kernel_check_true
private theorem batch8226Part021_window32_piece3657 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3657=true := by kernel_check_true
private theorem batch8226Part021_window32_piece3658 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3658=true := by kernel_check_true
private theorem batch8226Part021_window32_piece3659 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3659=true := by kernel_check_true
private theorem batch8226Part021_window32 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 914 = true :=
  (join_windows (step := 48) (j := 914) (join_windows (step := 24) (j := 1828) batch8226Part021_window32_piece3656 batch8226Part021_window32_piece3657) (join_windows (step := 24) (j := 1829) batch8226Part021_window32_piece3658 batch8226Part021_window32_piece3659))
private theorem batch8226Part021_through32 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 882 33 = true := Projected.grow batch8226Part021_through31 batch8226Part021_window32
private theorem batch8226Part021_window33_piece3660 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3660=true := by kernel_check_true
private theorem batch8226Part021_window33_piece3661 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3661=true := by kernel_check_true
private theorem batch8226Part021_window33_piece3662 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3662=true := by kernel_check_true
private theorem batch8226Part021_window33_piece3663 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3663=true := by kernel_check_true
private theorem batch8226Part021_window33 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 915 = true :=
  (join_windows (step := 48) (j := 915) (join_windows (step := 24) (j := 1830) batch8226Part021_window33_piece3660 batch8226Part021_window33_piece3661) (join_windows (step := 24) (j := 1831) batch8226Part021_window33_piece3662 batch8226Part021_window33_piece3663))
private theorem batch8226Part021_through33 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 882 34 = true := Projected.grow batch8226Part021_through32 batch8226Part021_window33
private theorem batch8226Part021_window34_piece3664 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3664=true := by kernel_check_true
private theorem batch8226Part021_window34_piece3665 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3665=true := by kernel_check_true
private theorem batch8226Part021_window34_piece3666 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3666=true := by kernel_check_true
private theorem batch8226Part021_window34_piece3667 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3667=true := by kernel_check_true
private theorem batch8226Part021_window34 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 916 = true :=
  (join_windows (step := 48) (j := 916) (join_windows (step := 24) (j := 1832) batch8226Part021_window34_piece3664 batch8226Part021_window34_piece3665) (join_windows (step := 24) (j := 1833) batch8226Part021_window34_piece3666 batch8226Part021_window34_piece3667))
private theorem batch8226Part021_through34 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 882 35 = true := Projected.grow batch8226Part021_through33 batch8226Part021_window34
private theorem batch8226Part021_window35_piece3668 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3668=true := by kernel_check_true
private theorem batch8226Part021_window35_piece3669 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3669=true := by kernel_check_true
private theorem batch8226Part021_window35_piece3670 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3670=true := by kernel_check_true
private theorem batch8226Part021_window35_piece3671 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3671=true := by kernel_check_true
private theorem batch8226Part021_window35 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 917 = true :=
  (join_windows (step := 48) (j := 917) (join_windows (step := 24) (j := 1834) batch8226Part021_window35_piece3668 batch8226Part021_window35_piece3669) (join_windows (step := 24) (j := 1835) batch8226Part021_window35_piece3670 batch8226Part021_window35_piece3671))
private theorem batch8226Part021_through35 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 882 36 = true := Projected.grow batch8226Part021_through34 batch8226Part021_window35
private theorem batch8226Part021_window36_piece3672 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3672=true := by kernel_check_true
private theorem batch8226Part021_window36_piece3673 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3673=true := by kernel_check_true
private theorem batch8226Part021_window36_piece3674 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3674=true := by kernel_check_true
private theorem batch8226Part021_window36_piece3675 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3675=true := by kernel_check_true
private theorem batch8226Part021_window36 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 918 = true :=
  (join_windows (step := 48) (j := 918) (join_windows (step := 24) (j := 1836) batch8226Part021_window36_piece3672 batch8226Part021_window36_piece3673) (join_windows (step := 24) (j := 1837) batch8226Part021_window36_piece3674 batch8226Part021_window36_piece3675))
private theorem batch8226Part021_through36 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 882 37 = true := Projected.grow batch8226Part021_through35 batch8226Part021_window36
private theorem batch8226Part021_window37_piece3676 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3676=true := by kernel_check_true
private theorem batch8226Part021_window37_piece3677 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3677=true := by kernel_check_true
private theorem batch8226Part021_window37_piece3678 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3678=true := by kernel_check_true
private theorem batch8226Part021_window37_piece3679 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3679=true := by kernel_check_true
private theorem batch8226Part021_window37 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 919 = true :=
  (join_windows (step := 48) (j := 919) (join_windows (step := 24) (j := 1838) batch8226Part021_window37_piece3676 batch8226Part021_window37_piece3677) (join_windows (step := 24) (j := 1839) batch8226Part021_window37_piece3678 batch8226Part021_window37_piece3679))
private theorem batch8226Part021_through37 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 882 38 = true := Projected.grow batch8226Part021_through36 batch8226Part021_window37
private theorem batch8226Part021_window38_piece3680 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3680=true := by kernel_check_true
private theorem batch8226Part021_window38_piece3681 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3681=true := by kernel_check_true
private theorem batch8226Part021_window38_piece3682 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3682=true := by kernel_check_true
private theorem batch8226Part021_window38_piece3683 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3683=true := by kernel_check_true
private theorem batch8226Part021_window38 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 920 = true :=
  (join_windows (step := 48) (j := 920) (join_windows (step := 24) (j := 1840) batch8226Part021_window38_piece3680 batch8226Part021_window38_piece3681) (join_windows (step := 24) (j := 1841) batch8226Part021_window38_piece3682 batch8226Part021_window38_piece3683))
private theorem batch8226Part021_through38 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 882 39 = true := Projected.grow batch8226Part021_through37 batch8226Part021_window38
private theorem batch8226Part021_window39_piece3684 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3684=true := by kernel_check_true
private theorem batch8226Part021_window39_piece3685 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3685=true := by kernel_check_true
private theorem batch8226Part021_window39_piece3686 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3686=true := by kernel_check_true
private theorem batch8226Part021_window39_piece3687 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3687=true := by kernel_check_true
private theorem batch8226Part021_window39 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 921 = true :=
  (join_windows (step := 48) (j := 921) (join_windows (step := 24) (j := 1842) batch8226Part021_window39_piece3684 batch8226Part021_window39_piece3685) (join_windows (step := 24) (j := 1843) batch8226Part021_window39_piece3686 batch8226Part021_window39_piece3687))
private theorem batch8226Part021_through39 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 882 40 = true := Projected.grow batch8226Part021_through38 batch8226Part021_window39
private theorem batch8226Part021_window40_piece3688 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3688=true := by kernel_check_true
private theorem batch8226Part021_window40_piece3689 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3689=true := by kernel_check_true
private theorem batch8226Part021_window40_piece3690 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3690=true := by kernel_check_true
private theorem batch8226Part021_window40_piece3691 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3691=true := by kernel_check_true
private theorem batch8226Part021_window40 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 922 = true :=
  (join_windows (step := 48) (j := 922) (join_windows (step := 24) (j := 1844) batch8226Part021_window40_piece3688 batch8226Part021_window40_piece3689) (join_windows (step := 24) (j := 1845) batch8226Part021_window40_piece3690 batch8226Part021_window40_piece3691))
private theorem batch8226Part021_through40 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 882 41 = true := Projected.grow batch8226Part021_through39 batch8226Part021_window40
private theorem batch8226Part021_window41_piece3692 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3692=true := by kernel_check_true
private theorem batch8226Part021_window41_piece3693 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3693=true := by kernel_check_true
private theorem batch8226Part021_window41_piece3694 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3694=true := by kernel_check_true
private theorem batch8226Part021_window41_piece3695 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3695=true := by kernel_check_true
private theorem batch8226Part021_window41 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 923 = true :=
  (join_windows (step := 48) (j := 923) (join_windows (step := 24) (j := 1846) batch8226Part021_window41_piece3692 batch8226Part021_window41_piece3693) (join_windows (step := 24) (j := 1847) batch8226Part021_window41_piece3694 batch8226Part021_window41_piece3695))
private theorem batch8226Part021_through41 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 882 42 = true := Projected.grow batch8226Part021_through40 batch8226Part021_window41
theorem batch8226Part021 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 882 42 = true := batch8226Part021_through41

end Levine.BookPair.IntegerChecks
