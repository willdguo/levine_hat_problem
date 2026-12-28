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


private theorem batch8226Part015_initial : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 630 0 = true := rfl
private theorem batch8226Part015_window0_piece2520 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2520=true := by kernel_check_true
private theorem batch8226Part015_window0_piece2521 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2521=true := by kernel_check_true
private theorem batch8226Part015_window0_piece2522 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2522=true := by kernel_check_true
private theorem batch8226Part015_window0_piece2523 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2523=true := by kernel_check_true
private theorem batch8226Part015_window0 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 630 = true :=
  (join_windows (step := 48) (j := 630) (join_windows (step := 24) (j := 1260) batch8226Part015_window0_piece2520 batch8226Part015_window0_piece2521) (join_windows (step := 24) (j := 1261) batch8226Part015_window0_piece2522 batch8226Part015_window0_piece2523))
private theorem batch8226Part015_through0 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 630 1 = true := Projected.grow batch8226Part015_initial batch8226Part015_window0
private theorem batch8226Part015_window1_piece2524 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2524=true := by kernel_check_true
private theorem batch8226Part015_window1_piece2525 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2525=true := by kernel_check_true
private theorem batch8226Part015_window1_piece2526 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2526=true := by kernel_check_true
private theorem batch8226Part015_window1_piece2527 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2527=true := by kernel_check_true
private theorem batch8226Part015_window1 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 631 = true :=
  (join_windows (step := 48) (j := 631) (join_windows (step := 24) (j := 1262) batch8226Part015_window1_piece2524 batch8226Part015_window1_piece2525) (join_windows (step := 24) (j := 1263) batch8226Part015_window1_piece2526 batch8226Part015_window1_piece2527))
private theorem batch8226Part015_through1 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 630 2 = true := Projected.grow batch8226Part015_through0 batch8226Part015_window1
private theorem batch8226Part015_window2_piece2528 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2528=true := by kernel_check_true
private theorem batch8226Part015_window2_piece2529 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2529=true := by kernel_check_true
private theorem batch8226Part015_window2_piece2530 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2530=true := by kernel_check_true
private theorem batch8226Part015_window2_piece2531 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2531=true := by kernel_check_true
private theorem batch8226Part015_window2 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 632 = true :=
  (join_windows (step := 48) (j := 632) (join_windows (step := 24) (j := 1264) batch8226Part015_window2_piece2528 batch8226Part015_window2_piece2529) (join_windows (step := 24) (j := 1265) batch8226Part015_window2_piece2530 batch8226Part015_window2_piece2531))
private theorem batch8226Part015_through2 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 630 3 = true := Projected.grow batch8226Part015_through1 batch8226Part015_window2
private theorem batch8226Part015_window3_piece2532 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2532=true := by kernel_check_true
private theorem batch8226Part015_window3_piece2533 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2533=true := by kernel_check_true
private theorem batch8226Part015_window3_piece2534 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2534=true := by kernel_check_true
private theorem batch8226Part015_window3_piece2535 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2535=true := by kernel_check_true
private theorem batch8226Part015_window3 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 633 = true :=
  (join_windows (step := 48) (j := 633) (join_windows (step := 24) (j := 1266) batch8226Part015_window3_piece2532 batch8226Part015_window3_piece2533) (join_windows (step := 24) (j := 1267) batch8226Part015_window3_piece2534 batch8226Part015_window3_piece2535))
private theorem batch8226Part015_through3 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 630 4 = true := Projected.grow batch8226Part015_through2 batch8226Part015_window3
private theorem batch8226Part015_window4_piece2536 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2536=true := by kernel_check_true
private theorem batch8226Part015_window4_piece2537 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2537=true := by kernel_check_true
private theorem batch8226Part015_window4_piece2538 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2538=true := by kernel_check_true
private theorem batch8226Part015_window4_piece2539 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2539=true := by kernel_check_true
private theorem batch8226Part015_window4 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 634 = true :=
  (join_windows (step := 48) (j := 634) (join_windows (step := 24) (j := 1268) batch8226Part015_window4_piece2536 batch8226Part015_window4_piece2537) (join_windows (step := 24) (j := 1269) batch8226Part015_window4_piece2538 batch8226Part015_window4_piece2539))
private theorem batch8226Part015_through4 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 630 5 = true := Projected.grow batch8226Part015_through3 batch8226Part015_window4
private theorem batch8226Part015_window5_piece2540 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2540=true := by kernel_check_true
private theorem batch8226Part015_window5_piece2541 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2541=true := by kernel_check_true
private theorem batch8226Part015_window5_piece2542 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2542=true := by kernel_check_true
private theorem batch8226Part015_window5_piece2543 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2543=true := by kernel_check_true
private theorem batch8226Part015_window5 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 635 = true :=
  (join_windows (step := 48) (j := 635) (join_windows (step := 24) (j := 1270) batch8226Part015_window5_piece2540 batch8226Part015_window5_piece2541) (join_windows (step := 24) (j := 1271) batch8226Part015_window5_piece2542 batch8226Part015_window5_piece2543))
private theorem batch8226Part015_through5 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 630 6 = true := Projected.grow batch8226Part015_through4 batch8226Part015_window5
private theorem batch8226Part015_window6_piece2544 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2544=true := by kernel_check_true
private theorem batch8226Part015_window6_piece2545 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2545=true := by kernel_check_true
private theorem batch8226Part015_window6_piece2546 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2546=true := by kernel_check_true
private theorem batch8226Part015_window6_piece2547 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2547=true := by kernel_check_true
private theorem batch8226Part015_window6 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 636 = true :=
  (join_windows (step := 48) (j := 636) (join_windows (step := 24) (j := 1272) batch8226Part015_window6_piece2544 batch8226Part015_window6_piece2545) (join_windows (step := 24) (j := 1273) batch8226Part015_window6_piece2546 batch8226Part015_window6_piece2547))
private theorem batch8226Part015_through6 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 630 7 = true := Projected.grow batch8226Part015_through5 batch8226Part015_window6
private theorem batch8226Part015_window7_piece2548 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2548=true := by kernel_check_true
private theorem batch8226Part015_window7_piece2549 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2549=true := by kernel_check_true
private theorem batch8226Part015_window7_piece2550 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2550=true := by kernel_check_true
private theorem batch8226Part015_window7_piece2551 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2551=true := by kernel_check_true
private theorem batch8226Part015_window7 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 637 = true :=
  (join_windows (step := 48) (j := 637) (join_windows (step := 24) (j := 1274) batch8226Part015_window7_piece2548 batch8226Part015_window7_piece2549) (join_windows (step := 24) (j := 1275) batch8226Part015_window7_piece2550 batch8226Part015_window7_piece2551))
private theorem batch8226Part015_through7 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 630 8 = true := Projected.grow batch8226Part015_through6 batch8226Part015_window7
private theorem batch8226Part015_window8_piece2552 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2552=true := by kernel_check_true
private theorem batch8226Part015_window8_piece2553 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2553=true := by kernel_check_true
private theorem batch8226Part015_window8_piece2554 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2554=true := by kernel_check_true
private theorem batch8226Part015_window8_piece2555 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2555=true := by kernel_check_true
private theorem batch8226Part015_window8 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 638 = true :=
  (join_windows (step := 48) (j := 638) (join_windows (step := 24) (j := 1276) batch8226Part015_window8_piece2552 batch8226Part015_window8_piece2553) (join_windows (step := 24) (j := 1277) batch8226Part015_window8_piece2554 batch8226Part015_window8_piece2555))
private theorem batch8226Part015_through8 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 630 9 = true := Projected.grow batch8226Part015_through7 batch8226Part015_window8
private theorem batch8226Part015_window9_piece2556 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2556=true := by kernel_check_true
private theorem batch8226Part015_window9_piece2557 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2557=true := by kernel_check_true
private theorem batch8226Part015_window9_piece2558 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2558=true := by kernel_check_true
private theorem batch8226Part015_window9_piece2559 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2559=true := by kernel_check_true
private theorem batch8226Part015_window9 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 639 = true :=
  (join_windows (step := 48) (j := 639) (join_windows (step := 24) (j := 1278) batch8226Part015_window9_piece2556 batch8226Part015_window9_piece2557) (join_windows (step := 24) (j := 1279) batch8226Part015_window9_piece2558 batch8226Part015_window9_piece2559))
private theorem batch8226Part015_through9 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 630 10 = true := Projected.grow batch8226Part015_through8 batch8226Part015_window9
private theorem batch8226Part015_window10_piece2560 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2560=true := by kernel_check_true
private theorem batch8226Part015_window10_piece2561 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2561=true := by kernel_check_true
private theorem batch8226Part015_window10_piece2562 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2562=true := by kernel_check_true
private theorem batch8226Part015_window10_piece2563 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2563=true := by kernel_check_true
private theorem batch8226Part015_window10 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 640 = true :=
  (join_windows (step := 48) (j := 640) (join_windows (step := 24) (j := 1280) batch8226Part015_window10_piece2560 batch8226Part015_window10_piece2561) (join_windows (step := 24) (j := 1281) batch8226Part015_window10_piece2562 batch8226Part015_window10_piece2563))
private theorem batch8226Part015_through10 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 630 11 = true := Projected.grow batch8226Part015_through9 batch8226Part015_window10
private theorem batch8226Part015_window11_piece2564 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2564=true := by kernel_check_true
private theorem batch8226Part015_window11_piece2565 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2565=true := by kernel_check_true
private theorem batch8226Part015_window11_piece2566 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2566=true := by kernel_check_true
private theorem batch8226Part015_window11_piece2567 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2567=true := by kernel_check_true
private theorem batch8226Part015_window11 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 641 = true :=
  (join_windows (step := 48) (j := 641) (join_windows (step := 24) (j := 1282) batch8226Part015_window11_piece2564 batch8226Part015_window11_piece2565) (join_windows (step := 24) (j := 1283) batch8226Part015_window11_piece2566 batch8226Part015_window11_piece2567))
private theorem batch8226Part015_through11 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 630 12 = true := Projected.grow batch8226Part015_through10 batch8226Part015_window11
private theorem batch8226Part015_window12_piece2568 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2568=true := by kernel_check_true
private theorem batch8226Part015_window12_piece2569 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2569=true := by kernel_check_true
private theorem batch8226Part015_window12_piece2570 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2570=true := by kernel_check_true
private theorem batch8226Part015_window12_piece2571 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2571=true := by kernel_check_true
private theorem batch8226Part015_window12 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 642 = true :=
  (join_windows (step := 48) (j := 642) (join_windows (step := 24) (j := 1284) batch8226Part015_window12_piece2568 batch8226Part015_window12_piece2569) (join_windows (step := 24) (j := 1285) batch8226Part015_window12_piece2570 batch8226Part015_window12_piece2571))
private theorem batch8226Part015_through12 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 630 13 = true := Projected.grow batch8226Part015_through11 batch8226Part015_window12
private theorem batch8226Part015_window13_piece2572 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2572=true := by kernel_check_true
private theorem batch8226Part015_window13_piece2573 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2573=true := by kernel_check_true
private theorem batch8226Part015_window13_piece2574 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2574=true := by kernel_check_true
private theorem batch8226Part015_window13_piece2575 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2575=true := by kernel_check_true
private theorem batch8226Part015_window13 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 643 = true :=
  (join_windows (step := 48) (j := 643) (join_windows (step := 24) (j := 1286) batch8226Part015_window13_piece2572 batch8226Part015_window13_piece2573) (join_windows (step := 24) (j := 1287) batch8226Part015_window13_piece2574 batch8226Part015_window13_piece2575))
private theorem batch8226Part015_through13 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 630 14 = true := Projected.grow batch8226Part015_through12 batch8226Part015_window13
private theorem batch8226Part015_window14_piece2576 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2576=true := by kernel_check_true
private theorem batch8226Part015_window14_piece2577 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2577=true := by kernel_check_true
private theorem batch8226Part015_window14_piece2578 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2578=true := by kernel_check_true
private theorem batch8226Part015_window14_piece2579 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2579=true := by kernel_check_true
private theorem batch8226Part015_window14 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 644 = true :=
  (join_windows (step := 48) (j := 644) (join_windows (step := 24) (j := 1288) batch8226Part015_window14_piece2576 batch8226Part015_window14_piece2577) (join_windows (step := 24) (j := 1289) batch8226Part015_window14_piece2578 batch8226Part015_window14_piece2579))
private theorem batch8226Part015_through14 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 630 15 = true := Projected.grow batch8226Part015_through13 batch8226Part015_window14
private theorem batch8226Part015_window15_piece2580 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2580=true := by kernel_check_true
private theorem batch8226Part015_window15_piece2581 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2581=true := by kernel_check_true
private theorem batch8226Part015_window15_piece2582 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2582=true := by kernel_check_true
private theorem batch8226Part015_window15_piece2583 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2583=true := by kernel_check_true
private theorem batch8226Part015_window15 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 645 = true :=
  (join_windows (step := 48) (j := 645) (join_windows (step := 24) (j := 1290) batch8226Part015_window15_piece2580 batch8226Part015_window15_piece2581) (join_windows (step := 24) (j := 1291) batch8226Part015_window15_piece2582 batch8226Part015_window15_piece2583))
private theorem batch8226Part015_through15 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 630 16 = true := Projected.grow batch8226Part015_through14 batch8226Part015_window15
private theorem batch8226Part015_window16_piece2584 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2584=true := by kernel_check_true
private theorem batch8226Part015_window16_piece2585 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2585=true := by kernel_check_true
private theorem batch8226Part015_window16_piece2586 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2586=true := by kernel_check_true
private theorem batch8226Part015_window16_piece2587 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2587=true := by kernel_check_true
private theorem batch8226Part015_window16 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 646 = true :=
  (join_windows (step := 48) (j := 646) (join_windows (step := 24) (j := 1292) batch8226Part015_window16_piece2584 batch8226Part015_window16_piece2585) (join_windows (step := 24) (j := 1293) batch8226Part015_window16_piece2586 batch8226Part015_window16_piece2587))
private theorem batch8226Part015_through16 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 630 17 = true := Projected.grow batch8226Part015_through15 batch8226Part015_window16
private theorem batch8226Part015_window17_piece2588 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2588=true := by kernel_check_true
private theorem batch8226Part015_window17_piece2589 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2589=true := by kernel_check_true
private theorem batch8226Part015_window17_piece2590 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2590=true := by kernel_check_true
private theorem batch8226Part015_window17_piece2591 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2591=true := by kernel_check_true
private theorem batch8226Part015_window17 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 647 = true :=
  (join_windows (step := 48) (j := 647) (join_windows (step := 24) (j := 1294) batch8226Part015_window17_piece2588 batch8226Part015_window17_piece2589) (join_windows (step := 24) (j := 1295) batch8226Part015_window17_piece2590 batch8226Part015_window17_piece2591))
private theorem batch8226Part015_through17 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 630 18 = true := Projected.grow batch8226Part015_through16 batch8226Part015_window17
private theorem batch8226Part015_window18_piece2592 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2592=true := by kernel_check_true
private theorem batch8226Part015_window18_piece2593 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2593=true := by kernel_check_true
private theorem batch8226Part015_window18_piece2594 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2594=true := by kernel_check_true
private theorem batch8226Part015_window18_piece2595 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2595=true := by kernel_check_true
private theorem batch8226Part015_window18 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 648 = true :=
  (join_windows (step := 48) (j := 648) (join_windows (step := 24) (j := 1296) batch8226Part015_window18_piece2592 batch8226Part015_window18_piece2593) (join_windows (step := 24) (j := 1297) batch8226Part015_window18_piece2594 batch8226Part015_window18_piece2595))
private theorem batch8226Part015_through18 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 630 19 = true := Projected.grow batch8226Part015_through17 batch8226Part015_window18
private theorem batch8226Part015_window19_piece2596 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2596=true := by kernel_check_true
private theorem batch8226Part015_window19_piece2597 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2597=true := by kernel_check_true
private theorem batch8226Part015_window19_piece2598 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2598=true := by kernel_check_true
private theorem batch8226Part015_window19_piece2599 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2599=true := by kernel_check_true
private theorem batch8226Part015_window19 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 649 = true :=
  (join_windows (step := 48) (j := 649) (join_windows (step := 24) (j := 1298) batch8226Part015_window19_piece2596 batch8226Part015_window19_piece2597) (join_windows (step := 24) (j := 1299) batch8226Part015_window19_piece2598 batch8226Part015_window19_piece2599))
private theorem batch8226Part015_through19 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 630 20 = true := Projected.grow batch8226Part015_through18 batch8226Part015_window19
private theorem batch8226Part015_window20_piece2600 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2600=true := by kernel_check_true
private theorem batch8226Part015_window20_piece2601 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2601=true := by kernel_check_true
private theorem batch8226Part015_window20_piece2602 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2602=true := by kernel_check_true
private theorem batch8226Part015_window20_piece2603 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2603=true := by kernel_check_true
private theorem batch8226Part015_window20 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 650 = true :=
  (join_windows (step := 48) (j := 650) (join_windows (step := 24) (j := 1300) batch8226Part015_window20_piece2600 batch8226Part015_window20_piece2601) (join_windows (step := 24) (j := 1301) batch8226Part015_window20_piece2602 batch8226Part015_window20_piece2603))
private theorem batch8226Part015_through20 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 630 21 = true := Projected.grow batch8226Part015_through19 batch8226Part015_window20
private theorem batch8226Part015_window21_piece2604 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2604=true := by kernel_check_true
private theorem batch8226Part015_window21_piece2605 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2605=true := by kernel_check_true
private theorem batch8226Part015_window21_piece2606 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2606=true := by kernel_check_true
private theorem batch8226Part015_window21_piece2607 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2607=true := by kernel_check_true
private theorem batch8226Part015_window21 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 651 = true :=
  (join_windows (step := 48) (j := 651) (join_windows (step := 24) (j := 1302) batch8226Part015_window21_piece2604 batch8226Part015_window21_piece2605) (join_windows (step := 24) (j := 1303) batch8226Part015_window21_piece2606 batch8226Part015_window21_piece2607))
private theorem batch8226Part015_through21 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 630 22 = true := Projected.grow batch8226Part015_through20 batch8226Part015_window21
private theorem batch8226Part015_window22_piece2608 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2608=true := by kernel_check_true
private theorem batch8226Part015_window22_piece2609 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2609=true := by kernel_check_true
private theorem batch8226Part015_window22_piece2610 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2610=true := by kernel_check_true
private theorem batch8226Part015_window22_piece2611 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2611=true := by kernel_check_true
private theorem batch8226Part015_window22 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 652 = true :=
  (join_windows (step := 48) (j := 652) (join_windows (step := 24) (j := 1304) batch8226Part015_window22_piece2608 batch8226Part015_window22_piece2609) (join_windows (step := 24) (j := 1305) batch8226Part015_window22_piece2610 batch8226Part015_window22_piece2611))
private theorem batch8226Part015_through22 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 630 23 = true := Projected.grow batch8226Part015_through21 batch8226Part015_window22
private theorem batch8226Part015_window23_piece2612 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2612=true := by kernel_check_true
private theorem batch8226Part015_window23_piece2613 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2613=true := by kernel_check_true
private theorem batch8226Part015_window23_piece2614 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2614=true := by kernel_check_true
private theorem batch8226Part015_window23_piece2615 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2615=true := by kernel_check_true
private theorem batch8226Part015_window23 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 653 = true :=
  (join_windows (step := 48) (j := 653) (join_windows (step := 24) (j := 1306) batch8226Part015_window23_piece2612 batch8226Part015_window23_piece2613) (join_windows (step := 24) (j := 1307) batch8226Part015_window23_piece2614 batch8226Part015_window23_piece2615))
private theorem batch8226Part015_through23 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 630 24 = true := Projected.grow batch8226Part015_through22 batch8226Part015_window23
private theorem batch8226Part015_window24_piece2616 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2616=true := by kernel_check_true
private theorem batch8226Part015_window24_piece2617 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2617=true := by kernel_check_true
private theorem batch8226Part015_window24_piece2618 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2618=true := by kernel_check_true
private theorem batch8226Part015_window24_piece2619 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2619=true := by kernel_check_true
private theorem batch8226Part015_window24 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 654 = true :=
  (join_windows (step := 48) (j := 654) (join_windows (step := 24) (j := 1308) batch8226Part015_window24_piece2616 batch8226Part015_window24_piece2617) (join_windows (step := 24) (j := 1309) batch8226Part015_window24_piece2618 batch8226Part015_window24_piece2619))
private theorem batch8226Part015_through24 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 630 25 = true := Projected.grow batch8226Part015_through23 batch8226Part015_window24
private theorem batch8226Part015_window25_piece2620 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2620=true := by kernel_check_true
private theorem batch8226Part015_window25_piece2621 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2621=true := by kernel_check_true
private theorem batch8226Part015_window25_piece2622 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2622=true := by kernel_check_true
private theorem batch8226Part015_window25_piece2623 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2623=true := by kernel_check_true
private theorem batch8226Part015_window25 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 655 = true :=
  (join_windows (step := 48) (j := 655) (join_windows (step := 24) (j := 1310) batch8226Part015_window25_piece2620 batch8226Part015_window25_piece2621) (join_windows (step := 24) (j := 1311) batch8226Part015_window25_piece2622 batch8226Part015_window25_piece2623))
private theorem batch8226Part015_through25 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 630 26 = true := Projected.grow batch8226Part015_through24 batch8226Part015_window25
private theorem batch8226Part015_window26_piece2624 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2624=true := by kernel_check_true
private theorem batch8226Part015_window26_piece2625 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2625=true := by kernel_check_true
private theorem batch8226Part015_window26_piece2626 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2626=true := by kernel_check_true
private theorem batch8226Part015_window26_piece2627 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2627=true := by kernel_check_true
private theorem batch8226Part015_window26 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 656 = true :=
  (join_windows (step := 48) (j := 656) (join_windows (step := 24) (j := 1312) batch8226Part015_window26_piece2624 batch8226Part015_window26_piece2625) (join_windows (step := 24) (j := 1313) batch8226Part015_window26_piece2626 batch8226Part015_window26_piece2627))
private theorem batch8226Part015_through26 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 630 27 = true := Projected.grow batch8226Part015_through25 batch8226Part015_window26
private theorem batch8226Part015_window27_piece2628 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2628=true := by kernel_check_true
private theorem batch8226Part015_window27_piece2629 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2629=true := by kernel_check_true
private theorem batch8226Part015_window27_piece2630 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2630=true := by kernel_check_true
private theorem batch8226Part015_window27_piece2631 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2631=true := by kernel_check_true
private theorem batch8226Part015_window27 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 657 = true :=
  (join_windows (step := 48) (j := 657) (join_windows (step := 24) (j := 1314) batch8226Part015_window27_piece2628 batch8226Part015_window27_piece2629) (join_windows (step := 24) (j := 1315) batch8226Part015_window27_piece2630 batch8226Part015_window27_piece2631))
private theorem batch8226Part015_through27 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 630 28 = true := Projected.grow batch8226Part015_through26 batch8226Part015_window27
private theorem batch8226Part015_window28_piece2632 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2632=true := by kernel_check_true
private theorem batch8226Part015_window28_piece2633 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2633=true := by kernel_check_true
private theorem batch8226Part015_window28_piece2634 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2634=true := by kernel_check_true
private theorem batch8226Part015_window28_piece2635 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2635=true := by kernel_check_true
private theorem batch8226Part015_window28 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 658 = true :=
  (join_windows (step := 48) (j := 658) (join_windows (step := 24) (j := 1316) batch8226Part015_window28_piece2632 batch8226Part015_window28_piece2633) (join_windows (step := 24) (j := 1317) batch8226Part015_window28_piece2634 batch8226Part015_window28_piece2635))
private theorem batch8226Part015_through28 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 630 29 = true := Projected.grow batch8226Part015_through27 batch8226Part015_window28
private theorem batch8226Part015_window29_piece2636 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2636=true := by kernel_check_true
private theorem batch8226Part015_window29_piece2637 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2637=true := by kernel_check_true
private theorem batch8226Part015_window29_piece2638 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2638=true := by kernel_check_true
private theorem batch8226Part015_window29_piece2639 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2639=true := by kernel_check_true
private theorem batch8226Part015_window29 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 659 = true :=
  (join_windows (step := 48) (j := 659) (join_windows (step := 24) (j := 1318) batch8226Part015_window29_piece2636 batch8226Part015_window29_piece2637) (join_windows (step := 24) (j := 1319) batch8226Part015_window29_piece2638 batch8226Part015_window29_piece2639))
private theorem batch8226Part015_through29 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 630 30 = true := Projected.grow batch8226Part015_through28 batch8226Part015_window29
private theorem batch8226Part015_window30_piece2640 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2640=true := by kernel_check_true
private theorem batch8226Part015_window30_piece2641 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2641=true := by kernel_check_true
private theorem batch8226Part015_window30_piece2642 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2642=true := by kernel_check_true
private theorem batch8226Part015_window30_piece2643 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2643=true := by kernel_check_true
private theorem batch8226Part015_window30 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 660 = true :=
  (join_windows (step := 48) (j := 660) (join_windows (step := 24) (j := 1320) batch8226Part015_window30_piece2640 batch8226Part015_window30_piece2641) (join_windows (step := 24) (j := 1321) batch8226Part015_window30_piece2642 batch8226Part015_window30_piece2643))
private theorem batch8226Part015_through30 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 630 31 = true := Projected.grow batch8226Part015_through29 batch8226Part015_window30
private theorem batch8226Part015_window31_piece2644 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2644=true := by kernel_check_true
private theorem batch8226Part015_window31_piece2645 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2645=true := by kernel_check_true
private theorem batch8226Part015_window31_piece2646 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2646=true := by kernel_check_true
private theorem batch8226Part015_window31_piece2647 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2647=true := by kernel_check_true
private theorem batch8226Part015_window31 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 661 = true :=
  (join_windows (step := 48) (j := 661) (join_windows (step := 24) (j := 1322) batch8226Part015_window31_piece2644 batch8226Part015_window31_piece2645) (join_windows (step := 24) (j := 1323) batch8226Part015_window31_piece2646 batch8226Part015_window31_piece2647))
private theorem batch8226Part015_through31 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 630 32 = true := Projected.grow batch8226Part015_through30 batch8226Part015_window31
private theorem batch8226Part015_window32_piece2648 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2648=true := by kernel_check_true
private theorem batch8226Part015_window32_piece2649 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2649=true := by kernel_check_true
private theorem batch8226Part015_window32_piece2650 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2650=true := by kernel_check_true
private theorem batch8226Part015_window32_piece2651 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2651=true := by kernel_check_true
private theorem batch8226Part015_window32 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 662 = true :=
  (join_windows (step := 48) (j := 662) (join_windows (step := 24) (j := 1324) batch8226Part015_window32_piece2648 batch8226Part015_window32_piece2649) (join_windows (step := 24) (j := 1325) batch8226Part015_window32_piece2650 batch8226Part015_window32_piece2651))
private theorem batch8226Part015_through32 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 630 33 = true := Projected.grow batch8226Part015_through31 batch8226Part015_window32
private theorem batch8226Part015_window33_piece2652 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2652=true := by kernel_check_true
private theorem batch8226Part015_window33_piece2653 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2653=true := by kernel_check_true
private theorem batch8226Part015_window33_piece2654 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2654=true := by kernel_check_true
private theorem batch8226Part015_window33_piece2655 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2655=true := by kernel_check_true
private theorem batch8226Part015_window33 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 663 = true :=
  (join_windows (step := 48) (j := 663) (join_windows (step := 24) (j := 1326) batch8226Part015_window33_piece2652 batch8226Part015_window33_piece2653) (join_windows (step := 24) (j := 1327) batch8226Part015_window33_piece2654 batch8226Part015_window33_piece2655))
private theorem batch8226Part015_through33 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 630 34 = true := Projected.grow batch8226Part015_through32 batch8226Part015_window33
private theorem batch8226Part015_window34_piece2656 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2656=true := by kernel_check_true
private theorem batch8226Part015_window34_piece2657 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2657=true := by kernel_check_true
private theorem batch8226Part015_window34_piece2658 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2658=true := by kernel_check_true
private theorem batch8226Part015_window34_piece2659 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2659=true := by kernel_check_true
private theorem batch8226Part015_window34 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 664 = true :=
  (join_windows (step := 48) (j := 664) (join_windows (step := 24) (j := 1328) batch8226Part015_window34_piece2656 batch8226Part015_window34_piece2657) (join_windows (step := 24) (j := 1329) batch8226Part015_window34_piece2658 batch8226Part015_window34_piece2659))
private theorem batch8226Part015_through34 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 630 35 = true := Projected.grow batch8226Part015_through33 batch8226Part015_window34
private theorem batch8226Part015_window35_piece2660 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2660=true := by kernel_check_true
private theorem batch8226Part015_window35_piece2661 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2661=true := by kernel_check_true
private theorem batch8226Part015_window35_piece2662 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2662=true := by kernel_check_true
private theorem batch8226Part015_window35_piece2663 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2663=true := by kernel_check_true
private theorem batch8226Part015_window35 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 665 = true :=
  (join_windows (step := 48) (j := 665) (join_windows (step := 24) (j := 1330) batch8226Part015_window35_piece2660 batch8226Part015_window35_piece2661) (join_windows (step := 24) (j := 1331) batch8226Part015_window35_piece2662 batch8226Part015_window35_piece2663))
private theorem batch8226Part015_through35 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 630 36 = true := Projected.grow batch8226Part015_through34 batch8226Part015_window35
private theorem batch8226Part015_window36_piece2664 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2664=true := by kernel_check_true
private theorem batch8226Part015_window36_piece2665 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2665=true := by kernel_check_true
private theorem batch8226Part015_window36_piece2666 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2666=true := by kernel_check_true
private theorem batch8226Part015_window36_piece2667 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2667=true := by kernel_check_true
private theorem batch8226Part015_window36 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 666 = true :=
  (join_windows (step := 48) (j := 666) (join_windows (step := 24) (j := 1332) batch8226Part015_window36_piece2664 batch8226Part015_window36_piece2665) (join_windows (step := 24) (j := 1333) batch8226Part015_window36_piece2666 batch8226Part015_window36_piece2667))
private theorem batch8226Part015_through36 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 630 37 = true := Projected.grow batch8226Part015_through35 batch8226Part015_window36
private theorem batch8226Part015_window37_piece2668 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2668=true := by kernel_check_true
private theorem batch8226Part015_window37_piece2669 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2669=true := by kernel_check_true
private theorem batch8226Part015_window37_piece2670 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2670=true := by kernel_check_true
private theorem batch8226Part015_window37_piece2671 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2671=true := by kernel_check_true
private theorem batch8226Part015_window37 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 667 = true :=
  (join_windows (step := 48) (j := 667) (join_windows (step := 24) (j := 1334) batch8226Part015_window37_piece2668 batch8226Part015_window37_piece2669) (join_windows (step := 24) (j := 1335) batch8226Part015_window37_piece2670 batch8226Part015_window37_piece2671))
private theorem batch8226Part015_through37 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 630 38 = true := Projected.grow batch8226Part015_through36 batch8226Part015_window37
private theorem batch8226Part015_window38_piece2672 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2672=true := by kernel_check_true
private theorem batch8226Part015_window38_piece2673 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2673=true := by kernel_check_true
private theorem batch8226Part015_window38_piece2674 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2674=true := by kernel_check_true
private theorem batch8226Part015_window38_piece2675 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2675=true := by kernel_check_true
private theorem batch8226Part015_window38 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 668 = true :=
  (join_windows (step := 48) (j := 668) (join_windows (step := 24) (j := 1336) batch8226Part015_window38_piece2672 batch8226Part015_window38_piece2673) (join_windows (step := 24) (j := 1337) batch8226Part015_window38_piece2674 batch8226Part015_window38_piece2675))
private theorem batch8226Part015_through38 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 630 39 = true := Projected.grow batch8226Part015_through37 batch8226Part015_window38
private theorem batch8226Part015_window39_piece2676 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2676=true := by kernel_check_true
private theorem batch8226Part015_window39_piece2677 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2677=true := by kernel_check_true
private theorem batch8226Part015_window39_piece2678 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2678=true := by kernel_check_true
private theorem batch8226Part015_window39_piece2679 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2679=true := by kernel_check_true
private theorem batch8226Part015_window39 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 669 = true :=
  (join_windows (step := 48) (j := 669) (join_windows (step := 24) (j := 1338) batch8226Part015_window39_piece2676 batch8226Part015_window39_piece2677) (join_windows (step := 24) (j := 1339) batch8226Part015_window39_piece2678 batch8226Part015_window39_piece2679))
private theorem batch8226Part015_through39 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 630 40 = true := Projected.grow batch8226Part015_through38 batch8226Part015_window39
private theorem batch8226Part015_window40_piece2680 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2680=true := by kernel_check_true
private theorem batch8226Part015_window40_piece2681 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2681=true := by kernel_check_true
private theorem batch8226Part015_window40_piece2682 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2682=true := by kernel_check_true
private theorem batch8226Part015_window40_piece2683 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2683=true := by kernel_check_true
private theorem batch8226Part015_window40 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 670 = true :=
  (join_windows (step := 48) (j := 670) (join_windows (step := 24) (j := 1340) batch8226Part015_window40_piece2680 batch8226Part015_window40_piece2681) (join_windows (step := 24) (j := 1341) batch8226Part015_window40_piece2682 batch8226Part015_window40_piece2683))
private theorem batch8226Part015_through40 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 630 41 = true := Projected.grow batch8226Part015_through39 batch8226Part015_window40
private theorem batch8226Part015_window41_piece2684 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2684=true := by kernel_check_true
private theorem batch8226Part015_window41_piece2685 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2685=true := by kernel_check_true
private theorem batch8226Part015_window41_piece2686 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2686=true := by kernel_check_true
private theorem batch8226Part015_window41_piece2687 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2687=true := by kernel_check_true
private theorem batch8226Part015_window41 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 671 = true :=
  (join_windows (step := 48) (j := 671) (join_windows (step := 24) (j := 1342) batch8226Part015_window41_piece2684 batch8226Part015_window41_piece2685) (join_windows (step := 24) (j := 1343) batch8226Part015_window41_piece2686 batch8226Part015_window41_piece2687))
private theorem batch8226Part015_through41 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 630 42 = true := Projected.grow batch8226Part015_through40 batch8226Part015_window41
theorem batch8226Part015 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 630 42 = true := batch8226Part015_through41

end Levine.BookPair.IntegerChecks
