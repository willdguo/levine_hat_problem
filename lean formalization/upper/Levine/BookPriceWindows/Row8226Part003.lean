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


private theorem batch8226Part003_initial : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 126 0 = true := rfl
private theorem batch8226Part003_window0_piece504 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 504=true := by kernel_check_true
private theorem batch8226Part003_window0_piece505 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 505=true := by kernel_check_true
private theorem batch8226Part003_window0_piece506 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 506=true := by kernel_check_true
private theorem batch8226Part003_window0_piece507 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 507=true := by kernel_check_true
private theorem batch8226Part003_window0 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 126 = true :=
  (join_windows (step := 48) (j := 126) (join_windows (step := 24) (j := 252) batch8226Part003_window0_piece504 batch8226Part003_window0_piece505) (join_windows (step := 24) (j := 253) batch8226Part003_window0_piece506 batch8226Part003_window0_piece507))
private theorem batch8226Part003_through0 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 126 1 = true := Projected.grow batch8226Part003_initial batch8226Part003_window0
private theorem batch8226Part003_window1_piece508 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 508=true := by kernel_check_true
private theorem batch8226Part003_window1_piece509 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 509=true := by kernel_check_true
private theorem batch8226Part003_window1_piece510 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 510=true := by kernel_check_true
private theorem batch8226Part003_window1_piece511 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 511=true := by kernel_check_true
private theorem batch8226Part003_window1 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 127 = true :=
  (join_windows (step := 48) (j := 127) (join_windows (step := 24) (j := 254) batch8226Part003_window1_piece508 batch8226Part003_window1_piece509) (join_windows (step := 24) (j := 255) batch8226Part003_window1_piece510 batch8226Part003_window1_piece511))
private theorem batch8226Part003_through1 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 126 2 = true := Projected.grow batch8226Part003_through0 batch8226Part003_window1
private theorem batch8226Part003_window2_piece512 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 512=true := by kernel_check_true
private theorem batch8226Part003_window2_piece513 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 513=true := by kernel_check_true
private theorem batch8226Part003_window2_piece514 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 514=true := by kernel_check_true
private theorem batch8226Part003_window2_piece515 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 515=true := by kernel_check_true
private theorem batch8226Part003_window2 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 128 = true :=
  (join_windows (step := 48) (j := 128) (join_windows (step := 24) (j := 256) batch8226Part003_window2_piece512 batch8226Part003_window2_piece513) (join_windows (step := 24) (j := 257) batch8226Part003_window2_piece514 batch8226Part003_window2_piece515))
private theorem batch8226Part003_through2 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 126 3 = true := Projected.grow batch8226Part003_through1 batch8226Part003_window2
private theorem batch8226Part003_window3_piece516 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 516=true := by kernel_check_true
private theorem batch8226Part003_window3_piece517 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 517=true := by kernel_check_true
private theorem batch8226Part003_window3_piece518 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 518=true := by kernel_check_true
private theorem batch8226Part003_window3_piece519 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 519=true := by kernel_check_true
private theorem batch8226Part003_window3 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 129 = true :=
  (join_windows (step := 48) (j := 129) (join_windows (step := 24) (j := 258) batch8226Part003_window3_piece516 batch8226Part003_window3_piece517) (join_windows (step := 24) (j := 259) batch8226Part003_window3_piece518 batch8226Part003_window3_piece519))
private theorem batch8226Part003_through3 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 126 4 = true := Projected.grow batch8226Part003_through2 batch8226Part003_window3
private theorem batch8226Part003_window4_piece520 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 520=true := by kernel_check_true
private theorem batch8226Part003_window4_piece521 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 521=true := by kernel_check_true
private theorem batch8226Part003_window4_piece522 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 522=true := by kernel_check_true
private theorem batch8226Part003_window4_piece523 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 523=true := by kernel_check_true
private theorem batch8226Part003_window4 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 130 = true :=
  (join_windows (step := 48) (j := 130) (join_windows (step := 24) (j := 260) batch8226Part003_window4_piece520 batch8226Part003_window4_piece521) (join_windows (step := 24) (j := 261) batch8226Part003_window4_piece522 batch8226Part003_window4_piece523))
private theorem batch8226Part003_through4 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 126 5 = true := Projected.grow batch8226Part003_through3 batch8226Part003_window4
private theorem batch8226Part003_window5_piece524 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 524=true := by kernel_check_true
private theorem batch8226Part003_window5_piece525 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 525=true := by kernel_check_true
private theorem batch8226Part003_window5_piece526 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 526=true := by kernel_check_true
private theorem batch8226Part003_window5_piece527 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 527=true := by kernel_check_true
private theorem batch8226Part003_window5 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 131 = true :=
  (join_windows (step := 48) (j := 131) (join_windows (step := 24) (j := 262) batch8226Part003_window5_piece524 batch8226Part003_window5_piece525) (join_windows (step := 24) (j := 263) batch8226Part003_window5_piece526 batch8226Part003_window5_piece527))
private theorem batch8226Part003_through5 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 126 6 = true := Projected.grow batch8226Part003_through4 batch8226Part003_window5
private theorem batch8226Part003_window6_piece528 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 528=true := by kernel_check_true
private theorem batch8226Part003_window6_piece529 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 529=true := by kernel_check_true
private theorem batch8226Part003_window6_piece530 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 530=true := by kernel_check_true
private theorem batch8226Part003_window6_piece531 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 531=true := by kernel_check_true
private theorem batch8226Part003_window6 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 132 = true :=
  (join_windows (step := 48) (j := 132) (join_windows (step := 24) (j := 264) batch8226Part003_window6_piece528 batch8226Part003_window6_piece529) (join_windows (step := 24) (j := 265) batch8226Part003_window6_piece530 batch8226Part003_window6_piece531))
private theorem batch8226Part003_through6 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 126 7 = true := Projected.grow batch8226Part003_through5 batch8226Part003_window6
private theorem batch8226Part003_window7_piece532 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 532=true := by kernel_check_true
private theorem batch8226Part003_window7_piece533 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 533=true := by kernel_check_true
private theorem batch8226Part003_window7_piece534 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 534=true := by kernel_check_true
private theorem batch8226Part003_window7_piece535 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 535=true := by kernel_check_true
private theorem batch8226Part003_window7 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 133 = true :=
  (join_windows (step := 48) (j := 133) (join_windows (step := 24) (j := 266) batch8226Part003_window7_piece532 batch8226Part003_window7_piece533) (join_windows (step := 24) (j := 267) batch8226Part003_window7_piece534 batch8226Part003_window7_piece535))
private theorem batch8226Part003_through7 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 126 8 = true := Projected.grow batch8226Part003_through6 batch8226Part003_window7
private theorem batch8226Part003_window8_piece536 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 536=true := by kernel_check_true
private theorem batch8226Part003_window8_piece537 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 537=true := by kernel_check_true
private theorem batch8226Part003_window8_piece538 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 538=true := by kernel_check_true
private theorem batch8226Part003_window8_piece539 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 539=true := by kernel_check_true
private theorem batch8226Part003_window8 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 134 = true :=
  (join_windows (step := 48) (j := 134) (join_windows (step := 24) (j := 268) batch8226Part003_window8_piece536 batch8226Part003_window8_piece537) (join_windows (step := 24) (j := 269) batch8226Part003_window8_piece538 batch8226Part003_window8_piece539))
private theorem batch8226Part003_through8 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 126 9 = true := Projected.grow batch8226Part003_through7 batch8226Part003_window8
private theorem batch8226Part003_window9_piece540 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 540=true := by kernel_check_true
private theorem batch8226Part003_window9_piece541 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 541=true := by kernel_check_true
private theorem batch8226Part003_window9_piece542 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 542=true := by kernel_check_true
private theorem batch8226Part003_window9_piece543 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 543=true := by kernel_check_true
private theorem batch8226Part003_window9 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 135 = true :=
  (join_windows (step := 48) (j := 135) (join_windows (step := 24) (j := 270) batch8226Part003_window9_piece540 batch8226Part003_window9_piece541) (join_windows (step := 24) (j := 271) batch8226Part003_window9_piece542 batch8226Part003_window9_piece543))
private theorem batch8226Part003_through9 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 126 10 = true := Projected.grow batch8226Part003_through8 batch8226Part003_window9
private theorem batch8226Part003_window10_piece544 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 544=true := by kernel_check_true
private theorem batch8226Part003_window10_piece545 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 545=true := by kernel_check_true
private theorem batch8226Part003_window10_piece546 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 546=true := by kernel_check_true
private theorem batch8226Part003_window10_piece547 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 547=true := by kernel_check_true
private theorem batch8226Part003_window10 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 136 = true :=
  (join_windows (step := 48) (j := 136) (join_windows (step := 24) (j := 272) batch8226Part003_window10_piece544 batch8226Part003_window10_piece545) (join_windows (step := 24) (j := 273) batch8226Part003_window10_piece546 batch8226Part003_window10_piece547))
private theorem batch8226Part003_through10 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 126 11 = true := Projected.grow batch8226Part003_through9 batch8226Part003_window10
private theorem batch8226Part003_window11_piece548 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 548=true := by kernel_check_true
private theorem batch8226Part003_window11_piece549 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 549=true := by kernel_check_true
private theorem batch8226Part003_window11_piece550 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 550=true := by kernel_check_true
private theorem batch8226Part003_window11_piece551 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 551=true := by kernel_check_true
private theorem batch8226Part003_window11 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 137 = true :=
  (join_windows (step := 48) (j := 137) (join_windows (step := 24) (j := 274) batch8226Part003_window11_piece548 batch8226Part003_window11_piece549) (join_windows (step := 24) (j := 275) batch8226Part003_window11_piece550 batch8226Part003_window11_piece551))
private theorem batch8226Part003_through11 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 126 12 = true := Projected.grow batch8226Part003_through10 batch8226Part003_window11
private theorem batch8226Part003_window12_piece552 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 552=true := by kernel_check_true
private theorem batch8226Part003_window12_piece553 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 553=true := by kernel_check_true
private theorem batch8226Part003_window12_piece554 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 554=true := by kernel_check_true
private theorem batch8226Part003_window12_piece555 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 555=true := by kernel_check_true
private theorem batch8226Part003_window12 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 138 = true :=
  (join_windows (step := 48) (j := 138) (join_windows (step := 24) (j := 276) batch8226Part003_window12_piece552 batch8226Part003_window12_piece553) (join_windows (step := 24) (j := 277) batch8226Part003_window12_piece554 batch8226Part003_window12_piece555))
private theorem batch8226Part003_through12 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 126 13 = true := Projected.grow batch8226Part003_through11 batch8226Part003_window12
private theorem batch8226Part003_window13_piece556 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 556=true := by kernel_check_true
private theorem batch8226Part003_window13_piece557 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 557=true := by kernel_check_true
private theorem batch8226Part003_window13_piece558 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 558=true := by kernel_check_true
private theorem batch8226Part003_window13_piece559 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 559=true := by kernel_check_true
private theorem batch8226Part003_window13 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 139 = true :=
  (join_windows (step := 48) (j := 139) (join_windows (step := 24) (j := 278) batch8226Part003_window13_piece556 batch8226Part003_window13_piece557) (join_windows (step := 24) (j := 279) batch8226Part003_window13_piece558 batch8226Part003_window13_piece559))
private theorem batch8226Part003_through13 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 126 14 = true := Projected.grow batch8226Part003_through12 batch8226Part003_window13
private theorem batch8226Part003_window14_piece560 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 560=true := by kernel_check_true
private theorem batch8226Part003_window14_piece561 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 561=true := by kernel_check_true
private theorem batch8226Part003_window14_piece562 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 562=true := by kernel_check_true
private theorem batch8226Part003_window14_piece563 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 563=true := by kernel_check_true
private theorem batch8226Part003_window14 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 140 = true :=
  (join_windows (step := 48) (j := 140) (join_windows (step := 24) (j := 280) batch8226Part003_window14_piece560 batch8226Part003_window14_piece561) (join_windows (step := 24) (j := 281) batch8226Part003_window14_piece562 batch8226Part003_window14_piece563))
private theorem batch8226Part003_through14 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 126 15 = true := Projected.grow batch8226Part003_through13 batch8226Part003_window14
private theorem batch8226Part003_window15_piece564 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 564=true := by kernel_check_true
private theorem batch8226Part003_window15_piece565 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 565=true := by kernel_check_true
private theorem batch8226Part003_window15_piece566 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 566=true := by kernel_check_true
private theorem batch8226Part003_window15_piece567 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 567=true := by kernel_check_true
private theorem batch8226Part003_window15 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 141 = true :=
  (join_windows (step := 48) (j := 141) (join_windows (step := 24) (j := 282) batch8226Part003_window15_piece564 batch8226Part003_window15_piece565) (join_windows (step := 24) (j := 283) batch8226Part003_window15_piece566 batch8226Part003_window15_piece567))
private theorem batch8226Part003_through15 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 126 16 = true := Projected.grow batch8226Part003_through14 batch8226Part003_window15
private theorem batch8226Part003_window16_piece568 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 568=true := by kernel_check_true
private theorem batch8226Part003_window16_piece569 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 569=true := by kernel_check_true
private theorem batch8226Part003_window16_piece570 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 570=true := by kernel_check_true
private theorem batch8226Part003_window16_piece571 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 571=true := by kernel_check_true
private theorem batch8226Part003_window16 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 142 = true :=
  (join_windows (step := 48) (j := 142) (join_windows (step := 24) (j := 284) batch8226Part003_window16_piece568 batch8226Part003_window16_piece569) (join_windows (step := 24) (j := 285) batch8226Part003_window16_piece570 batch8226Part003_window16_piece571))
private theorem batch8226Part003_through16 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 126 17 = true := Projected.grow batch8226Part003_through15 batch8226Part003_window16
private theorem batch8226Part003_window17_piece572 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 572=true := by kernel_check_true
private theorem batch8226Part003_window17_piece573 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 573=true := by kernel_check_true
private theorem batch8226Part003_window17_piece574 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 574=true := by kernel_check_true
private theorem batch8226Part003_window17_piece575 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 575=true := by kernel_check_true
private theorem batch8226Part003_window17 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 143 = true :=
  (join_windows (step := 48) (j := 143) (join_windows (step := 24) (j := 286) batch8226Part003_window17_piece572 batch8226Part003_window17_piece573) (join_windows (step := 24) (j := 287) batch8226Part003_window17_piece574 batch8226Part003_window17_piece575))
private theorem batch8226Part003_through17 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 126 18 = true := Projected.grow batch8226Part003_through16 batch8226Part003_window17
private theorem batch8226Part003_window18_piece576 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 576=true := by kernel_check_true
private theorem batch8226Part003_window18_piece577 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 577=true := by kernel_check_true
private theorem batch8226Part003_window18_piece578 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 578=true := by kernel_check_true
private theorem batch8226Part003_window18_piece579 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 579=true := by kernel_check_true
private theorem batch8226Part003_window18 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 144 = true :=
  (join_windows (step := 48) (j := 144) (join_windows (step := 24) (j := 288) batch8226Part003_window18_piece576 batch8226Part003_window18_piece577) (join_windows (step := 24) (j := 289) batch8226Part003_window18_piece578 batch8226Part003_window18_piece579))
private theorem batch8226Part003_through18 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 126 19 = true := Projected.grow batch8226Part003_through17 batch8226Part003_window18
private theorem batch8226Part003_window19_piece580 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 580=true := by kernel_check_true
private theorem batch8226Part003_window19_piece581 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 581=true := by kernel_check_true
private theorem batch8226Part003_window19_piece582 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 582=true := by kernel_check_true
private theorem batch8226Part003_window19_piece583 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 583=true := by kernel_check_true
private theorem batch8226Part003_window19 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 145 = true :=
  (join_windows (step := 48) (j := 145) (join_windows (step := 24) (j := 290) batch8226Part003_window19_piece580 batch8226Part003_window19_piece581) (join_windows (step := 24) (j := 291) batch8226Part003_window19_piece582 batch8226Part003_window19_piece583))
private theorem batch8226Part003_through19 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 126 20 = true := Projected.grow batch8226Part003_through18 batch8226Part003_window19
private theorem batch8226Part003_window20_piece584 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 584=true := by kernel_check_true
private theorem batch8226Part003_window20_piece585 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 585=true := by kernel_check_true
private theorem batch8226Part003_window20_piece586 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 586=true := by kernel_check_true
private theorem batch8226Part003_window20_piece587 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 587=true := by kernel_check_true
private theorem batch8226Part003_window20 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 146 = true :=
  (join_windows (step := 48) (j := 146) (join_windows (step := 24) (j := 292) batch8226Part003_window20_piece584 batch8226Part003_window20_piece585) (join_windows (step := 24) (j := 293) batch8226Part003_window20_piece586 batch8226Part003_window20_piece587))
private theorem batch8226Part003_through20 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 126 21 = true := Projected.grow batch8226Part003_through19 batch8226Part003_window20
private theorem batch8226Part003_window21_piece588 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 588=true := by kernel_check_true
private theorem batch8226Part003_window21_piece589 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 589=true := by kernel_check_true
private theorem batch8226Part003_window21_piece590 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 590=true := by kernel_check_true
private theorem batch8226Part003_window21_piece591 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 591=true := by kernel_check_true
private theorem batch8226Part003_window21 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 147 = true :=
  (join_windows (step := 48) (j := 147) (join_windows (step := 24) (j := 294) batch8226Part003_window21_piece588 batch8226Part003_window21_piece589) (join_windows (step := 24) (j := 295) batch8226Part003_window21_piece590 batch8226Part003_window21_piece591))
private theorem batch8226Part003_through21 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 126 22 = true := Projected.grow batch8226Part003_through20 batch8226Part003_window21
private theorem batch8226Part003_window22_piece592 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 592=true := by kernel_check_true
private theorem batch8226Part003_window22_piece593 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 593=true := by kernel_check_true
private theorem batch8226Part003_window22_piece594 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 594=true := by kernel_check_true
private theorem batch8226Part003_window22_piece595 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 595=true := by kernel_check_true
private theorem batch8226Part003_window22 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 148 = true :=
  (join_windows (step := 48) (j := 148) (join_windows (step := 24) (j := 296) batch8226Part003_window22_piece592 batch8226Part003_window22_piece593) (join_windows (step := 24) (j := 297) batch8226Part003_window22_piece594 batch8226Part003_window22_piece595))
private theorem batch8226Part003_through22 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 126 23 = true := Projected.grow batch8226Part003_through21 batch8226Part003_window22
private theorem batch8226Part003_window23_piece596 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 596=true := by kernel_check_true
private theorem batch8226Part003_window23_piece597 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 597=true := by kernel_check_true
private theorem batch8226Part003_window23_piece598 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 598=true := by kernel_check_true
private theorem batch8226Part003_window23_piece599 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 599=true := by kernel_check_true
private theorem batch8226Part003_window23 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 149 = true :=
  (join_windows (step := 48) (j := 149) (join_windows (step := 24) (j := 298) batch8226Part003_window23_piece596 batch8226Part003_window23_piece597) (join_windows (step := 24) (j := 299) batch8226Part003_window23_piece598 batch8226Part003_window23_piece599))
private theorem batch8226Part003_through23 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 126 24 = true := Projected.grow batch8226Part003_through22 batch8226Part003_window23
private theorem batch8226Part003_window24_piece600 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 600=true := by kernel_check_true
private theorem batch8226Part003_window24_piece601 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 601=true := by kernel_check_true
private theorem batch8226Part003_window24_piece602 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 602=true := by kernel_check_true
private theorem batch8226Part003_window24_piece603 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 603=true := by kernel_check_true
private theorem batch8226Part003_window24 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 150 = true :=
  (join_windows (step := 48) (j := 150) (join_windows (step := 24) (j := 300) batch8226Part003_window24_piece600 batch8226Part003_window24_piece601) (join_windows (step := 24) (j := 301) batch8226Part003_window24_piece602 batch8226Part003_window24_piece603))
private theorem batch8226Part003_through24 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 126 25 = true := Projected.grow batch8226Part003_through23 batch8226Part003_window24
private theorem batch8226Part003_window25_piece604 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 604=true := by kernel_check_true
private theorem batch8226Part003_window25_piece605 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 605=true := by kernel_check_true
private theorem batch8226Part003_window25_piece606 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 606=true := by kernel_check_true
private theorem batch8226Part003_window25_piece607 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 607=true := by kernel_check_true
private theorem batch8226Part003_window25 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 151 = true :=
  (join_windows (step := 48) (j := 151) (join_windows (step := 24) (j := 302) batch8226Part003_window25_piece604 batch8226Part003_window25_piece605) (join_windows (step := 24) (j := 303) batch8226Part003_window25_piece606 batch8226Part003_window25_piece607))
private theorem batch8226Part003_through25 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 126 26 = true := Projected.grow batch8226Part003_through24 batch8226Part003_window25
private theorem batch8226Part003_window26_piece608 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 608=true := by kernel_check_true
private theorem batch8226Part003_window26_piece609 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 609=true := by kernel_check_true
private theorem batch8226Part003_window26_piece610 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 610=true := by kernel_check_true
private theorem batch8226Part003_window26_piece611 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 611=true := by kernel_check_true
private theorem batch8226Part003_window26 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 152 = true :=
  (join_windows (step := 48) (j := 152) (join_windows (step := 24) (j := 304) batch8226Part003_window26_piece608 batch8226Part003_window26_piece609) (join_windows (step := 24) (j := 305) batch8226Part003_window26_piece610 batch8226Part003_window26_piece611))
private theorem batch8226Part003_through26 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 126 27 = true := Projected.grow batch8226Part003_through25 batch8226Part003_window26
private theorem batch8226Part003_window27_piece612 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 612=true := by kernel_check_true
private theorem batch8226Part003_window27_piece613 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 613=true := by kernel_check_true
private theorem batch8226Part003_window27_piece614 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 614=true := by kernel_check_true
private theorem batch8226Part003_window27_piece615 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 615=true := by kernel_check_true
private theorem batch8226Part003_window27 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 153 = true :=
  (join_windows (step := 48) (j := 153) (join_windows (step := 24) (j := 306) batch8226Part003_window27_piece612 batch8226Part003_window27_piece613) (join_windows (step := 24) (j := 307) batch8226Part003_window27_piece614 batch8226Part003_window27_piece615))
private theorem batch8226Part003_through27 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 126 28 = true := Projected.grow batch8226Part003_through26 batch8226Part003_window27
private theorem batch8226Part003_window28_piece616 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 616=true := by kernel_check_true
private theorem batch8226Part003_window28_piece617 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 617=true := by kernel_check_true
private theorem batch8226Part003_window28_piece618 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 618=true := by kernel_check_true
private theorem batch8226Part003_window28_piece619 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 619=true := by kernel_check_true
private theorem batch8226Part003_window28 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 154 = true :=
  (join_windows (step := 48) (j := 154) (join_windows (step := 24) (j := 308) batch8226Part003_window28_piece616 batch8226Part003_window28_piece617) (join_windows (step := 24) (j := 309) batch8226Part003_window28_piece618 batch8226Part003_window28_piece619))
private theorem batch8226Part003_through28 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 126 29 = true := Projected.grow batch8226Part003_through27 batch8226Part003_window28
private theorem batch8226Part003_window29_piece620 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 620=true := by kernel_check_true
private theorem batch8226Part003_window29_piece621 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 621=true := by kernel_check_true
private theorem batch8226Part003_window29_piece622 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 622=true := by kernel_check_true
private theorem batch8226Part003_window29_piece623 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 623=true := by kernel_check_true
private theorem batch8226Part003_window29 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 155 = true :=
  (join_windows (step := 48) (j := 155) (join_windows (step := 24) (j := 310) batch8226Part003_window29_piece620 batch8226Part003_window29_piece621) (join_windows (step := 24) (j := 311) batch8226Part003_window29_piece622 batch8226Part003_window29_piece623))
private theorem batch8226Part003_through29 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 126 30 = true := Projected.grow batch8226Part003_through28 batch8226Part003_window29
private theorem batch8226Part003_window30_piece624 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 624=true := by kernel_check_true
private theorem batch8226Part003_window30_piece625 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 625=true := by kernel_check_true
private theorem batch8226Part003_window30_piece626 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 626=true := by kernel_check_true
private theorem batch8226Part003_window30_piece627 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 627=true := by kernel_check_true
private theorem batch8226Part003_window30 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 156 = true :=
  (join_windows (step := 48) (j := 156) (join_windows (step := 24) (j := 312) batch8226Part003_window30_piece624 batch8226Part003_window30_piece625) (join_windows (step := 24) (j := 313) batch8226Part003_window30_piece626 batch8226Part003_window30_piece627))
private theorem batch8226Part003_through30 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 126 31 = true := Projected.grow batch8226Part003_through29 batch8226Part003_window30
private theorem batch8226Part003_window31_piece628 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 628=true := by kernel_check_true
private theorem batch8226Part003_window31_piece629 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 629=true := by kernel_check_true
private theorem batch8226Part003_window31_piece630 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 630=true := by kernel_check_true
private theorem batch8226Part003_window31_piece631 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 631=true := by kernel_check_true
private theorem batch8226Part003_window31 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 157 = true :=
  (join_windows (step := 48) (j := 157) (join_windows (step := 24) (j := 314) batch8226Part003_window31_piece628 batch8226Part003_window31_piece629) (join_windows (step := 24) (j := 315) batch8226Part003_window31_piece630 batch8226Part003_window31_piece631))
private theorem batch8226Part003_through31 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 126 32 = true := Projected.grow batch8226Part003_through30 batch8226Part003_window31
private theorem batch8226Part003_window32_piece632 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 632=true := by kernel_check_true
private theorem batch8226Part003_window32_piece633 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 633=true := by kernel_check_true
private theorem batch8226Part003_window32_piece634 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 634=true := by kernel_check_true
private theorem batch8226Part003_window32_piece635 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 635=true := by kernel_check_true
private theorem batch8226Part003_window32 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 158 = true :=
  (join_windows (step := 48) (j := 158) (join_windows (step := 24) (j := 316) batch8226Part003_window32_piece632 batch8226Part003_window32_piece633) (join_windows (step := 24) (j := 317) batch8226Part003_window32_piece634 batch8226Part003_window32_piece635))
private theorem batch8226Part003_through32 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 126 33 = true := Projected.grow batch8226Part003_through31 batch8226Part003_window32
private theorem batch8226Part003_window33_piece636 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 636=true := by kernel_check_true
private theorem batch8226Part003_window33_piece637 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 637=true := by kernel_check_true
private theorem batch8226Part003_window33_piece638 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 638=true := by kernel_check_true
private theorem batch8226Part003_window33_piece639 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 639=true := by kernel_check_true
private theorem batch8226Part003_window33 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 159 = true :=
  (join_windows (step := 48) (j := 159) (join_windows (step := 24) (j := 318) batch8226Part003_window33_piece636 batch8226Part003_window33_piece637) (join_windows (step := 24) (j := 319) batch8226Part003_window33_piece638 batch8226Part003_window33_piece639))
private theorem batch8226Part003_through33 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 126 34 = true := Projected.grow batch8226Part003_through32 batch8226Part003_window33
private theorem batch8226Part003_window34_piece640 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 640=true := by kernel_check_true
private theorem batch8226Part003_window34_piece641 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 641=true := by kernel_check_true
private theorem batch8226Part003_window34_piece642 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 642=true := by kernel_check_true
private theorem batch8226Part003_window34_piece643 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 643=true := by kernel_check_true
private theorem batch8226Part003_window34 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 160 = true :=
  (join_windows (step := 48) (j := 160) (join_windows (step := 24) (j := 320) batch8226Part003_window34_piece640 batch8226Part003_window34_piece641) (join_windows (step := 24) (j := 321) batch8226Part003_window34_piece642 batch8226Part003_window34_piece643))
private theorem batch8226Part003_through34 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 126 35 = true := Projected.grow batch8226Part003_through33 batch8226Part003_window34
private theorem batch8226Part003_window35_piece644 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 644=true := by kernel_check_true
private theorem batch8226Part003_window35_piece645 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 645=true := by kernel_check_true
private theorem batch8226Part003_window35_piece646 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 646=true := by kernel_check_true
private theorem batch8226Part003_window35_piece647 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 647=true := by kernel_check_true
private theorem batch8226Part003_window35 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 161 = true :=
  (join_windows (step := 48) (j := 161) (join_windows (step := 24) (j := 322) batch8226Part003_window35_piece644 batch8226Part003_window35_piece645) (join_windows (step := 24) (j := 323) batch8226Part003_window35_piece646 batch8226Part003_window35_piece647))
private theorem batch8226Part003_through35 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 126 36 = true := Projected.grow batch8226Part003_through34 batch8226Part003_window35
private theorem batch8226Part003_window36_piece648 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 648=true := by kernel_check_true
private theorem batch8226Part003_window36_piece649 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 649=true := by kernel_check_true
private theorem batch8226Part003_window36_piece650 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 650=true := by kernel_check_true
private theorem batch8226Part003_window36_piece651 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 651=true := by kernel_check_true
private theorem batch8226Part003_window36 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 162 = true :=
  (join_windows (step := 48) (j := 162) (join_windows (step := 24) (j := 324) batch8226Part003_window36_piece648 batch8226Part003_window36_piece649) (join_windows (step := 24) (j := 325) batch8226Part003_window36_piece650 batch8226Part003_window36_piece651))
private theorem batch8226Part003_through36 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 126 37 = true := Projected.grow batch8226Part003_through35 batch8226Part003_window36
private theorem batch8226Part003_window37_piece652 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 652=true := by kernel_check_true
private theorem batch8226Part003_window37_piece653 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 653=true := by kernel_check_true
private theorem batch8226Part003_window37_piece654 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 654=true := by kernel_check_true
private theorem batch8226Part003_window37_piece655 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 655=true := by kernel_check_true
private theorem batch8226Part003_window37 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 163 = true :=
  (join_windows (step := 48) (j := 163) (join_windows (step := 24) (j := 326) batch8226Part003_window37_piece652 batch8226Part003_window37_piece653) (join_windows (step := 24) (j := 327) batch8226Part003_window37_piece654 batch8226Part003_window37_piece655))
private theorem batch8226Part003_through37 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 126 38 = true := Projected.grow batch8226Part003_through36 batch8226Part003_window37
private theorem batch8226Part003_window38_piece656 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 656=true := by kernel_check_true
private theorem batch8226Part003_window38_piece657 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 657=true := by kernel_check_true
private theorem batch8226Part003_window38_piece658 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 658=true := by kernel_check_true
private theorem batch8226Part003_window38_piece659 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 659=true := by kernel_check_true
private theorem batch8226Part003_window38 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 164 = true :=
  (join_windows (step := 48) (j := 164) (join_windows (step := 24) (j := 328) batch8226Part003_window38_piece656 batch8226Part003_window38_piece657) (join_windows (step := 24) (j := 329) batch8226Part003_window38_piece658 batch8226Part003_window38_piece659))
private theorem batch8226Part003_through38 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 126 39 = true := Projected.grow batch8226Part003_through37 batch8226Part003_window38
private theorem batch8226Part003_window39_piece660 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 660=true := by kernel_check_true
private theorem batch8226Part003_window39_piece661 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 661=true := by kernel_check_true
private theorem batch8226Part003_window39_piece662 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 662=true := by kernel_check_true
private theorem batch8226Part003_window39_piece663 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 663=true := by kernel_check_true
private theorem batch8226Part003_window39 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 165 = true :=
  (join_windows (step := 48) (j := 165) (join_windows (step := 24) (j := 330) batch8226Part003_window39_piece660 batch8226Part003_window39_piece661) (join_windows (step := 24) (j := 331) batch8226Part003_window39_piece662 batch8226Part003_window39_piece663))
private theorem batch8226Part003_through39 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 126 40 = true := Projected.grow batch8226Part003_through38 batch8226Part003_window39
private theorem batch8226Part003_window40_piece664 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 664=true := by kernel_check_true
private theorem batch8226Part003_window40_piece665 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 665=true := by kernel_check_true
private theorem batch8226Part003_window40_piece666 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 666=true := by kernel_check_true
private theorem batch8226Part003_window40_piece667 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 667=true := by kernel_check_true
private theorem batch8226Part003_window40 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 166 = true :=
  (join_windows (step := 48) (j := 166) (join_windows (step := 24) (j := 332) batch8226Part003_window40_piece664 batch8226Part003_window40_piece665) (join_windows (step := 24) (j := 333) batch8226Part003_window40_piece666 batch8226Part003_window40_piece667))
private theorem batch8226Part003_through40 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 126 41 = true := Projected.grow batch8226Part003_through39 batch8226Part003_window40
private theorem batch8226Part003_window41_piece668 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 668=true := by kernel_check_true
private theorem batch8226Part003_window41_piece669 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 669=true := by kernel_check_true
private theorem batch8226Part003_window41_piece670 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 670=true := by kernel_check_true
private theorem batch8226Part003_window41_piece671 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 671=true := by kernel_check_true
private theorem batch8226Part003_window41 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 167 = true :=
  (join_windows (step := 48) (j := 167) (join_windows (step := 24) (j := 334) batch8226Part003_window41_piece668 batch8226Part003_window41_piece669) (join_windows (step := 24) (j := 335) batch8226Part003_window41_piece670 batch8226Part003_window41_piece671))
private theorem batch8226Part003_through41 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 126 42 = true := Projected.grow batch8226Part003_through40 batch8226Part003_window41
theorem batch8226Part003 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 126 42 = true := batch8226Part003_through41

end Levine.BookPair.IntegerChecks
