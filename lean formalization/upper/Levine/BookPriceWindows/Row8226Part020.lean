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


private theorem batch8226Part020_initial : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 840 0 = true := rfl
private theorem batch8226Part020_window0_piece3360 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3360=true := by kernel_check_true
private theorem batch8226Part020_window0_piece3361 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3361=true := by kernel_check_true
private theorem batch8226Part020_window0_piece3362 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3362=true := by kernel_check_true
private theorem batch8226Part020_window0_piece3363 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3363=true := by kernel_check_true
private theorem batch8226Part020_window0 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 840 = true :=
  (join_windows (step := 48) (j := 840) (join_windows (step := 24) (j := 1680) batch8226Part020_window0_piece3360 batch8226Part020_window0_piece3361) (join_windows (step := 24) (j := 1681) batch8226Part020_window0_piece3362 batch8226Part020_window0_piece3363))
private theorem batch8226Part020_through0 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 840 1 = true := Projected.grow batch8226Part020_initial batch8226Part020_window0
private theorem batch8226Part020_window1_piece3364 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3364=true := by kernel_check_true
private theorem batch8226Part020_window1_piece3365 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3365=true := by kernel_check_true
private theorem batch8226Part020_window1_piece3366 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3366=true := by kernel_check_true
private theorem batch8226Part020_window1_piece3367 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3367=true := by kernel_check_true
private theorem batch8226Part020_window1 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 841 = true :=
  (join_windows (step := 48) (j := 841) (join_windows (step := 24) (j := 1682) batch8226Part020_window1_piece3364 batch8226Part020_window1_piece3365) (join_windows (step := 24) (j := 1683) batch8226Part020_window1_piece3366 batch8226Part020_window1_piece3367))
private theorem batch8226Part020_through1 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 840 2 = true := Projected.grow batch8226Part020_through0 batch8226Part020_window1
private theorem batch8226Part020_window2_piece3368 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3368=true := by kernel_check_true
private theorem batch8226Part020_window2_piece3369 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3369=true := by kernel_check_true
private theorem batch8226Part020_window2_piece3370 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3370=true := by kernel_check_true
private theorem batch8226Part020_window2_piece3371 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3371=true := by kernel_check_true
private theorem batch8226Part020_window2 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 842 = true :=
  (join_windows (step := 48) (j := 842) (join_windows (step := 24) (j := 1684) batch8226Part020_window2_piece3368 batch8226Part020_window2_piece3369) (join_windows (step := 24) (j := 1685) batch8226Part020_window2_piece3370 batch8226Part020_window2_piece3371))
private theorem batch8226Part020_through2 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 840 3 = true := Projected.grow batch8226Part020_through1 batch8226Part020_window2
private theorem batch8226Part020_window3_piece3372 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3372=true := by kernel_check_true
private theorem batch8226Part020_window3_piece3373 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3373=true := by kernel_check_true
private theorem batch8226Part020_window3_piece3374 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3374=true := by kernel_check_true
private theorem batch8226Part020_window3_piece3375 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3375=true := by kernel_check_true
private theorem batch8226Part020_window3 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 843 = true :=
  (join_windows (step := 48) (j := 843) (join_windows (step := 24) (j := 1686) batch8226Part020_window3_piece3372 batch8226Part020_window3_piece3373) (join_windows (step := 24) (j := 1687) batch8226Part020_window3_piece3374 batch8226Part020_window3_piece3375))
private theorem batch8226Part020_through3 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 840 4 = true := Projected.grow batch8226Part020_through2 batch8226Part020_window3
private theorem batch8226Part020_window4_piece3376 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3376=true := by kernel_check_true
private theorem batch8226Part020_window4_piece3377 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3377=true := by kernel_check_true
private theorem batch8226Part020_window4_piece3378 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3378=true := by kernel_check_true
private theorem batch8226Part020_window4_piece3379 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3379=true := by kernel_check_true
private theorem batch8226Part020_window4 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 844 = true :=
  (join_windows (step := 48) (j := 844) (join_windows (step := 24) (j := 1688) batch8226Part020_window4_piece3376 batch8226Part020_window4_piece3377) (join_windows (step := 24) (j := 1689) batch8226Part020_window4_piece3378 batch8226Part020_window4_piece3379))
private theorem batch8226Part020_through4 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 840 5 = true := Projected.grow batch8226Part020_through3 batch8226Part020_window4
private theorem batch8226Part020_window5_piece3380 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3380=true := by kernel_check_true
private theorem batch8226Part020_window5_piece3381 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3381=true := by kernel_check_true
private theorem batch8226Part020_window5_piece3382 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3382=true := by kernel_check_true
private theorem batch8226Part020_window5_piece3383 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3383=true := by kernel_check_true
private theorem batch8226Part020_window5 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 845 = true :=
  (join_windows (step := 48) (j := 845) (join_windows (step := 24) (j := 1690) batch8226Part020_window5_piece3380 batch8226Part020_window5_piece3381) (join_windows (step := 24) (j := 1691) batch8226Part020_window5_piece3382 batch8226Part020_window5_piece3383))
private theorem batch8226Part020_through5 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 840 6 = true := Projected.grow batch8226Part020_through4 batch8226Part020_window5
private theorem batch8226Part020_window6_piece3384 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3384=true := by kernel_check_true
private theorem batch8226Part020_window6_piece3385 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3385=true := by kernel_check_true
private theorem batch8226Part020_window6_piece3386 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3386=true := by kernel_check_true
private theorem batch8226Part020_window6_piece3387 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3387=true := by kernel_check_true
private theorem batch8226Part020_window6 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 846 = true :=
  (join_windows (step := 48) (j := 846) (join_windows (step := 24) (j := 1692) batch8226Part020_window6_piece3384 batch8226Part020_window6_piece3385) (join_windows (step := 24) (j := 1693) batch8226Part020_window6_piece3386 batch8226Part020_window6_piece3387))
private theorem batch8226Part020_through6 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 840 7 = true := Projected.grow batch8226Part020_through5 batch8226Part020_window6
private theorem batch8226Part020_window7_piece3388 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3388=true := by kernel_check_true
private theorem batch8226Part020_window7_piece3389 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3389=true := by kernel_check_true
private theorem batch8226Part020_window7_piece3390 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3390=true := by kernel_check_true
private theorem batch8226Part020_window7_piece3391 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3391=true := by kernel_check_true
private theorem batch8226Part020_window7 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 847 = true :=
  (join_windows (step := 48) (j := 847) (join_windows (step := 24) (j := 1694) batch8226Part020_window7_piece3388 batch8226Part020_window7_piece3389) (join_windows (step := 24) (j := 1695) batch8226Part020_window7_piece3390 batch8226Part020_window7_piece3391))
private theorem batch8226Part020_through7 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 840 8 = true := Projected.grow batch8226Part020_through6 batch8226Part020_window7
private theorem batch8226Part020_window8_piece3392 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3392=true := by kernel_check_true
private theorem batch8226Part020_window8_piece3393 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3393=true := by kernel_check_true
private theorem batch8226Part020_window8_piece3394 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3394=true := by kernel_check_true
private theorem batch8226Part020_window8_piece3395 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3395=true := by kernel_check_true
private theorem batch8226Part020_window8 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 848 = true :=
  (join_windows (step := 48) (j := 848) (join_windows (step := 24) (j := 1696) batch8226Part020_window8_piece3392 batch8226Part020_window8_piece3393) (join_windows (step := 24) (j := 1697) batch8226Part020_window8_piece3394 batch8226Part020_window8_piece3395))
private theorem batch8226Part020_through8 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 840 9 = true := Projected.grow batch8226Part020_through7 batch8226Part020_window8
private theorem batch8226Part020_window9_piece3396 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3396=true := by kernel_check_true
private theorem batch8226Part020_window9_piece3397 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3397=true := by kernel_check_true
private theorem batch8226Part020_window9_piece3398 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3398=true := by kernel_check_true
private theorem batch8226Part020_window9_piece3399 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3399=true := by kernel_check_true
private theorem batch8226Part020_window9 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 849 = true :=
  (join_windows (step := 48) (j := 849) (join_windows (step := 24) (j := 1698) batch8226Part020_window9_piece3396 batch8226Part020_window9_piece3397) (join_windows (step := 24) (j := 1699) batch8226Part020_window9_piece3398 batch8226Part020_window9_piece3399))
private theorem batch8226Part020_through9 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 840 10 = true := Projected.grow batch8226Part020_through8 batch8226Part020_window9
private theorem batch8226Part020_window10_piece3400 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3400=true := by kernel_check_true
private theorem batch8226Part020_window10_piece3401 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3401=true := by kernel_check_true
private theorem batch8226Part020_window10_piece3402 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3402=true := by kernel_check_true
private theorem batch8226Part020_window10_piece3403 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3403=true := by kernel_check_true
private theorem batch8226Part020_window10 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 850 = true :=
  (join_windows (step := 48) (j := 850) (join_windows (step := 24) (j := 1700) batch8226Part020_window10_piece3400 batch8226Part020_window10_piece3401) (join_windows (step := 24) (j := 1701) batch8226Part020_window10_piece3402 batch8226Part020_window10_piece3403))
private theorem batch8226Part020_through10 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 840 11 = true := Projected.grow batch8226Part020_through9 batch8226Part020_window10
private theorem batch8226Part020_window11_piece3404 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3404=true := by kernel_check_true
private theorem batch8226Part020_window11_piece3405 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3405=true := by kernel_check_true
private theorem batch8226Part020_window11_piece3406 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3406=true := by kernel_check_true
private theorem batch8226Part020_window11_piece3407 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3407=true := by kernel_check_true
private theorem batch8226Part020_window11 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 851 = true :=
  (join_windows (step := 48) (j := 851) (join_windows (step := 24) (j := 1702) batch8226Part020_window11_piece3404 batch8226Part020_window11_piece3405) (join_windows (step := 24) (j := 1703) batch8226Part020_window11_piece3406 batch8226Part020_window11_piece3407))
private theorem batch8226Part020_through11 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 840 12 = true := Projected.grow batch8226Part020_through10 batch8226Part020_window11
private theorem batch8226Part020_window12_piece3408 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3408=true := by kernel_check_true
private theorem batch8226Part020_window12_piece3409 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3409=true := by kernel_check_true
private theorem batch8226Part020_window12_piece3410 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3410=true := by kernel_check_true
private theorem batch8226Part020_window12_piece3411 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3411=true := by kernel_check_true
private theorem batch8226Part020_window12 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 852 = true :=
  (join_windows (step := 48) (j := 852) (join_windows (step := 24) (j := 1704) batch8226Part020_window12_piece3408 batch8226Part020_window12_piece3409) (join_windows (step := 24) (j := 1705) batch8226Part020_window12_piece3410 batch8226Part020_window12_piece3411))
private theorem batch8226Part020_through12 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 840 13 = true := Projected.grow batch8226Part020_through11 batch8226Part020_window12
private theorem batch8226Part020_window13_piece3412 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3412=true := by kernel_check_true
private theorem batch8226Part020_window13_piece3413 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3413=true := by kernel_check_true
private theorem batch8226Part020_window13_piece3414 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3414=true := by kernel_check_true
private theorem batch8226Part020_window13_piece3415 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3415=true := by kernel_check_true
private theorem batch8226Part020_window13 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 853 = true :=
  (join_windows (step := 48) (j := 853) (join_windows (step := 24) (j := 1706) batch8226Part020_window13_piece3412 batch8226Part020_window13_piece3413) (join_windows (step := 24) (j := 1707) batch8226Part020_window13_piece3414 batch8226Part020_window13_piece3415))
private theorem batch8226Part020_through13 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 840 14 = true := Projected.grow batch8226Part020_through12 batch8226Part020_window13
private theorem batch8226Part020_window14_piece3416 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3416=true := by kernel_check_true
private theorem batch8226Part020_window14_piece3417 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3417=true := by kernel_check_true
private theorem batch8226Part020_window14_piece3418 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3418=true := by kernel_check_true
private theorem batch8226Part020_window14_piece3419 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3419=true := by kernel_check_true
private theorem batch8226Part020_window14 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 854 = true :=
  (join_windows (step := 48) (j := 854) (join_windows (step := 24) (j := 1708) batch8226Part020_window14_piece3416 batch8226Part020_window14_piece3417) (join_windows (step := 24) (j := 1709) batch8226Part020_window14_piece3418 batch8226Part020_window14_piece3419))
private theorem batch8226Part020_through14 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 840 15 = true := Projected.grow batch8226Part020_through13 batch8226Part020_window14
private theorem batch8226Part020_window15_piece3420 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3420=true := by kernel_check_true
private theorem batch8226Part020_window15_piece3421 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3421=true := by kernel_check_true
private theorem batch8226Part020_window15_piece3422 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3422=true := by kernel_check_true
private theorem batch8226Part020_window15_piece3423 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3423=true := by kernel_check_true
private theorem batch8226Part020_window15 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 855 = true :=
  (join_windows (step := 48) (j := 855) (join_windows (step := 24) (j := 1710) batch8226Part020_window15_piece3420 batch8226Part020_window15_piece3421) (join_windows (step := 24) (j := 1711) batch8226Part020_window15_piece3422 batch8226Part020_window15_piece3423))
private theorem batch8226Part020_through15 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 840 16 = true := Projected.grow batch8226Part020_through14 batch8226Part020_window15
private theorem batch8226Part020_window16_piece3424 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3424=true := by kernel_check_true
private theorem batch8226Part020_window16_piece3425 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3425=true := by kernel_check_true
private theorem batch8226Part020_window16_piece3426 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3426=true := by kernel_check_true
private theorem batch8226Part020_window16_piece3427 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3427=true := by kernel_check_true
private theorem batch8226Part020_window16 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 856 = true :=
  (join_windows (step := 48) (j := 856) (join_windows (step := 24) (j := 1712) batch8226Part020_window16_piece3424 batch8226Part020_window16_piece3425) (join_windows (step := 24) (j := 1713) batch8226Part020_window16_piece3426 batch8226Part020_window16_piece3427))
private theorem batch8226Part020_through16 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 840 17 = true := Projected.grow batch8226Part020_through15 batch8226Part020_window16
private theorem batch8226Part020_window17_piece3428 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3428=true := by kernel_check_true
private theorem batch8226Part020_window17_piece3429 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3429=true := by kernel_check_true
private theorem batch8226Part020_window17_piece3430 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3430=true := by kernel_check_true
private theorem batch8226Part020_window17_piece3431 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3431=true := by kernel_check_true
private theorem batch8226Part020_window17 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 857 = true :=
  (join_windows (step := 48) (j := 857) (join_windows (step := 24) (j := 1714) batch8226Part020_window17_piece3428 batch8226Part020_window17_piece3429) (join_windows (step := 24) (j := 1715) batch8226Part020_window17_piece3430 batch8226Part020_window17_piece3431))
private theorem batch8226Part020_through17 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 840 18 = true := Projected.grow batch8226Part020_through16 batch8226Part020_window17
private theorem batch8226Part020_window18_piece3432 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3432=true := by kernel_check_true
private theorem batch8226Part020_window18_piece3433 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3433=true := by kernel_check_true
private theorem batch8226Part020_window18_piece3434 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3434=true := by kernel_check_true
private theorem batch8226Part020_window18_piece3435 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3435=true := by kernel_check_true
private theorem batch8226Part020_window18 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 858 = true :=
  (join_windows (step := 48) (j := 858) (join_windows (step := 24) (j := 1716) batch8226Part020_window18_piece3432 batch8226Part020_window18_piece3433) (join_windows (step := 24) (j := 1717) batch8226Part020_window18_piece3434 batch8226Part020_window18_piece3435))
private theorem batch8226Part020_through18 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 840 19 = true := Projected.grow batch8226Part020_through17 batch8226Part020_window18
private theorem batch8226Part020_window19_piece3436 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3436=true := by kernel_check_true
private theorem batch8226Part020_window19_piece3437 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3437=true := by kernel_check_true
private theorem batch8226Part020_window19_piece3438 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3438=true := by kernel_check_true
private theorem batch8226Part020_window19_piece3439 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3439=true := by kernel_check_true
private theorem batch8226Part020_window19 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 859 = true :=
  (join_windows (step := 48) (j := 859) (join_windows (step := 24) (j := 1718) batch8226Part020_window19_piece3436 batch8226Part020_window19_piece3437) (join_windows (step := 24) (j := 1719) batch8226Part020_window19_piece3438 batch8226Part020_window19_piece3439))
private theorem batch8226Part020_through19 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 840 20 = true := Projected.grow batch8226Part020_through18 batch8226Part020_window19
private theorem batch8226Part020_window20_piece3440 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3440=true := by kernel_check_true
private theorem batch8226Part020_window20_piece3441 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3441=true := by kernel_check_true
private theorem batch8226Part020_window20_piece3442 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3442=true := by kernel_check_true
private theorem batch8226Part020_window20_piece3443 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3443=true := by kernel_check_true
private theorem batch8226Part020_window20 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 860 = true :=
  (join_windows (step := 48) (j := 860) (join_windows (step := 24) (j := 1720) batch8226Part020_window20_piece3440 batch8226Part020_window20_piece3441) (join_windows (step := 24) (j := 1721) batch8226Part020_window20_piece3442 batch8226Part020_window20_piece3443))
private theorem batch8226Part020_through20 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 840 21 = true := Projected.grow batch8226Part020_through19 batch8226Part020_window20
private theorem batch8226Part020_window21_piece3444 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3444=true := by kernel_check_true
private theorem batch8226Part020_window21_piece3445 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3445=true := by kernel_check_true
private theorem batch8226Part020_window21_piece3446 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3446=true := by kernel_check_true
private theorem batch8226Part020_window21_piece3447 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3447=true := by kernel_check_true
private theorem batch8226Part020_window21 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 861 = true :=
  (join_windows (step := 48) (j := 861) (join_windows (step := 24) (j := 1722) batch8226Part020_window21_piece3444 batch8226Part020_window21_piece3445) (join_windows (step := 24) (j := 1723) batch8226Part020_window21_piece3446 batch8226Part020_window21_piece3447))
private theorem batch8226Part020_through21 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 840 22 = true := Projected.grow batch8226Part020_through20 batch8226Part020_window21
private theorem batch8226Part020_window22_piece3448 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3448=true := by kernel_check_true
private theorem batch8226Part020_window22_piece3449 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3449=true := by kernel_check_true
private theorem batch8226Part020_window22_piece3450 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3450=true := by kernel_check_true
private theorem batch8226Part020_window22_piece3451 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3451=true := by kernel_check_true
private theorem batch8226Part020_window22 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 862 = true :=
  (join_windows (step := 48) (j := 862) (join_windows (step := 24) (j := 1724) batch8226Part020_window22_piece3448 batch8226Part020_window22_piece3449) (join_windows (step := 24) (j := 1725) batch8226Part020_window22_piece3450 batch8226Part020_window22_piece3451))
private theorem batch8226Part020_through22 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 840 23 = true := Projected.grow batch8226Part020_through21 batch8226Part020_window22
private theorem batch8226Part020_window23_piece3452 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3452=true := by kernel_check_true
private theorem batch8226Part020_window23_piece3453 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3453=true := by kernel_check_true
private theorem batch8226Part020_window23_piece3454 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3454=true := by kernel_check_true
private theorem batch8226Part020_window23_piece3455 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3455=true := by kernel_check_true
private theorem batch8226Part020_window23 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 863 = true :=
  (join_windows (step := 48) (j := 863) (join_windows (step := 24) (j := 1726) batch8226Part020_window23_piece3452 batch8226Part020_window23_piece3453) (join_windows (step := 24) (j := 1727) batch8226Part020_window23_piece3454 batch8226Part020_window23_piece3455))
private theorem batch8226Part020_through23 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 840 24 = true := Projected.grow batch8226Part020_through22 batch8226Part020_window23
private theorem batch8226Part020_window24_piece3456 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3456=true := by kernel_check_true
private theorem batch8226Part020_window24_piece3457 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3457=true := by kernel_check_true
private theorem batch8226Part020_window24_piece3458 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3458=true := by kernel_check_true
private theorem batch8226Part020_window24_piece3459 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3459=true := by kernel_check_true
private theorem batch8226Part020_window24 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 864 = true :=
  (join_windows (step := 48) (j := 864) (join_windows (step := 24) (j := 1728) batch8226Part020_window24_piece3456 batch8226Part020_window24_piece3457) (join_windows (step := 24) (j := 1729) batch8226Part020_window24_piece3458 batch8226Part020_window24_piece3459))
private theorem batch8226Part020_through24 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 840 25 = true := Projected.grow batch8226Part020_through23 batch8226Part020_window24
private theorem batch8226Part020_window25_piece3460 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3460=true := by kernel_check_true
private theorem batch8226Part020_window25_piece3461 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3461=true := by kernel_check_true
private theorem batch8226Part020_window25_piece3462 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3462=true := by kernel_check_true
private theorem batch8226Part020_window25_piece3463 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3463=true := by kernel_check_true
private theorem batch8226Part020_window25 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 865 = true :=
  (join_windows (step := 48) (j := 865) (join_windows (step := 24) (j := 1730) batch8226Part020_window25_piece3460 batch8226Part020_window25_piece3461) (join_windows (step := 24) (j := 1731) batch8226Part020_window25_piece3462 batch8226Part020_window25_piece3463))
private theorem batch8226Part020_through25 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 840 26 = true := Projected.grow batch8226Part020_through24 batch8226Part020_window25
private theorem batch8226Part020_window26_piece3464 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3464=true := by kernel_check_true
private theorem batch8226Part020_window26_piece3465 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3465=true := by kernel_check_true
private theorem batch8226Part020_window26_piece3466 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3466=true := by kernel_check_true
private theorem batch8226Part020_window26_piece3467 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3467=true := by kernel_check_true
private theorem batch8226Part020_window26 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 866 = true :=
  (join_windows (step := 48) (j := 866) (join_windows (step := 24) (j := 1732) batch8226Part020_window26_piece3464 batch8226Part020_window26_piece3465) (join_windows (step := 24) (j := 1733) batch8226Part020_window26_piece3466 batch8226Part020_window26_piece3467))
private theorem batch8226Part020_through26 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 840 27 = true := Projected.grow batch8226Part020_through25 batch8226Part020_window26
private theorem batch8226Part020_window27_piece3468 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3468=true := by kernel_check_true
private theorem batch8226Part020_window27_piece3469 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3469=true := by kernel_check_true
private theorem batch8226Part020_window27_piece3470 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3470=true := by kernel_check_true
private theorem batch8226Part020_window27_piece3471 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3471=true := by kernel_check_true
private theorem batch8226Part020_window27 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 867 = true :=
  (join_windows (step := 48) (j := 867) (join_windows (step := 24) (j := 1734) batch8226Part020_window27_piece3468 batch8226Part020_window27_piece3469) (join_windows (step := 24) (j := 1735) batch8226Part020_window27_piece3470 batch8226Part020_window27_piece3471))
private theorem batch8226Part020_through27 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 840 28 = true := Projected.grow batch8226Part020_through26 batch8226Part020_window27
private theorem batch8226Part020_window28_piece3472 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3472=true := by kernel_check_true
private theorem batch8226Part020_window28_piece3473 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3473=true := by kernel_check_true
private theorem batch8226Part020_window28_piece3474 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3474=true := by kernel_check_true
private theorem batch8226Part020_window28_piece3475 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3475=true := by kernel_check_true
private theorem batch8226Part020_window28 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 868 = true :=
  (join_windows (step := 48) (j := 868) (join_windows (step := 24) (j := 1736) batch8226Part020_window28_piece3472 batch8226Part020_window28_piece3473) (join_windows (step := 24) (j := 1737) batch8226Part020_window28_piece3474 batch8226Part020_window28_piece3475))
private theorem batch8226Part020_through28 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 840 29 = true := Projected.grow batch8226Part020_through27 batch8226Part020_window28
private theorem batch8226Part020_window29_piece3476 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3476=true := by kernel_check_true
private theorem batch8226Part020_window29_piece3477 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3477=true := by kernel_check_true
private theorem batch8226Part020_window29_piece3478 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3478=true := by kernel_check_true
private theorem batch8226Part020_window29_piece3479 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3479=true := by kernel_check_true
private theorem batch8226Part020_window29 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 869 = true :=
  (join_windows (step := 48) (j := 869) (join_windows (step := 24) (j := 1738) batch8226Part020_window29_piece3476 batch8226Part020_window29_piece3477) (join_windows (step := 24) (j := 1739) batch8226Part020_window29_piece3478 batch8226Part020_window29_piece3479))
private theorem batch8226Part020_through29 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 840 30 = true := Projected.grow batch8226Part020_through28 batch8226Part020_window29
private theorem batch8226Part020_window30_piece3480 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3480=true := by kernel_check_true
private theorem batch8226Part020_window30_piece3481 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3481=true := by kernel_check_true
private theorem batch8226Part020_window30_piece3482 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3482=true := by kernel_check_true
private theorem batch8226Part020_window30_piece3483 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3483=true := by kernel_check_true
private theorem batch8226Part020_window30 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 870 = true :=
  (join_windows (step := 48) (j := 870) (join_windows (step := 24) (j := 1740) batch8226Part020_window30_piece3480 batch8226Part020_window30_piece3481) (join_windows (step := 24) (j := 1741) batch8226Part020_window30_piece3482 batch8226Part020_window30_piece3483))
private theorem batch8226Part020_through30 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 840 31 = true := Projected.grow batch8226Part020_through29 batch8226Part020_window30
private theorem batch8226Part020_window31_piece3484 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3484=true := by kernel_check_true
private theorem batch8226Part020_window31_piece3485 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3485=true := by kernel_check_true
private theorem batch8226Part020_window31_piece3486 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3486=true := by kernel_check_true
private theorem batch8226Part020_window31_piece3487 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3487=true := by kernel_check_true
private theorem batch8226Part020_window31 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 871 = true :=
  (join_windows (step := 48) (j := 871) (join_windows (step := 24) (j := 1742) batch8226Part020_window31_piece3484 batch8226Part020_window31_piece3485) (join_windows (step := 24) (j := 1743) batch8226Part020_window31_piece3486 batch8226Part020_window31_piece3487))
private theorem batch8226Part020_through31 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 840 32 = true := Projected.grow batch8226Part020_through30 batch8226Part020_window31
private theorem batch8226Part020_window32_piece3488 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3488=true := by kernel_check_true
private theorem batch8226Part020_window32_piece3489 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3489=true := by kernel_check_true
private theorem batch8226Part020_window32_piece3490 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3490=true := by kernel_check_true
private theorem batch8226Part020_window32_piece3491 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3491=true := by kernel_check_true
private theorem batch8226Part020_window32 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 872 = true :=
  (join_windows (step := 48) (j := 872) (join_windows (step := 24) (j := 1744) batch8226Part020_window32_piece3488 batch8226Part020_window32_piece3489) (join_windows (step := 24) (j := 1745) batch8226Part020_window32_piece3490 batch8226Part020_window32_piece3491))
private theorem batch8226Part020_through32 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 840 33 = true := Projected.grow batch8226Part020_through31 batch8226Part020_window32
private theorem batch8226Part020_window33_piece3492 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3492=true := by kernel_check_true
private theorem batch8226Part020_window33_piece3493 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3493=true := by kernel_check_true
private theorem batch8226Part020_window33_piece3494 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3494=true := by kernel_check_true
private theorem batch8226Part020_window33_piece3495 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3495=true := by kernel_check_true
private theorem batch8226Part020_window33 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 873 = true :=
  (join_windows (step := 48) (j := 873) (join_windows (step := 24) (j := 1746) batch8226Part020_window33_piece3492 batch8226Part020_window33_piece3493) (join_windows (step := 24) (j := 1747) batch8226Part020_window33_piece3494 batch8226Part020_window33_piece3495))
private theorem batch8226Part020_through33 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 840 34 = true := Projected.grow batch8226Part020_through32 batch8226Part020_window33
private theorem batch8226Part020_window34_piece3496 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3496=true := by kernel_check_true
private theorem batch8226Part020_window34_piece3497 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3497=true := by kernel_check_true
private theorem batch8226Part020_window34_piece3498 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3498=true := by kernel_check_true
private theorem batch8226Part020_window34_piece3499 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3499=true := by kernel_check_true
private theorem batch8226Part020_window34 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 874 = true :=
  (join_windows (step := 48) (j := 874) (join_windows (step := 24) (j := 1748) batch8226Part020_window34_piece3496 batch8226Part020_window34_piece3497) (join_windows (step := 24) (j := 1749) batch8226Part020_window34_piece3498 batch8226Part020_window34_piece3499))
private theorem batch8226Part020_through34 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 840 35 = true := Projected.grow batch8226Part020_through33 batch8226Part020_window34
private theorem batch8226Part020_window35_piece3500 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3500=true := by kernel_check_true
private theorem batch8226Part020_window35_piece3501 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3501=true := by kernel_check_true
private theorem batch8226Part020_window35_piece3502 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3502=true := by kernel_check_true
private theorem batch8226Part020_window35_piece3503 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3503=true := by kernel_check_true
private theorem batch8226Part020_window35 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 875 = true :=
  (join_windows (step := 48) (j := 875) (join_windows (step := 24) (j := 1750) batch8226Part020_window35_piece3500 batch8226Part020_window35_piece3501) (join_windows (step := 24) (j := 1751) batch8226Part020_window35_piece3502 batch8226Part020_window35_piece3503))
private theorem batch8226Part020_through35 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 840 36 = true := Projected.grow batch8226Part020_through34 batch8226Part020_window35
private theorem batch8226Part020_window36_piece3504 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3504=true := by kernel_check_true
private theorem batch8226Part020_window36_piece3505 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3505=true := by kernel_check_true
private theorem batch8226Part020_window36_piece3506 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3506=true := by kernel_check_true
private theorem batch8226Part020_window36_piece3507 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3507=true := by kernel_check_true
private theorem batch8226Part020_window36 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 876 = true :=
  (join_windows (step := 48) (j := 876) (join_windows (step := 24) (j := 1752) batch8226Part020_window36_piece3504 batch8226Part020_window36_piece3505) (join_windows (step := 24) (j := 1753) batch8226Part020_window36_piece3506 batch8226Part020_window36_piece3507))
private theorem batch8226Part020_through36 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 840 37 = true := Projected.grow batch8226Part020_through35 batch8226Part020_window36
private theorem batch8226Part020_window37_piece3508 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3508=true := by kernel_check_true
private theorem batch8226Part020_window37_piece3509 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3509=true := by kernel_check_true
private theorem batch8226Part020_window37_piece3510 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3510=true := by kernel_check_true
private theorem batch8226Part020_window37_piece3511 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3511=true := by kernel_check_true
private theorem batch8226Part020_window37 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 877 = true :=
  (join_windows (step := 48) (j := 877) (join_windows (step := 24) (j := 1754) batch8226Part020_window37_piece3508 batch8226Part020_window37_piece3509) (join_windows (step := 24) (j := 1755) batch8226Part020_window37_piece3510 batch8226Part020_window37_piece3511))
private theorem batch8226Part020_through37 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 840 38 = true := Projected.grow batch8226Part020_through36 batch8226Part020_window37
private theorem batch8226Part020_window38_piece3512 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3512=true := by kernel_check_true
private theorem batch8226Part020_window38_piece3513 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3513=true := by kernel_check_true
private theorem batch8226Part020_window38_piece3514 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3514=true := by kernel_check_true
private theorem batch8226Part020_window38_piece3515 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3515=true := by kernel_check_true
private theorem batch8226Part020_window38 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 878 = true :=
  (join_windows (step := 48) (j := 878) (join_windows (step := 24) (j := 1756) batch8226Part020_window38_piece3512 batch8226Part020_window38_piece3513) (join_windows (step := 24) (j := 1757) batch8226Part020_window38_piece3514 batch8226Part020_window38_piece3515))
private theorem batch8226Part020_through38 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 840 39 = true := Projected.grow batch8226Part020_through37 batch8226Part020_window38
private theorem batch8226Part020_window39_piece3516 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3516=true := by kernel_check_true
private theorem batch8226Part020_window39_piece3517 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3517=true := by kernel_check_true
private theorem batch8226Part020_window39_piece3518 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3518=true := by kernel_check_true
private theorem batch8226Part020_window39_piece3519 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3519=true := by kernel_check_true
private theorem batch8226Part020_window39 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 879 = true :=
  (join_windows (step := 48) (j := 879) (join_windows (step := 24) (j := 1758) batch8226Part020_window39_piece3516 batch8226Part020_window39_piece3517) (join_windows (step := 24) (j := 1759) batch8226Part020_window39_piece3518 batch8226Part020_window39_piece3519))
private theorem batch8226Part020_through39 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 840 40 = true := Projected.grow batch8226Part020_through38 batch8226Part020_window39
private theorem batch8226Part020_window40_piece3520 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3520=true := by kernel_check_true
private theorem batch8226Part020_window40_piece3521 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3521=true := by kernel_check_true
private theorem batch8226Part020_window40_piece3522 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3522=true := by kernel_check_true
private theorem batch8226Part020_window40_piece3523 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3523=true := by kernel_check_true
private theorem batch8226Part020_window40 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 880 = true :=
  (join_windows (step := 48) (j := 880) (join_windows (step := 24) (j := 1760) batch8226Part020_window40_piece3520 batch8226Part020_window40_piece3521) (join_windows (step := 24) (j := 1761) batch8226Part020_window40_piece3522 batch8226Part020_window40_piece3523))
private theorem batch8226Part020_through40 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 840 41 = true := Projected.grow batch8226Part020_through39 batch8226Part020_window40
private theorem batch8226Part020_window41_piece3524 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3524=true := by kernel_check_true
private theorem batch8226Part020_window41_piece3525 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3525=true := by kernel_check_true
private theorem batch8226Part020_window41_piece3526 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3526=true := by kernel_check_true
private theorem batch8226Part020_window41_piece3527 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3527=true := by kernel_check_true
private theorem batch8226Part020_window41 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 881 = true :=
  (join_windows (step := 48) (j := 881) (join_windows (step := 24) (j := 1762) batch8226Part020_window41_piece3524 batch8226Part020_window41_piece3525) (join_windows (step := 24) (j := 1763) batch8226Part020_window41_piece3526 batch8226Part020_window41_piece3527))
private theorem batch8226Part020_through41 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 840 42 = true := Projected.grow batch8226Part020_through40 batch8226Part020_window41
theorem batch8226Part020 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 840 42 = true := batch8226Part020_through41

end Levine.BookPair.IntegerChecks
