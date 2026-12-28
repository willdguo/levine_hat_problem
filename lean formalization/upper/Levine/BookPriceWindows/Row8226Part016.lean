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


private theorem batch8226Part016_initial : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 672 0 = true := rfl
private theorem batch8226Part016_window0_piece2688 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2688=true := by kernel_check_true
private theorem batch8226Part016_window0_piece2689 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2689=true := by kernel_check_true
private theorem batch8226Part016_window0_piece2690 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2690=true := by kernel_check_true
private theorem batch8226Part016_window0_piece2691 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2691=true := by kernel_check_true
private theorem batch8226Part016_window0 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 672 = true :=
  (join_windows (step := 48) (j := 672) (join_windows (step := 24) (j := 1344) batch8226Part016_window0_piece2688 batch8226Part016_window0_piece2689) (join_windows (step := 24) (j := 1345) batch8226Part016_window0_piece2690 batch8226Part016_window0_piece2691))
private theorem batch8226Part016_through0 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 672 1 = true := Projected.grow batch8226Part016_initial batch8226Part016_window0
private theorem batch8226Part016_window1_piece2692 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2692=true := by kernel_check_true
private theorem batch8226Part016_window1_piece2693 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2693=true := by kernel_check_true
private theorem batch8226Part016_window1_piece2694 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2694=true := by kernel_check_true
private theorem batch8226Part016_window1_piece2695 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2695=true := by kernel_check_true
private theorem batch8226Part016_window1 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 673 = true :=
  (join_windows (step := 48) (j := 673) (join_windows (step := 24) (j := 1346) batch8226Part016_window1_piece2692 batch8226Part016_window1_piece2693) (join_windows (step := 24) (j := 1347) batch8226Part016_window1_piece2694 batch8226Part016_window1_piece2695))
private theorem batch8226Part016_through1 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 672 2 = true := Projected.grow batch8226Part016_through0 batch8226Part016_window1
private theorem batch8226Part016_window2_piece2696 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2696=true := by kernel_check_true
private theorem batch8226Part016_window2_piece2697 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2697=true := by kernel_check_true
private theorem batch8226Part016_window2_piece2698 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2698=true := by kernel_check_true
private theorem batch8226Part016_window2_piece2699 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2699=true := by kernel_check_true
private theorem batch8226Part016_window2 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 674 = true :=
  (join_windows (step := 48) (j := 674) (join_windows (step := 24) (j := 1348) batch8226Part016_window2_piece2696 batch8226Part016_window2_piece2697) (join_windows (step := 24) (j := 1349) batch8226Part016_window2_piece2698 batch8226Part016_window2_piece2699))
private theorem batch8226Part016_through2 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 672 3 = true := Projected.grow batch8226Part016_through1 batch8226Part016_window2
private theorem batch8226Part016_window3_piece2700 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2700=true := by kernel_check_true
private theorem batch8226Part016_window3_piece2701 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2701=true := by kernel_check_true
private theorem batch8226Part016_window3_piece2702 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2702=true := by kernel_check_true
private theorem batch8226Part016_window3_piece2703 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2703=true := by kernel_check_true
private theorem batch8226Part016_window3 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 675 = true :=
  (join_windows (step := 48) (j := 675) (join_windows (step := 24) (j := 1350) batch8226Part016_window3_piece2700 batch8226Part016_window3_piece2701) (join_windows (step := 24) (j := 1351) batch8226Part016_window3_piece2702 batch8226Part016_window3_piece2703))
private theorem batch8226Part016_through3 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 672 4 = true := Projected.grow batch8226Part016_through2 batch8226Part016_window3
private theorem batch8226Part016_window4_piece2704 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2704=true := by kernel_check_true
private theorem batch8226Part016_window4_piece2705 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2705=true := by kernel_check_true
private theorem batch8226Part016_window4_piece2706 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2706=true := by kernel_check_true
private theorem batch8226Part016_window4_piece2707 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2707=true := by kernel_check_true
private theorem batch8226Part016_window4 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 676 = true :=
  (join_windows (step := 48) (j := 676) (join_windows (step := 24) (j := 1352) batch8226Part016_window4_piece2704 batch8226Part016_window4_piece2705) (join_windows (step := 24) (j := 1353) batch8226Part016_window4_piece2706 batch8226Part016_window4_piece2707))
private theorem batch8226Part016_through4 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 672 5 = true := Projected.grow batch8226Part016_through3 batch8226Part016_window4
private theorem batch8226Part016_window5_piece2708 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2708=true := by kernel_check_true
private theorem batch8226Part016_window5_piece2709 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2709=true := by kernel_check_true
private theorem batch8226Part016_window5_piece2710 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2710=true := by kernel_check_true
private theorem batch8226Part016_window5_piece2711 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2711=true := by kernel_check_true
private theorem batch8226Part016_window5 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 677 = true :=
  (join_windows (step := 48) (j := 677) (join_windows (step := 24) (j := 1354) batch8226Part016_window5_piece2708 batch8226Part016_window5_piece2709) (join_windows (step := 24) (j := 1355) batch8226Part016_window5_piece2710 batch8226Part016_window5_piece2711))
private theorem batch8226Part016_through5 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 672 6 = true := Projected.grow batch8226Part016_through4 batch8226Part016_window5
private theorem batch8226Part016_window6_piece2712 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2712=true := by kernel_check_true
private theorem batch8226Part016_window6_piece2713 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2713=true := by kernel_check_true
private theorem batch8226Part016_window6_piece2714 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2714=true := by kernel_check_true
private theorem batch8226Part016_window6_piece2715 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2715=true := by kernel_check_true
private theorem batch8226Part016_window6 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 678 = true :=
  (join_windows (step := 48) (j := 678) (join_windows (step := 24) (j := 1356) batch8226Part016_window6_piece2712 batch8226Part016_window6_piece2713) (join_windows (step := 24) (j := 1357) batch8226Part016_window6_piece2714 batch8226Part016_window6_piece2715))
private theorem batch8226Part016_through6 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 672 7 = true := Projected.grow batch8226Part016_through5 batch8226Part016_window6
private theorem batch8226Part016_window7_piece2716 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2716=true := by kernel_check_true
private theorem batch8226Part016_window7_piece2717 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2717=true := by kernel_check_true
private theorem batch8226Part016_window7_piece2718 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2718=true := by kernel_check_true
private theorem batch8226Part016_window7_piece2719 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2719=true := by kernel_check_true
private theorem batch8226Part016_window7 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 679 = true :=
  (join_windows (step := 48) (j := 679) (join_windows (step := 24) (j := 1358) batch8226Part016_window7_piece2716 batch8226Part016_window7_piece2717) (join_windows (step := 24) (j := 1359) batch8226Part016_window7_piece2718 batch8226Part016_window7_piece2719))
private theorem batch8226Part016_through7 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 672 8 = true := Projected.grow batch8226Part016_through6 batch8226Part016_window7
private theorem batch8226Part016_window8_piece2720 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2720=true := by kernel_check_true
private theorem batch8226Part016_window8_piece2721 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2721=true := by kernel_check_true
private theorem batch8226Part016_window8_piece2722 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2722=true := by kernel_check_true
private theorem batch8226Part016_window8_piece2723 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2723=true := by kernel_check_true
private theorem batch8226Part016_window8 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 680 = true :=
  (join_windows (step := 48) (j := 680) (join_windows (step := 24) (j := 1360) batch8226Part016_window8_piece2720 batch8226Part016_window8_piece2721) (join_windows (step := 24) (j := 1361) batch8226Part016_window8_piece2722 batch8226Part016_window8_piece2723))
private theorem batch8226Part016_through8 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 672 9 = true := Projected.grow batch8226Part016_through7 batch8226Part016_window8
private theorem batch8226Part016_window9_piece2724 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2724=true := by kernel_check_true
private theorem batch8226Part016_window9_piece2725 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2725=true := by kernel_check_true
private theorem batch8226Part016_window9_piece2726 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2726=true := by kernel_check_true
private theorem batch8226Part016_window9_piece2727 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2727=true := by kernel_check_true
private theorem batch8226Part016_window9 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 681 = true :=
  (join_windows (step := 48) (j := 681) (join_windows (step := 24) (j := 1362) batch8226Part016_window9_piece2724 batch8226Part016_window9_piece2725) (join_windows (step := 24) (j := 1363) batch8226Part016_window9_piece2726 batch8226Part016_window9_piece2727))
private theorem batch8226Part016_through9 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 672 10 = true := Projected.grow batch8226Part016_through8 batch8226Part016_window9
private theorem batch8226Part016_window10_piece2728 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2728=true := by kernel_check_true
private theorem batch8226Part016_window10_piece2729 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2729=true := by kernel_check_true
private theorem batch8226Part016_window10_piece2730 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2730=true := by kernel_check_true
private theorem batch8226Part016_window10_piece2731 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2731=true := by kernel_check_true
private theorem batch8226Part016_window10 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 682 = true :=
  (join_windows (step := 48) (j := 682) (join_windows (step := 24) (j := 1364) batch8226Part016_window10_piece2728 batch8226Part016_window10_piece2729) (join_windows (step := 24) (j := 1365) batch8226Part016_window10_piece2730 batch8226Part016_window10_piece2731))
private theorem batch8226Part016_through10 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 672 11 = true := Projected.grow batch8226Part016_through9 batch8226Part016_window10
private theorem batch8226Part016_window11_piece2732 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2732=true := by kernel_check_true
private theorem batch8226Part016_window11_piece2733 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2733=true := by kernel_check_true
private theorem batch8226Part016_window11_piece2734 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2734=true := by kernel_check_true
private theorem batch8226Part016_window11_piece2735 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2735=true := by kernel_check_true
private theorem batch8226Part016_window11 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 683 = true :=
  (join_windows (step := 48) (j := 683) (join_windows (step := 24) (j := 1366) batch8226Part016_window11_piece2732 batch8226Part016_window11_piece2733) (join_windows (step := 24) (j := 1367) batch8226Part016_window11_piece2734 batch8226Part016_window11_piece2735))
private theorem batch8226Part016_through11 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 672 12 = true := Projected.grow batch8226Part016_through10 batch8226Part016_window11
private theorem batch8226Part016_window12_piece2736 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2736=true := by kernel_check_true
private theorem batch8226Part016_window12_piece2737 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2737=true := by kernel_check_true
private theorem batch8226Part016_window12_piece2738 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2738=true := by kernel_check_true
private theorem batch8226Part016_window12_piece2739 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2739=true := by kernel_check_true
private theorem batch8226Part016_window12 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 684 = true :=
  (join_windows (step := 48) (j := 684) (join_windows (step := 24) (j := 1368) batch8226Part016_window12_piece2736 batch8226Part016_window12_piece2737) (join_windows (step := 24) (j := 1369) batch8226Part016_window12_piece2738 batch8226Part016_window12_piece2739))
private theorem batch8226Part016_through12 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 672 13 = true := Projected.grow batch8226Part016_through11 batch8226Part016_window12
private theorem batch8226Part016_window13_piece2740 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2740=true := by kernel_check_true
private theorem batch8226Part016_window13_piece2741 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2741=true := by kernel_check_true
private theorem batch8226Part016_window13_piece2742 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2742=true := by kernel_check_true
private theorem batch8226Part016_window13_piece2743 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2743=true := by kernel_check_true
private theorem batch8226Part016_window13 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 685 = true :=
  (join_windows (step := 48) (j := 685) (join_windows (step := 24) (j := 1370) batch8226Part016_window13_piece2740 batch8226Part016_window13_piece2741) (join_windows (step := 24) (j := 1371) batch8226Part016_window13_piece2742 batch8226Part016_window13_piece2743))
private theorem batch8226Part016_through13 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 672 14 = true := Projected.grow batch8226Part016_through12 batch8226Part016_window13
private theorem batch8226Part016_window14_piece2744 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2744=true := by kernel_check_true
private theorem batch8226Part016_window14_piece2745 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2745=true := by kernel_check_true
private theorem batch8226Part016_window14_piece2746 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2746=true := by kernel_check_true
private theorem batch8226Part016_window14_piece2747 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2747=true := by kernel_check_true
private theorem batch8226Part016_window14 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 686 = true :=
  (join_windows (step := 48) (j := 686) (join_windows (step := 24) (j := 1372) batch8226Part016_window14_piece2744 batch8226Part016_window14_piece2745) (join_windows (step := 24) (j := 1373) batch8226Part016_window14_piece2746 batch8226Part016_window14_piece2747))
private theorem batch8226Part016_through14 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 672 15 = true := Projected.grow batch8226Part016_through13 batch8226Part016_window14
private theorem batch8226Part016_window15_piece2748 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2748=true := by kernel_check_true
private theorem batch8226Part016_window15_piece2749 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2749=true := by kernel_check_true
private theorem batch8226Part016_window15_piece2750 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2750=true := by kernel_check_true
private theorem batch8226Part016_window15_piece2751 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2751=true := by kernel_check_true
private theorem batch8226Part016_window15 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 687 = true :=
  (join_windows (step := 48) (j := 687) (join_windows (step := 24) (j := 1374) batch8226Part016_window15_piece2748 batch8226Part016_window15_piece2749) (join_windows (step := 24) (j := 1375) batch8226Part016_window15_piece2750 batch8226Part016_window15_piece2751))
private theorem batch8226Part016_through15 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 672 16 = true := Projected.grow batch8226Part016_through14 batch8226Part016_window15
private theorem batch8226Part016_window16_piece2752 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2752=true := by kernel_check_true
private theorem batch8226Part016_window16_piece2753 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2753=true := by kernel_check_true
private theorem batch8226Part016_window16_piece2754 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2754=true := by kernel_check_true
private theorem batch8226Part016_window16_piece2755 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2755=true := by kernel_check_true
private theorem batch8226Part016_window16 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 688 = true :=
  (join_windows (step := 48) (j := 688) (join_windows (step := 24) (j := 1376) batch8226Part016_window16_piece2752 batch8226Part016_window16_piece2753) (join_windows (step := 24) (j := 1377) batch8226Part016_window16_piece2754 batch8226Part016_window16_piece2755))
private theorem batch8226Part016_through16 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 672 17 = true := Projected.grow batch8226Part016_through15 batch8226Part016_window16
private theorem batch8226Part016_window17_piece2756 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2756=true := by kernel_check_true
private theorem batch8226Part016_window17_piece2757 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2757=true := by kernel_check_true
private theorem batch8226Part016_window17_piece2758 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2758=true := by kernel_check_true
private theorem batch8226Part016_window17_piece2759 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2759=true := by kernel_check_true
private theorem batch8226Part016_window17 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 689 = true :=
  (join_windows (step := 48) (j := 689) (join_windows (step := 24) (j := 1378) batch8226Part016_window17_piece2756 batch8226Part016_window17_piece2757) (join_windows (step := 24) (j := 1379) batch8226Part016_window17_piece2758 batch8226Part016_window17_piece2759))
private theorem batch8226Part016_through17 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 672 18 = true := Projected.grow batch8226Part016_through16 batch8226Part016_window17
private theorem batch8226Part016_window18_piece2760 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2760=true := by kernel_check_true
private theorem batch8226Part016_window18_piece2761 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2761=true := by kernel_check_true
private theorem batch8226Part016_window18_piece2762 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2762=true := by kernel_check_true
private theorem batch8226Part016_window18_piece2763 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2763=true := by kernel_check_true
private theorem batch8226Part016_window18 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 690 = true :=
  (join_windows (step := 48) (j := 690) (join_windows (step := 24) (j := 1380) batch8226Part016_window18_piece2760 batch8226Part016_window18_piece2761) (join_windows (step := 24) (j := 1381) batch8226Part016_window18_piece2762 batch8226Part016_window18_piece2763))
private theorem batch8226Part016_through18 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 672 19 = true := Projected.grow batch8226Part016_through17 batch8226Part016_window18
private theorem batch8226Part016_window19_piece2764 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2764=true := by kernel_check_true
private theorem batch8226Part016_window19_piece2765 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2765=true := by kernel_check_true
private theorem batch8226Part016_window19_piece2766 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2766=true := by kernel_check_true
private theorem batch8226Part016_window19_piece2767 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2767=true := by kernel_check_true
private theorem batch8226Part016_window19 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 691 = true :=
  (join_windows (step := 48) (j := 691) (join_windows (step := 24) (j := 1382) batch8226Part016_window19_piece2764 batch8226Part016_window19_piece2765) (join_windows (step := 24) (j := 1383) batch8226Part016_window19_piece2766 batch8226Part016_window19_piece2767))
private theorem batch8226Part016_through19 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 672 20 = true := Projected.grow batch8226Part016_through18 batch8226Part016_window19
private theorem batch8226Part016_window20_piece2768 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2768=true := by kernel_check_true
private theorem batch8226Part016_window20_piece2769 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2769=true := by kernel_check_true
private theorem batch8226Part016_window20_piece2770 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2770=true := by kernel_check_true
private theorem batch8226Part016_window20_piece2771 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2771=true := by kernel_check_true
private theorem batch8226Part016_window20 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 692 = true :=
  (join_windows (step := 48) (j := 692) (join_windows (step := 24) (j := 1384) batch8226Part016_window20_piece2768 batch8226Part016_window20_piece2769) (join_windows (step := 24) (j := 1385) batch8226Part016_window20_piece2770 batch8226Part016_window20_piece2771))
private theorem batch8226Part016_through20 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 672 21 = true := Projected.grow batch8226Part016_through19 batch8226Part016_window20
private theorem batch8226Part016_window21_piece2772 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2772=true := by kernel_check_true
private theorem batch8226Part016_window21_piece2773 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2773=true := by kernel_check_true
private theorem batch8226Part016_window21_piece2774 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2774=true := by kernel_check_true
private theorem batch8226Part016_window21_piece2775 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2775=true := by kernel_check_true
private theorem batch8226Part016_window21 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 693 = true :=
  (join_windows (step := 48) (j := 693) (join_windows (step := 24) (j := 1386) batch8226Part016_window21_piece2772 batch8226Part016_window21_piece2773) (join_windows (step := 24) (j := 1387) batch8226Part016_window21_piece2774 batch8226Part016_window21_piece2775))
private theorem batch8226Part016_through21 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 672 22 = true := Projected.grow batch8226Part016_through20 batch8226Part016_window21
private theorem batch8226Part016_window22_piece2776 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2776=true := by kernel_check_true
private theorem batch8226Part016_window22_piece2777 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2777=true := by kernel_check_true
private theorem batch8226Part016_window22_piece2778 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2778=true := by kernel_check_true
private theorem batch8226Part016_window22_piece2779 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2779=true := by kernel_check_true
private theorem batch8226Part016_window22 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 694 = true :=
  (join_windows (step := 48) (j := 694) (join_windows (step := 24) (j := 1388) batch8226Part016_window22_piece2776 batch8226Part016_window22_piece2777) (join_windows (step := 24) (j := 1389) batch8226Part016_window22_piece2778 batch8226Part016_window22_piece2779))
private theorem batch8226Part016_through22 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 672 23 = true := Projected.grow batch8226Part016_through21 batch8226Part016_window22
private theorem batch8226Part016_window23_piece2780 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2780=true := by kernel_check_true
private theorem batch8226Part016_window23_piece2781 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2781=true := by kernel_check_true
private theorem batch8226Part016_window23_piece2782 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2782=true := by kernel_check_true
private theorem batch8226Part016_window23_piece2783 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2783=true := by kernel_check_true
private theorem batch8226Part016_window23 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 695 = true :=
  (join_windows (step := 48) (j := 695) (join_windows (step := 24) (j := 1390) batch8226Part016_window23_piece2780 batch8226Part016_window23_piece2781) (join_windows (step := 24) (j := 1391) batch8226Part016_window23_piece2782 batch8226Part016_window23_piece2783))
private theorem batch8226Part016_through23 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 672 24 = true := Projected.grow batch8226Part016_through22 batch8226Part016_window23
private theorem batch8226Part016_window24_piece2784 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2784=true := by kernel_check_true
private theorem batch8226Part016_window24_piece2785 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2785=true := by kernel_check_true
private theorem batch8226Part016_window24_piece2786 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2786=true := by kernel_check_true
private theorem batch8226Part016_window24_piece2787 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2787=true := by kernel_check_true
private theorem batch8226Part016_window24 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 696 = true :=
  (join_windows (step := 48) (j := 696) (join_windows (step := 24) (j := 1392) batch8226Part016_window24_piece2784 batch8226Part016_window24_piece2785) (join_windows (step := 24) (j := 1393) batch8226Part016_window24_piece2786 batch8226Part016_window24_piece2787))
private theorem batch8226Part016_through24 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 672 25 = true := Projected.grow batch8226Part016_through23 batch8226Part016_window24
private theorem batch8226Part016_window25_piece2788 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2788=true := by kernel_check_true
private theorem batch8226Part016_window25_piece2789 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2789=true := by kernel_check_true
private theorem batch8226Part016_window25_piece2790 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2790=true := by kernel_check_true
private theorem batch8226Part016_window25_piece2791 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2791=true := by kernel_check_true
private theorem batch8226Part016_window25 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 697 = true :=
  (join_windows (step := 48) (j := 697) (join_windows (step := 24) (j := 1394) batch8226Part016_window25_piece2788 batch8226Part016_window25_piece2789) (join_windows (step := 24) (j := 1395) batch8226Part016_window25_piece2790 batch8226Part016_window25_piece2791))
private theorem batch8226Part016_through25 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 672 26 = true := Projected.grow batch8226Part016_through24 batch8226Part016_window25
private theorem batch8226Part016_window26_piece2792 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2792=true := by kernel_check_true
private theorem batch8226Part016_window26_piece2793 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2793=true := by kernel_check_true
private theorem batch8226Part016_window26_piece2794 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2794=true := by kernel_check_true
private theorem batch8226Part016_window26_piece2795 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2795=true := by kernel_check_true
private theorem batch8226Part016_window26 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 698 = true :=
  (join_windows (step := 48) (j := 698) (join_windows (step := 24) (j := 1396) batch8226Part016_window26_piece2792 batch8226Part016_window26_piece2793) (join_windows (step := 24) (j := 1397) batch8226Part016_window26_piece2794 batch8226Part016_window26_piece2795))
private theorem batch8226Part016_through26 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 672 27 = true := Projected.grow batch8226Part016_through25 batch8226Part016_window26
private theorem batch8226Part016_window27_piece2796 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2796=true := by kernel_check_true
private theorem batch8226Part016_window27_piece2797 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2797=true := by kernel_check_true
private theorem batch8226Part016_window27_piece2798 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2798=true := by kernel_check_true
private theorem batch8226Part016_window27_piece2799 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2799=true := by kernel_check_true
private theorem batch8226Part016_window27 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 699 = true :=
  (join_windows (step := 48) (j := 699) (join_windows (step := 24) (j := 1398) batch8226Part016_window27_piece2796 batch8226Part016_window27_piece2797) (join_windows (step := 24) (j := 1399) batch8226Part016_window27_piece2798 batch8226Part016_window27_piece2799))
private theorem batch8226Part016_through27 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 672 28 = true := Projected.grow batch8226Part016_through26 batch8226Part016_window27
private theorem batch8226Part016_window28_piece2800 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2800=true := by kernel_check_true
private theorem batch8226Part016_window28_piece2801 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2801=true := by kernel_check_true
private theorem batch8226Part016_window28_piece2802 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2802=true := by kernel_check_true
private theorem batch8226Part016_window28_piece2803 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2803=true := by kernel_check_true
private theorem batch8226Part016_window28 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 700 = true :=
  (join_windows (step := 48) (j := 700) (join_windows (step := 24) (j := 1400) batch8226Part016_window28_piece2800 batch8226Part016_window28_piece2801) (join_windows (step := 24) (j := 1401) batch8226Part016_window28_piece2802 batch8226Part016_window28_piece2803))
private theorem batch8226Part016_through28 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 672 29 = true := Projected.grow batch8226Part016_through27 batch8226Part016_window28
private theorem batch8226Part016_window29_piece2804 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2804=true := by kernel_check_true
private theorem batch8226Part016_window29_piece2805 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2805=true := by kernel_check_true
private theorem batch8226Part016_window29_piece2806 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2806=true := by kernel_check_true
private theorem batch8226Part016_window29_piece2807 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2807=true := by kernel_check_true
private theorem batch8226Part016_window29 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 701 = true :=
  (join_windows (step := 48) (j := 701) (join_windows (step := 24) (j := 1402) batch8226Part016_window29_piece2804 batch8226Part016_window29_piece2805) (join_windows (step := 24) (j := 1403) batch8226Part016_window29_piece2806 batch8226Part016_window29_piece2807))
private theorem batch8226Part016_through29 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 672 30 = true := Projected.grow batch8226Part016_through28 batch8226Part016_window29
private theorem batch8226Part016_window30_piece2808 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2808=true := by kernel_check_true
private theorem batch8226Part016_window30_piece2809 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2809=true := by kernel_check_true
private theorem batch8226Part016_window30_piece2810 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2810=true := by kernel_check_true
private theorem batch8226Part016_window30_piece2811 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2811=true := by kernel_check_true
private theorem batch8226Part016_window30 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 702 = true :=
  (join_windows (step := 48) (j := 702) (join_windows (step := 24) (j := 1404) batch8226Part016_window30_piece2808 batch8226Part016_window30_piece2809) (join_windows (step := 24) (j := 1405) batch8226Part016_window30_piece2810 batch8226Part016_window30_piece2811))
private theorem batch8226Part016_through30 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 672 31 = true := Projected.grow batch8226Part016_through29 batch8226Part016_window30
private theorem batch8226Part016_window31_piece2812 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2812=true := by kernel_check_true
private theorem batch8226Part016_window31_piece2813 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2813=true := by kernel_check_true
private theorem batch8226Part016_window31_piece2814 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2814=true := by kernel_check_true
private theorem batch8226Part016_window31_piece2815 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2815=true := by kernel_check_true
private theorem batch8226Part016_window31 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 703 = true :=
  (join_windows (step := 48) (j := 703) (join_windows (step := 24) (j := 1406) batch8226Part016_window31_piece2812 batch8226Part016_window31_piece2813) (join_windows (step := 24) (j := 1407) batch8226Part016_window31_piece2814 batch8226Part016_window31_piece2815))
private theorem batch8226Part016_through31 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 672 32 = true := Projected.grow batch8226Part016_through30 batch8226Part016_window31
private theorem batch8226Part016_window32_piece2816 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2816=true := by kernel_check_true
private theorem batch8226Part016_window32_piece2817 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2817=true := by kernel_check_true
private theorem batch8226Part016_window32_piece2818 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2818=true := by kernel_check_true
private theorem batch8226Part016_window32_piece2819 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2819=true := by kernel_check_true
private theorem batch8226Part016_window32 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 704 = true :=
  (join_windows (step := 48) (j := 704) (join_windows (step := 24) (j := 1408) batch8226Part016_window32_piece2816 batch8226Part016_window32_piece2817) (join_windows (step := 24) (j := 1409) batch8226Part016_window32_piece2818 batch8226Part016_window32_piece2819))
private theorem batch8226Part016_through32 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 672 33 = true := Projected.grow batch8226Part016_through31 batch8226Part016_window32
private theorem batch8226Part016_window33_piece2820 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2820=true := by kernel_check_true
private theorem batch8226Part016_window33_piece2821 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2821=true := by kernel_check_true
private theorem batch8226Part016_window33_piece2822 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2822=true := by kernel_check_true
private theorem batch8226Part016_window33_piece2823 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2823=true := by kernel_check_true
private theorem batch8226Part016_window33 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 705 = true :=
  (join_windows (step := 48) (j := 705) (join_windows (step := 24) (j := 1410) batch8226Part016_window33_piece2820 batch8226Part016_window33_piece2821) (join_windows (step := 24) (j := 1411) batch8226Part016_window33_piece2822 batch8226Part016_window33_piece2823))
private theorem batch8226Part016_through33 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 672 34 = true := Projected.grow batch8226Part016_through32 batch8226Part016_window33
private theorem batch8226Part016_window34_piece2824 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2824=true := by kernel_check_true
private theorem batch8226Part016_window34_piece2825 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2825=true := by kernel_check_true
private theorem batch8226Part016_window34_piece2826 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2826=true := by kernel_check_true
private theorem batch8226Part016_window34_piece2827 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2827=true := by kernel_check_true
private theorem batch8226Part016_window34 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 706 = true :=
  (join_windows (step := 48) (j := 706) (join_windows (step := 24) (j := 1412) batch8226Part016_window34_piece2824 batch8226Part016_window34_piece2825) (join_windows (step := 24) (j := 1413) batch8226Part016_window34_piece2826 batch8226Part016_window34_piece2827))
private theorem batch8226Part016_through34 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 672 35 = true := Projected.grow batch8226Part016_through33 batch8226Part016_window34
private theorem batch8226Part016_window35_piece2828 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2828=true := by kernel_check_true
private theorem batch8226Part016_window35_piece2829 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2829=true := by kernel_check_true
private theorem batch8226Part016_window35_piece2830 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2830=true := by kernel_check_true
private theorem batch8226Part016_window35_piece2831 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2831=true := by kernel_check_true
private theorem batch8226Part016_window35 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 707 = true :=
  (join_windows (step := 48) (j := 707) (join_windows (step := 24) (j := 1414) batch8226Part016_window35_piece2828 batch8226Part016_window35_piece2829) (join_windows (step := 24) (j := 1415) batch8226Part016_window35_piece2830 batch8226Part016_window35_piece2831))
private theorem batch8226Part016_through35 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 672 36 = true := Projected.grow batch8226Part016_through34 batch8226Part016_window35
private theorem batch8226Part016_window36_piece2832 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2832=true := by kernel_check_true
private theorem batch8226Part016_window36_piece2833 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2833=true := by kernel_check_true
private theorem batch8226Part016_window36_piece2834 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2834=true := by kernel_check_true
private theorem batch8226Part016_window36_piece2835 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2835=true := by kernel_check_true
private theorem batch8226Part016_window36 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 708 = true :=
  (join_windows (step := 48) (j := 708) (join_windows (step := 24) (j := 1416) batch8226Part016_window36_piece2832 batch8226Part016_window36_piece2833) (join_windows (step := 24) (j := 1417) batch8226Part016_window36_piece2834 batch8226Part016_window36_piece2835))
private theorem batch8226Part016_through36 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 672 37 = true := Projected.grow batch8226Part016_through35 batch8226Part016_window36
private theorem batch8226Part016_window37_piece2836 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2836=true := by kernel_check_true
private theorem batch8226Part016_window37_piece2837 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2837=true := by kernel_check_true
private theorem batch8226Part016_window37_piece2838 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2838=true := by kernel_check_true
private theorem batch8226Part016_window37_piece2839 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2839=true := by kernel_check_true
private theorem batch8226Part016_window37 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 709 = true :=
  (join_windows (step := 48) (j := 709) (join_windows (step := 24) (j := 1418) batch8226Part016_window37_piece2836 batch8226Part016_window37_piece2837) (join_windows (step := 24) (j := 1419) batch8226Part016_window37_piece2838 batch8226Part016_window37_piece2839))
private theorem batch8226Part016_through37 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 672 38 = true := Projected.grow batch8226Part016_through36 batch8226Part016_window37
private theorem batch8226Part016_window38_piece2840 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2840=true := by kernel_check_true
private theorem batch8226Part016_window38_piece2841 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2841=true := by kernel_check_true
private theorem batch8226Part016_window38_piece2842 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2842=true := by kernel_check_true
private theorem batch8226Part016_window38_piece2843 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2843=true := by kernel_check_true
private theorem batch8226Part016_window38 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 710 = true :=
  (join_windows (step := 48) (j := 710) (join_windows (step := 24) (j := 1420) batch8226Part016_window38_piece2840 batch8226Part016_window38_piece2841) (join_windows (step := 24) (j := 1421) batch8226Part016_window38_piece2842 batch8226Part016_window38_piece2843))
private theorem batch8226Part016_through38 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 672 39 = true := Projected.grow batch8226Part016_through37 batch8226Part016_window38
private theorem batch8226Part016_window39_piece2844 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2844=true := by kernel_check_true
private theorem batch8226Part016_window39_piece2845 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2845=true := by kernel_check_true
private theorem batch8226Part016_window39_piece2846 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2846=true := by kernel_check_true
private theorem batch8226Part016_window39_piece2847 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2847=true := by kernel_check_true
private theorem batch8226Part016_window39 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 711 = true :=
  (join_windows (step := 48) (j := 711) (join_windows (step := 24) (j := 1422) batch8226Part016_window39_piece2844 batch8226Part016_window39_piece2845) (join_windows (step := 24) (j := 1423) batch8226Part016_window39_piece2846 batch8226Part016_window39_piece2847))
private theorem batch8226Part016_through39 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 672 40 = true := Projected.grow batch8226Part016_through38 batch8226Part016_window39
private theorem batch8226Part016_window40_piece2848 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2848=true := by kernel_check_true
private theorem batch8226Part016_window40_piece2849 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2849=true := by kernel_check_true
private theorem batch8226Part016_window40_piece2850 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2850=true := by kernel_check_true
private theorem batch8226Part016_window40_piece2851 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2851=true := by kernel_check_true
private theorem batch8226Part016_window40 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 712 = true :=
  (join_windows (step := 48) (j := 712) (join_windows (step := 24) (j := 1424) batch8226Part016_window40_piece2848 batch8226Part016_window40_piece2849) (join_windows (step := 24) (j := 1425) batch8226Part016_window40_piece2850 batch8226Part016_window40_piece2851))
private theorem batch8226Part016_through40 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 672 41 = true := Projected.grow batch8226Part016_through39 batch8226Part016_window40
private theorem batch8226Part016_window41_piece2852 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2852=true := by kernel_check_true
private theorem batch8226Part016_window41_piece2853 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2853=true := by kernel_check_true
private theorem batch8226Part016_window41_piece2854 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2854=true := by kernel_check_true
private theorem batch8226Part016_window41_piece2855 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2855=true := by kernel_check_true
private theorem batch8226Part016_window41 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 713 = true :=
  (join_windows (step := 48) (j := 713) (join_windows (step := 24) (j := 1426) batch8226Part016_window41_piece2852 batch8226Part016_window41_piece2853) (join_windows (step := 24) (j := 1427) batch8226Part016_window41_piece2854 batch8226Part016_window41_piece2855))
private theorem batch8226Part016_through41 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 672 42 = true := Projected.grow batch8226Part016_through40 batch8226Part016_window41
theorem batch8226Part016 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 672 42 = true := batch8226Part016_through41

end Levine.BookPair.IntegerChecks
