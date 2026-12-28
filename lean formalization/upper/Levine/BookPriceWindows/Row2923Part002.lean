import Levine.BookPairClassNumbers.Part057
import Levine.BookPairPriceData.Part057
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


private theorem batch2923Part002_initial : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 84 0 = true := rfl
private theorem batch2923Part002_window0_piece672 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 672=true := by kernel_check_true
private theorem batch2923Part002_window0_piece673 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 673=true := by kernel_check_true
private theorem batch2923Part002_window0_piece674 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 674=true := by kernel_check_true
private theorem batch2923Part002_window0_piece675 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 675=true := by kernel_check_true
private theorem batch2923Part002_window0_piece676 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 676=true := by kernel_check_true
private theorem batch2923Part002_window0_piece677 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 677=true := by kernel_check_true
private theorem batch2923Part002_window0_piece678 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 678=true := by kernel_check_true
private theorem batch2923Part002_window0_piece679 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 679=true := by kernel_check_true
private theorem batch2923Part002_window0 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 84 = true :=
  (join_windows (step := 48) (j := 84) (join_windows (step := 24) (j := 168) (join_windows (step := 12) (j := 336) batch2923Part002_window0_piece672 batch2923Part002_window0_piece673) (join_windows (step := 12) (j := 337) batch2923Part002_window0_piece674 batch2923Part002_window0_piece675)) (join_windows (step := 24) (j := 169) (join_windows (step := 12) (j := 338) batch2923Part002_window0_piece676 batch2923Part002_window0_piece677) (join_windows (step := 12) (j := 339) batch2923Part002_window0_piece678 batch2923Part002_window0_piece679)))
private theorem batch2923Part002_through0 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 84 1 = true := Projected.grow batch2923Part002_initial batch2923Part002_window0
private theorem batch2923Part002_window1_piece680 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 680=true := by kernel_check_true
private theorem batch2923Part002_window1_piece681 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 681=true := by kernel_check_true
private theorem batch2923Part002_window1_piece682 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 682=true := by kernel_check_true
private theorem batch2923Part002_window1_piece683 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 683=true := by kernel_check_true
private theorem batch2923Part002_window1_piece684 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 684=true := by kernel_check_true
private theorem batch2923Part002_window1_piece685 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 685=true := by kernel_check_true
private theorem batch2923Part002_window1_piece686 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 686=true := by kernel_check_true
private theorem batch2923Part002_window1_piece687 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 687=true := by kernel_check_true
private theorem batch2923Part002_window1 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 85 = true :=
  (join_windows (step := 48) (j := 85) (join_windows (step := 24) (j := 170) (join_windows (step := 12) (j := 340) batch2923Part002_window1_piece680 batch2923Part002_window1_piece681) (join_windows (step := 12) (j := 341) batch2923Part002_window1_piece682 batch2923Part002_window1_piece683)) (join_windows (step := 24) (j := 171) (join_windows (step := 12) (j := 342) batch2923Part002_window1_piece684 batch2923Part002_window1_piece685) (join_windows (step := 12) (j := 343) batch2923Part002_window1_piece686 batch2923Part002_window1_piece687)))
private theorem batch2923Part002_through1 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 84 2 = true := Projected.grow batch2923Part002_through0 batch2923Part002_window1
private theorem batch2923Part002_window2_piece688 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 688=true := by kernel_check_true
private theorem batch2923Part002_window2_piece689 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 689=true := by kernel_check_true
private theorem batch2923Part002_window2_piece690 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 690=true := by kernel_check_true
private theorem batch2923Part002_window2_piece691 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 691=true := by kernel_check_true
private theorem batch2923Part002_window2_piece692 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 692=true := by kernel_check_true
private theorem batch2923Part002_window2_piece693 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 693=true := by kernel_check_true
private theorem batch2923Part002_window2_piece694 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 694=true := by kernel_check_true
private theorem batch2923Part002_window2_piece695 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 695=true := by kernel_check_true
private theorem batch2923Part002_window2 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 86 = true :=
  (join_windows (step := 48) (j := 86) (join_windows (step := 24) (j := 172) (join_windows (step := 12) (j := 344) batch2923Part002_window2_piece688 batch2923Part002_window2_piece689) (join_windows (step := 12) (j := 345) batch2923Part002_window2_piece690 batch2923Part002_window2_piece691)) (join_windows (step := 24) (j := 173) (join_windows (step := 12) (j := 346) batch2923Part002_window2_piece692 batch2923Part002_window2_piece693) (join_windows (step := 12) (j := 347) batch2923Part002_window2_piece694 batch2923Part002_window2_piece695)))
private theorem batch2923Part002_through2 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 84 3 = true := Projected.grow batch2923Part002_through1 batch2923Part002_window2
private theorem batch2923Part002_window3_piece696 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 696=true := by kernel_check_true
private theorem batch2923Part002_window3_piece697 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 697=true := by kernel_check_true
private theorem batch2923Part002_window3_piece698 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 698=true := by kernel_check_true
private theorem batch2923Part002_window3_piece699 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 699=true := by kernel_check_true
private theorem batch2923Part002_window3_piece700 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 700=true := by kernel_check_true
private theorem batch2923Part002_window3_piece701 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 701=true := by kernel_check_true
private theorem batch2923Part002_window3_piece702 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 702=true := by kernel_check_true
private theorem batch2923Part002_window3_piece703 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 703=true := by kernel_check_true
private theorem batch2923Part002_window3 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 87 = true :=
  (join_windows (step := 48) (j := 87) (join_windows (step := 24) (j := 174) (join_windows (step := 12) (j := 348) batch2923Part002_window3_piece696 batch2923Part002_window3_piece697) (join_windows (step := 12) (j := 349) batch2923Part002_window3_piece698 batch2923Part002_window3_piece699)) (join_windows (step := 24) (j := 175) (join_windows (step := 12) (j := 350) batch2923Part002_window3_piece700 batch2923Part002_window3_piece701) (join_windows (step := 12) (j := 351) batch2923Part002_window3_piece702 batch2923Part002_window3_piece703)))
private theorem batch2923Part002_through3 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 84 4 = true := Projected.grow batch2923Part002_through2 batch2923Part002_window3
private theorem batch2923Part002_window4_piece704 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 704=true := by kernel_check_true
private theorem batch2923Part002_window4_piece705 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 705=true := by kernel_check_true
private theorem batch2923Part002_window4_piece706 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 706=true := by kernel_check_true
private theorem batch2923Part002_window4_piece707 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 707=true := by kernel_check_true
private theorem batch2923Part002_window4_piece708 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 708=true := by kernel_check_true
private theorem batch2923Part002_window4_piece709 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 709=true := by kernel_check_true
private theorem batch2923Part002_window4_piece710 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 710=true := by kernel_check_true
private theorem batch2923Part002_window4_piece711 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 711=true := by kernel_check_true
private theorem batch2923Part002_window4 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 88 = true :=
  (join_windows (step := 48) (j := 88) (join_windows (step := 24) (j := 176) (join_windows (step := 12) (j := 352) batch2923Part002_window4_piece704 batch2923Part002_window4_piece705) (join_windows (step := 12) (j := 353) batch2923Part002_window4_piece706 batch2923Part002_window4_piece707)) (join_windows (step := 24) (j := 177) (join_windows (step := 12) (j := 354) batch2923Part002_window4_piece708 batch2923Part002_window4_piece709) (join_windows (step := 12) (j := 355) batch2923Part002_window4_piece710 batch2923Part002_window4_piece711)))
private theorem batch2923Part002_through4 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 84 5 = true := Projected.grow batch2923Part002_through3 batch2923Part002_window4
private theorem batch2923Part002_window5_piece712 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 712=true := by kernel_check_true
private theorem batch2923Part002_window5_piece713 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 713=true := by kernel_check_true
private theorem batch2923Part002_window5_piece714 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 714=true := by kernel_check_true
private theorem batch2923Part002_window5_piece715 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 715=true := by kernel_check_true
private theorem batch2923Part002_window5_piece716 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 716=true := by kernel_check_true
private theorem batch2923Part002_window5_piece717 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 717=true := by kernel_check_true
private theorem batch2923Part002_window5_piece718 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 718=true := by kernel_check_true
private theorem batch2923Part002_window5_piece719 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 719=true := by kernel_check_true
private theorem batch2923Part002_window5 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 89 = true :=
  (join_windows (step := 48) (j := 89) (join_windows (step := 24) (j := 178) (join_windows (step := 12) (j := 356) batch2923Part002_window5_piece712 batch2923Part002_window5_piece713) (join_windows (step := 12) (j := 357) batch2923Part002_window5_piece714 batch2923Part002_window5_piece715)) (join_windows (step := 24) (j := 179) (join_windows (step := 12) (j := 358) batch2923Part002_window5_piece716 batch2923Part002_window5_piece717) (join_windows (step := 12) (j := 359) batch2923Part002_window5_piece718 batch2923Part002_window5_piece719)))
private theorem batch2923Part002_through5 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 84 6 = true := Projected.grow batch2923Part002_through4 batch2923Part002_window5
private theorem batch2923Part002_window6_piece720 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 720=true := by kernel_check_true
private theorem batch2923Part002_window6_piece721 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 721=true := by kernel_check_true
private theorem batch2923Part002_window6_piece722 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 722=true := by kernel_check_true
private theorem batch2923Part002_window6_piece723 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 723=true := by kernel_check_true
private theorem batch2923Part002_window6_piece724 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 724=true := by kernel_check_true
private theorem batch2923Part002_window6_piece725 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 725=true := by kernel_check_true
private theorem batch2923Part002_window6_piece726 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 726=true := by kernel_check_true
private theorem batch2923Part002_window6_piece727 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 727=true := by kernel_check_true
private theorem batch2923Part002_window6 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 90 = true :=
  (join_windows (step := 48) (j := 90) (join_windows (step := 24) (j := 180) (join_windows (step := 12) (j := 360) batch2923Part002_window6_piece720 batch2923Part002_window6_piece721) (join_windows (step := 12) (j := 361) batch2923Part002_window6_piece722 batch2923Part002_window6_piece723)) (join_windows (step := 24) (j := 181) (join_windows (step := 12) (j := 362) batch2923Part002_window6_piece724 batch2923Part002_window6_piece725) (join_windows (step := 12) (j := 363) batch2923Part002_window6_piece726 batch2923Part002_window6_piece727)))
private theorem batch2923Part002_through6 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 84 7 = true := Projected.grow batch2923Part002_through5 batch2923Part002_window6
private theorem batch2923Part002_window7_piece728 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 728=true := by kernel_check_true
private theorem batch2923Part002_window7_piece729 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 729=true := by kernel_check_true
private theorem batch2923Part002_window7_piece730 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 730=true := by kernel_check_true
private theorem batch2923Part002_window7_piece731 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 731=true := by kernel_check_true
private theorem batch2923Part002_window7_piece732 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 732=true := by kernel_check_true
private theorem batch2923Part002_window7_piece733 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 733=true := by kernel_check_true
private theorem batch2923Part002_window7_piece734 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 734=true := by kernel_check_true
private theorem batch2923Part002_window7_piece735 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 735=true := by kernel_check_true
private theorem batch2923Part002_window7 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 91 = true :=
  (join_windows (step := 48) (j := 91) (join_windows (step := 24) (j := 182) (join_windows (step := 12) (j := 364) batch2923Part002_window7_piece728 batch2923Part002_window7_piece729) (join_windows (step := 12) (j := 365) batch2923Part002_window7_piece730 batch2923Part002_window7_piece731)) (join_windows (step := 24) (j := 183) (join_windows (step := 12) (j := 366) batch2923Part002_window7_piece732 batch2923Part002_window7_piece733) (join_windows (step := 12) (j := 367) batch2923Part002_window7_piece734 batch2923Part002_window7_piece735)))
private theorem batch2923Part002_through7 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 84 8 = true := Projected.grow batch2923Part002_through6 batch2923Part002_window7
private theorem batch2923Part002_window8_piece736 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 736=true := by kernel_check_true
private theorem batch2923Part002_window8_piece737 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 737=true := by kernel_check_true
private theorem batch2923Part002_window8_piece738 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 738=true := by kernel_check_true
private theorem batch2923Part002_window8_piece739 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 739=true := by kernel_check_true
private theorem batch2923Part002_window8_piece740 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 740=true := by kernel_check_true
private theorem batch2923Part002_window8_piece741 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 741=true := by kernel_check_true
private theorem batch2923Part002_window8_piece742 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 742=true := by kernel_check_true
private theorem batch2923Part002_window8_piece743 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 743=true := by kernel_check_true
private theorem batch2923Part002_window8 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 92 = true :=
  (join_windows (step := 48) (j := 92) (join_windows (step := 24) (j := 184) (join_windows (step := 12) (j := 368) batch2923Part002_window8_piece736 batch2923Part002_window8_piece737) (join_windows (step := 12) (j := 369) batch2923Part002_window8_piece738 batch2923Part002_window8_piece739)) (join_windows (step := 24) (j := 185) (join_windows (step := 12) (j := 370) batch2923Part002_window8_piece740 batch2923Part002_window8_piece741) (join_windows (step := 12) (j := 371) batch2923Part002_window8_piece742 batch2923Part002_window8_piece743)))
private theorem batch2923Part002_through8 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 84 9 = true := Projected.grow batch2923Part002_through7 batch2923Part002_window8
private theorem batch2923Part002_window9_piece744 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 744=true := by kernel_check_true
private theorem batch2923Part002_window9_piece745 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 745=true := by kernel_check_true
private theorem batch2923Part002_window9_piece746 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 746=true := by kernel_check_true
private theorem batch2923Part002_window9_piece747 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 747=true := by kernel_check_true
private theorem batch2923Part002_window9_piece748 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 748=true := by kernel_check_true
private theorem batch2923Part002_window9_piece749 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 749=true := by kernel_check_true
private theorem batch2923Part002_window9_piece750 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 750=true := by kernel_check_true
private theorem batch2923Part002_window9_piece751 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 751=true := by kernel_check_true
private theorem batch2923Part002_window9 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 93 = true :=
  (join_windows (step := 48) (j := 93) (join_windows (step := 24) (j := 186) (join_windows (step := 12) (j := 372) batch2923Part002_window9_piece744 batch2923Part002_window9_piece745) (join_windows (step := 12) (j := 373) batch2923Part002_window9_piece746 batch2923Part002_window9_piece747)) (join_windows (step := 24) (j := 187) (join_windows (step := 12) (j := 374) batch2923Part002_window9_piece748 batch2923Part002_window9_piece749) (join_windows (step := 12) (j := 375) batch2923Part002_window9_piece750 batch2923Part002_window9_piece751)))
private theorem batch2923Part002_through9 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 84 10 = true := Projected.grow batch2923Part002_through8 batch2923Part002_window9
private theorem batch2923Part002_window10_piece752 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 752=true := by kernel_check_true
private theorem batch2923Part002_window10_piece753 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 753=true := by kernel_check_true
private theorem batch2923Part002_window10_piece754 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 754=true := by kernel_check_true
private theorem batch2923Part002_window10_piece755 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 755=true := by kernel_check_true
private theorem batch2923Part002_window10_piece756 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 756=true := by kernel_check_true
private theorem batch2923Part002_window10_piece757 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 757=true := by kernel_check_true
private theorem batch2923Part002_window10_piece758 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 758=true := by kernel_check_true
private theorem batch2923Part002_window10_piece759 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 759=true := by kernel_check_true
private theorem batch2923Part002_window10 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 94 = true :=
  (join_windows (step := 48) (j := 94) (join_windows (step := 24) (j := 188) (join_windows (step := 12) (j := 376) batch2923Part002_window10_piece752 batch2923Part002_window10_piece753) (join_windows (step := 12) (j := 377) batch2923Part002_window10_piece754 batch2923Part002_window10_piece755)) (join_windows (step := 24) (j := 189) (join_windows (step := 12) (j := 378) batch2923Part002_window10_piece756 batch2923Part002_window10_piece757) (join_windows (step := 12) (j := 379) batch2923Part002_window10_piece758 batch2923Part002_window10_piece759)))
private theorem batch2923Part002_through10 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 84 11 = true := Projected.grow batch2923Part002_through9 batch2923Part002_window10
private theorem batch2923Part002_window11_piece760 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 760=true := by kernel_check_true
private theorem batch2923Part002_window11_piece761 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 761=true := by kernel_check_true
private theorem batch2923Part002_window11_piece762 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 762=true := by kernel_check_true
private theorem batch2923Part002_window11_piece763 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 763=true := by kernel_check_true
private theorem batch2923Part002_window11_piece764 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 764=true := by kernel_check_true
private theorem batch2923Part002_window11_piece765 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 765=true := by kernel_check_true
private theorem batch2923Part002_window11_piece766 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 766=true := by kernel_check_true
private theorem batch2923Part002_window11_piece767 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 767=true := by kernel_check_true
private theorem batch2923Part002_window11 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 95 = true :=
  (join_windows (step := 48) (j := 95) (join_windows (step := 24) (j := 190) (join_windows (step := 12) (j := 380) batch2923Part002_window11_piece760 batch2923Part002_window11_piece761) (join_windows (step := 12) (j := 381) batch2923Part002_window11_piece762 batch2923Part002_window11_piece763)) (join_windows (step := 24) (j := 191) (join_windows (step := 12) (j := 382) batch2923Part002_window11_piece764 batch2923Part002_window11_piece765) (join_windows (step := 12) (j := 383) batch2923Part002_window11_piece766 batch2923Part002_window11_piece767)))
private theorem batch2923Part002_through11 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 84 12 = true := Projected.grow batch2923Part002_through10 batch2923Part002_window11
private theorem batch2923Part002_window12_piece768 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 768=true := by kernel_check_true
private theorem batch2923Part002_window12_piece769 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 769=true := by kernel_check_true
private theorem batch2923Part002_window12_piece770 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 770=true := by kernel_check_true
private theorem batch2923Part002_window12_piece771 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 771=true := by kernel_check_true
private theorem batch2923Part002_window12_piece772 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 772=true := by kernel_check_true
private theorem batch2923Part002_window12_piece773 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 773=true := by kernel_check_true
private theorem batch2923Part002_window12_piece774 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 774=true := by kernel_check_true
private theorem batch2923Part002_window12_piece775 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 775=true := by kernel_check_true
private theorem batch2923Part002_window12 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 96 = true :=
  (join_windows (step := 48) (j := 96) (join_windows (step := 24) (j := 192) (join_windows (step := 12) (j := 384) batch2923Part002_window12_piece768 batch2923Part002_window12_piece769) (join_windows (step := 12) (j := 385) batch2923Part002_window12_piece770 batch2923Part002_window12_piece771)) (join_windows (step := 24) (j := 193) (join_windows (step := 12) (j := 386) batch2923Part002_window12_piece772 batch2923Part002_window12_piece773) (join_windows (step := 12) (j := 387) batch2923Part002_window12_piece774 batch2923Part002_window12_piece775)))
private theorem batch2923Part002_through12 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 84 13 = true := Projected.grow batch2923Part002_through11 batch2923Part002_window12
private theorem batch2923Part002_window13_piece776 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 776=true := by kernel_check_true
private theorem batch2923Part002_window13_piece777 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 777=true := by kernel_check_true
private theorem batch2923Part002_window13_piece778 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 778=true := by kernel_check_true
private theorem batch2923Part002_window13_piece779 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 779=true := by kernel_check_true
private theorem batch2923Part002_window13_piece780 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 780=true := by kernel_check_true
private theorem batch2923Part002_window13_piece781 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 781=true := by kernel_check_true
private theorem batch2923Part002_window13_piece782 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 782=true := by kernel_check_true
private theorem batch2923Part002_window13_piece783 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 783=true := by kernel_check_true
private theorem batch2923Part002_window13 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 97 = true :=
  (join_windows (step := 48) (j := 97) (join_windows (step := 24) (j := 194) (join_windows (step := 12) (j := 388) batch2923Part002_window13_piece776 batch2923Part002_window13_piece777) (join_windows (step := 12) (j := 389) batch2923Part002_window13_piece778 batch2923Part002_window13_piece779)) (join_windows (step := 24) (j := 195) (join_windows (step := 12) (j := 390) batch2923Part002_window13_piece780 batch2923Part002_window13_piece781) (join_windows (step := 12) (j := 391) batch2923Part002_window13_piece782 batch2923Part002_window13_piece783)))
private theorem batch2923Part002_through13 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 84 14 = true := Projected.grow batch2923Part002_through12 batch2923Part002_window13
private theorem batch2923Part002_window14_piece784 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 784=true := by kernel_check_true
private theorem batch2923Part002_window14_piece785 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 785=true := by kernel_check_true
private theorem batch2923Part002_window14_piece786 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 786=true := by kernel_check_true
private theorem batch2923Part002_window14_piece787 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 787=true := by kernel_check_true
private theorem batch2923Part002_window14_piece788 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 788=true := by kernel_check_true
private theorem batch2923Part002_window14_piece789 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 789=true := by kernel_check_true
private theorem batch2923Part002_window14_piece790 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 790=true := by kernel_check_true
private theorem batch2923Part002_window14_piece791 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 791=true := by kernel_check_true
private theorem batch2923Part002_window14 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 98 = true :=
  (join_windows (step := 48) (j := 98) (join_windows (step := 24) (j := 196) (join_windows (step := 12) (j := 392) batch2923Part002_window14_piece784 batch2923Part002_window14_piece785) (join_windows (step := 12) (j := 393) batch2923Part002_window14_piece786 batch2923Part002_window14_piece787)) (join_windows (step := 24) (j := 197) (join_windows (step := 12) (j := 394) batch2923Part002_window14_piece788 batch2923Part002_window14_piece789) (join_windows (step := 12) (j := 395) batch2923Part002_window14_piece790 batch2923Part002_window14_piece791)))
private theorem batch2923Part002_through14 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 84 15 = true := Projected.grow batch2923Part002_through13 batch2923Part002_window14
private theorem batch2923Part002_window15_piece792 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 792=true := by kernel_check_true
private theorem batch2923Part002_window15_piece793 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 793=true := by kernel_check_true
private theorem batch2923Part002_window15_piece794 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 794=true := by kernel_check_true
private theorem batch2923Part002_window15_piece795 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 795=true := by kernel_check_true
private theorem batch2923Part002_window15_piece796 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 796=true := by kernel_check_true
private theorem batch2923Part002_window15_piece797 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 797=true := by kernel_check_true
private theorem batch2923Part002_window15_piece798 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 798=true := by kernel_check_true
private theorem batch2923Part002_window15_piece799 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 799=true := by kernel_check_true
private theorem batch2923Part002_window15 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 99 = true :=
  (join_windows (step := 48) (j := 99) (join_windows (step := 24) (j := 198) (join_windows (step := 12) (j := 396) batch2923Part002_window15_piece792 batch2923Part002_window15_piece793) (join_windows (step := 12) (j := 397) batch2923Part002_window15_piece794 batch2923Part002_window15_piece795)) (join_windows (step := 24) (j := 199) (join_windows (step := 12) (j := 398) batch2923Part002_window15_piece796 batch2923Part002_window15_piece797) (join_windows (step := 12) (j := 399) batch2923Part002_window15_piece798 batch2923Part002_window15_piece799)))
private theorem batch2923Part002_through15 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 84 16 = true := Projected.grow batch2923Part002_through14 batch2923Part002_window15
private theorem batch2923Part002_window16_piece800 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 800=true := by kernel_check_true
private theorem batch2923Part002_window16_piece801 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 801=true := by kernel_check_true
private theorem batch2923Part002_window16_piece802 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 802=true := by kernel_check_true
private theorem batch2923Part002_window16_piece803 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 803=true := by kernel_check_true
private theorem batch2923Part002_window16_piece804 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 804=true := by kernel_check_true
private theorem batch2923Part002_window16_piece805 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 805=true := by kernel_check_true
private theorem batch2923Part002_window16_piece806 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 806=true := by kernel_check_true
private theorem batch2923Part002_window16_piece807 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 807=true := by kernel_check_true
private theorem batch2923Part002_window16 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 100 = true :=
  (join_windows (step := 48) (j := 100) (join_windows (step := 24) (j := 200) (join_windows (step := 12) (j := 400) batch2923Part002_window16_piece800 batch2923Part002_window16_piece801) (join_windows (step := 12) (j := 401) batch2923Part002_window16_piece802 batch2923Part002_window16_piece803)) (join_windows (step := 24) (j := 201) (join_windows (step := 12) (j := 402) batch2923Part002_window16_piece804 batch2923Part002_window16_piece805) (join_windows (step := 12) (j := 403) batch2923Part002_window16_piece806 batch2923Part002_window16_piece807)))
private theorem batch2923Part002_through16 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 84 17 = true := Projected.grow batch2923Part002_through15 batch2923Part002_window16
private theorem batch2923Part002_window17_piece808 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 808=true := by kernel_check_true
private theorem batch2923Part002_window17_piece809 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 809=true := by kernel_check_true
private theorem batch2923Part002_window17_piece810 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 810=true := by kernel_check_true
private theorem batch2923Part002_window17_piece811 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 811=true := by kernel_check_true
private theorem batch2923Part002_window17_piece812 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 812=true := by kernel_check_true
private theorem batch2923Part002_window17_piece813 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 813=true := by kernel_check_true
private theorem batch2923Part002_window17_piece814 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 814=true := by kernel_check_true
private theorem batch2923Part002_window17_piece815 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 815=true := by kernel_check_true
private theorem batch2923Part002_window17 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 101 = true :=
  (join_windows (step := 48) (j := 101) (join_windows (step := 24) (j := 202) (join_windows (step := 12) (j := 404) batch2923Part002_window17_piece808 batch2923Part002_window17_piece809) (join_windows (step := 12) (j := 405) batch2923Part002_window17_piece810 batch2923Part002_window17_piece811)) (join_windows (step := 24) (j := 203) (join_windows (step := 12) (j := 406) batch2923Part002_window17_piece812 batch2923Part002_window17_piece813) (join_windows (step := 12) (j := 407) batch2923Part002_window17_piece814 batch2923Part002_window17_piece815)))
private theorem batch2923Part002_through17 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 84 18 = true := Projected.grow batch2923Part002_through16 batch2923Part002_window17
private theorem batch2923Part002_window18_piece816 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 816=true := by kernel_check_true
private theorem batch2923Part002_window18_piece817 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 817=true := by kernel_check_true
private theorem batch2923Part002_window18_piece818 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 818=true := by kernel_check_true
private theorem batch2923Part002_window18_piece819 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 819=true := by kernel_check_true
private theorem batch2923Part002_window18_piece820 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 820=true := by kernel_check_true
private theorem batch2923Part002_window18_piece821 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 821=true := by kernel_check_true
private theorem batch2923Part002_window18_piece822 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 822=true := by kernel_check_true
private theorem batch2923Part002_window18_piece823 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 823=true := by kernel_check_true
private theorem batch2923Part002_window18 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 102 = true :=
  (join_windows (step := 48) (j := 102) (join_windows (step := 24) (j := 204) (join_windows (step := 12) (j := 408) batch2923Part002_window18_piece816 batch2923Part002_window18_piece817) (join_windows (step := 12) (j := 409) batch2923Part002_window18_piece818 batch2923Part002_window18_piece819)) (join_windows (step := 24) (j := 205) (join_windows (step := 12) (j := 410) batch2923Part002_window18_piece820 batch2923Part002_window18_piece821) (join_windows (step := 12) (j := 411) batch2923Part002_window18_piece822 batch2923Part002_window18_piece823)))
private theorem batch2923Part002_through18 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 84 19 = true := Projected.grow batch2923Part002_through17 batch2923Part002_window18
private theorem batch2923Part002_window19_piece824 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 824=true := by kernel_check_true
private theorem batch2923Part002_window19_piece825 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 825=true := by kernel_check_true
private theorem batch2923Part002_window19_piece826 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 826=true := by kernel_check_true
private theorem batch2923Part002_window19_piece827 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 827=true := by kernel_check_true
private theorem batch2923Part002_window19_piece828 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 828=true := by kernel_check_true
private theorem batch2923Part002_window19_piece829 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 829=true := by kernel_check_true
private theorem batch2923Part002_window19_piece830 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 830=true := by kernel_check_true
private theorem batch2923Part002_window19_piece831 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 831=true := by kernel_check_true
private theorem batch2923Part002_window19 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 103 = true :=
  (join_windows (step := 48) (j := 103) (join_windows (step := 24) (j := 206) (join_windows (step := 12) (j := 412) batch2923Part002_window19_piece824 batch2923Part002_window19_piece825) (join_windows (step := 12) (j := 413) batch2923Part002_window19_piece826 batch2923Part002_window19_piece827)) (join_windows (step := 24) (j := 207) (join_windows (step := 12) (j := 414) batch2923Part002_window19_piece828 batch2923Part002_window19_piece829) (join_windows (step := 12) (j := 415) batch2923Part002_window19_piece830 batch2923Part002_window19_piece831)))
private theorem batch2923Part002_through19 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 84 20 = true := Projected.grow batch2923Part002_through18 batch2923Part002_window19
private theorem batch2923Part002_window20_piece832 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 832=true := by kernel_check_true
private theorem batch2923Part002_window20_piece833 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 833=true := by kernel_check_true
private theorem batch2923Part002_window20_piece834 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 834=true := by kernel_check_true
private theorem batch2923Part002_window20_piece835 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 835=true := by kernel_check_true
private theorem batch2923Part002_window20_piece836 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 836=true := by kernel_check_true
private theorem batch2923Part002_window20_piece837 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 837=true := by kernel_check_true
private theorem batch2923Part002_window20_piece838 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 838=true := by kernel_check_true
private theorem batch2923Part002_window20_piece839 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 839=true := by kernel_check_true
private theorem batch2923Part002_window20 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 104 = true :=
  (join_windows (step := 48) (j := 104) (join_windows (step := 24) (j := 208) (join_windows (step := 12) (j := 416) batch2923Part002_window20_piece832 batch2923Part002_window20_piece833) (join_windows (step := 12) (j := 417) batch2923Part002_window20_piece834 batch2923Part002_window20_piece835)) (join_windows (step := 24) (j := 209) (join_windows (step := 12) (j := 418) batch2923Part002_window20_piece836 batch2923Part002_window20_piece837) (join_windows (step := 12) (j := 419) batch2923Part002_window20_piece838 batch2923Part002_window20_piece839)))
private theorem batch2923Part002_through20 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 84 21 = true := Projected.grow batch2923Part002_through19 batch2923Part002_window20
private theorem batch2923Part002_window21_piece840 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 840=true := by kernel_check_true
private theorem batch2923Part002_window21_piece841 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 841=true := by kernel_check_true
private theorem batch2923Part002_window21_piece842 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 842=true := by kernel_check_true
private theorem batch2923Part002_window21_piece843 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 843=true := by kernel_check_true
private theorem batch2923Part002_window21_piece844 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 844=true := by kernel_check_true
private theorem batch2923Part002_window21_piece845 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 845=true := by kernel_check_true
private theorem batch2923Part002_window21_piece846 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 846=true := by kernel_check_true
private theorem batch2923Part002_window21_piece847 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 847=true := by kernel_check_true
private theorem batch2923Part002_window21 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 105 = true :=
  (join_windows (step := 48) (j := 105) (join_windows (step := 24) (j := 210) (join_windows (step := 12) (j := 420) batch2923Part002_window21_piece840 batch2923Part002_window21_piece841) (join_windows (step := 12) (j := 421) batch2923Part002_window21_piece842 batch2923Part002_window21_piece843)) (join_windows (step := 24) (j := 211) (join_windows (step := 12) (j := 422) batch2923Part002_window21_piece844 batch2923Part002_window21_piece845) (join_windows (step := 12) (j := 423) batch2923Part002_window21_piece846 batch2923Part002_window21_piece847)))
private theorem batch2923Part002_through21 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 84 22 = true := Projected.grow batch2923Part002_through20 batch2923Part002_window21
private theorem batch2923Part002_window22_piece848 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 848=true := by kernel_check_true
private theorem batch2923Part002_window22_piece849 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 849=true := by kernel_check_true
private theorem batch2923Part002_window22_piece850 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 850=true := by kernel_check_true
private theorem batch2923Part002_window22_piece851 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 851=true := by kernel_check_true
private theorem batch2923Part002_window22_piece852 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 852=true := by kernel_check_true
private theorem batch2923Part002_window22_piece853 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 853=true := by kernel_check_true
private theorem batch2923Part002_window22_piece854 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 854=true := by kernel_check_true
private theorem batch2923Part002_window22_piece855 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 855=true := by kernel_check_true
private theorem batch2923Part002_window22 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 106 = true :=
  (join_windows (step := 48) (j := 106) (join_windows (step := 24) (j := 212) (join_windows (step := 12) (j := 424) batch2923Part002_window22_piece848 batch2923Part002_window22_piece849) (join_windows (step := 12) (j := 425) batch2923Part002_window22_piece850 batch2923Part002_window22_piece851)) (join_windows (step := 24) (j := 213) (join_windows (step := 12) (j := 426) batch2923Part002_window22_piece852 batch2923Part002_window22_piece853) (join_windows (step := 12) (j := 427) batch2923Part002_window22_piece854 batch2923Part002_window22_piece855)))
private theorem batch2923Part002_through22 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 84 23 = true := Projected.grow batch2923Part002_through21 batch2923Part002_window22
private theorem batch2923Part002_window23_piece856 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 856=true := by kernel_check_true
private theorem batch2923Part002_window23_piece857 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 857=true := by kernel_check_true
private theorem batch2923Part002_window23_piece858 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 858=true := by kernel_check_true
private theorem batch2923Part002_window23_piece859 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 859=true := by kernel_check_true
private theorem batch2923Part002_window23_piece860 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 860=true := by kernel_check_true
private theorem batch2923Part002_window23_piece861 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 861=true := by kernel_check_true
private theorem batch2923Part002_window23_piece862 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 862=true := by kernel_check_true
private theorem batch2923Part002_window23_piece863 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 863=true := by kernel_check_true
private theorem batch2923Part002_window23 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 107 = true :=
  (join_windows (step := 48) (j := 107) (join_windows (step := 24) (j := 214) (join_windows (step := 12) (j := 428) batch2923Part002_window23_piece856 batch2923Part002_window23_piece857) (join_windows (step := 12) (j := 429) batch2923Part002_window23_piece858 batch2923Part002_window23_piece859)) (join_windows (step := 24) (j := 215) (join_windows (step := 12) (j := 430) batch2923Part002_window23_piece860 batch2923Part002_window23_piece861) (join_windows (step := 12) (j := 431) batch2923Part002_window23_piece862 batch2923Part002_window23_piece863)))
private theorem batch2923Part002_through23 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 84 24 = true := Projected.grow batch2923Part002_through22 batch2923Part002_window23
private theorem batch2923Part002_window24_piece864 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 864=true := by kernel_check_true
private theorem batch2923Part002_window24_piece865 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 865=true := by kernel_check_true
private theorem batch2923Part002_window24_piece866 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 866=true := by kernel_check_true
private theorem batch2923Part002_window24_piece867 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 867=true := by kernel_check_true
private theorem batch2923Part002_window24_piece868 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 868=true := by kernel_check_true
private theorem batch2923Part002_window24_piece869 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 869=true := by kernel_check_true
private theorem batch2923Part002_window24_piece870 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 870=true := by kernel_check_true
private theorem batch2923Part002_window24_piece871 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 871=true := by kernel_check_true
private theorem batch2923Part002_window24 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 108 = true :=
  (join_windows (step := 48) (j := 108) (join_windows (step := 24) (j := 216) (join_windows (step := 12) (j := 432) batch2923Part002_window24_piece864 batch2923Part002_window24_piece865) (join_windows (step := 12) (j := 433) batch2923Part002_window24_piece866 batch2923Part002_window24_piece867)) (join_windows (step := 24) (j := 217) (join_windows (step := 12) (j := 434) batch2923Part002_window24_piece868 batch2923Part002_window24_piece869) (join_windows (step := 12) (j := 435) batch2923Part002_window24_piece870 batch2923Part002_window24_piece871)))
private theorem batch2923Part002_through24 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 84 25 = true := Projected.grow batch2923Part002_through23 batch2923Part002_window24
private theorem batch2923Part002_window25_piece872 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 872=true := by kernel_check_true
private theorem batch2923Part002_window25_piece873 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 873=true := by kernel_check_true
private theorem batch2923Part002_window25_piece874 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 874=true := by kernel_check_true
private theorem batch2923Part002_window25_piece875 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 875=true := by kernel_check_true
private theorem batch2923Part002_window25_piece876 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 876=true := by kernel_check_true
private theorem batch2923Part002_window25_piece877 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 877=true := by kernel_check_true
private theorem batch2923Part002_window25_piece878 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 878=true := by kernel_check_true
private theorem batch2923Part002_window25_piece879 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 879=true := by kernel_check_true
private theorem batch2923Part002_window25 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 109 = true :=
  (join_windows (step := 48) (j := 109) (join_windows (step := 24) (j := 218) (join_windows (step := 12) (j := 436) batch2923Part002_window25_piece872 batch2923Part002_window25_piece873) (join_windows (step := 12) (j := 437) batch2923Part002_window25_piece874 batch2923Part002_window25_piece875)) (join_windows (step := 24) (j := 219) (join_windows (step := 12) (j := 438) batch2923Part002_window25_piece876 batch2923Part002_window25_piece877) (join_windows (step := 12) (j := 439) batch2923Part002_window25_piece878 batch2923Part002_window25_piece879)))
private theorem batch2923Part002_through25 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 84 26 = true := Projected.grow batch2923Part002_through24 batch2923Part002_window25
private theorem batch2923Part002_window26_piece880 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 880=true := by kernel_check_true
private theorem batch2923Part002_window26_piece881 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 881=true := by kernel_check_true
private theorem batch2923Part002_window26_piece882 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 882=true := by kernel_check_true
private theorem batch2923Part002_window26_piece883 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 883=true := by kernel_check_true
private theorem batch2923Part002_window26_piece884 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 884=true := by kernel_check_true
private theorem batch2923Part002_window26_piece885 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 885=true := by kernel_check_true
private theorem batch2923Part002_window26_piece886 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 886=true := by kernel_check_true
private theorem batch2923Part002_window26_piece887 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 887=true := by kernel_check_true
private theorem batch2923Part002_window26 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 110 = true :=
  (join_windows (step := 48) (j := 110) (join_windows (step := 24) (j := 220) (join_windows (step := 12) (j := 440) batch2923Part002_window26_piece880 batch2923Part002_window26_piece881) (join_windows (step := 12) (j := 441) batch2923Part002_window26_piece882 batch2923Part002_window26_piece883)) (join_windows (step := 24) (j := 221) (join_windows (step := 12) (j := 442) batch2923Part002_window26_piece884 batch2923Part002_window26_piece885) (join_windows (step := 12) (j := 443) batch2923Part002_window26_piece886 batch2923Part002_window26_piece887)))
private theorem batch2923Part002_through26 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 84 27 = true := Projected.grow batch2923Part002_through25 batch2923Part002_window26
private theorem batch2923Part002_window27_piece888 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 888=true := by kernel_check_true
private theorem batch2923Part002_window27_piece889 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 889=true := by kernel_check_true
private theorem batch2923Part002_window27_piece890 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 890=true := by kernel_check_true
private theorem batch2923Part002_window27_piece891 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 891=true := by kernel_check_true
private theorem batch2923Part002_window27_piece892 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 892=true := by kernel_check_true
private theorem batch2923Part002_window27_piece893 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 893=true := by kernel_check_true
private theorem batch2923Part002_window27_piece894 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 894=true := by kernel_check_true
private theorem batch2923Part002_window27_piece895 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 895=true := by kernel_check_true
private theorem batch2923Part002_window27 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 111 = true :=
  (join_windows (step := 48) (j := 111) (join_windows (step := 24) (j := 222) (join_windows (step := 12) (j := 444) batch2923Part002_window27_piece888 batch2923Part002_window27_piece889) (join_windows (step := 12) (j := 445) batch2923Part002_window27_piece890 batch2923Part002_window27_piece891)) (join_windows (step := 24) (j := 223) (join_windows (step := 12) (j := 446) batch2923Part002_window27_piece892 batch2923Part002_window27_piece893) (join_windows (step := 12) (j := 447) batch2923Part002_window27_piece894 batch2923Part002_window27_piece895)))
private theorem batch2923Part002_through27 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 84 28 = true := Projected.grow batch2923Part002_through26 batch2923Part002_window27
private theorem batch2923Part002_window28_piece896 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 896=true := by kernel_check_true
private theorem batch2923Part002_window28_piece897 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 897=true := by kernel_check_true
private theorem batch2923Part002_window28_piece898 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 898=true := by kernel_check_true
private theorem batch2923Part002_window28_piece899 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 899=true := by kernel_check_true
private theorem batch2923Part002_window28_piece900 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 900=true := by kernel_check_true
private theorem batch2923Part002_window28_piece901 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 901=true := by kernel_check_true
private theorem batch2923Part002_window28_piece902 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 902=true := by kernel_check_true
private theorem batch2923Part002_window28_piece903 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 903=true := by kernel_check_true
private theorem batch2923Part002_window28 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 112 = true :=
  (join_windows (step := 48) (j := 112) (join_windows (step := 24) (j := 224) (join_windows (step := 12) (j := 448) batch2923Part002_window28_piece896 batch2923Part002_window28_piece897) (join_windows (step := 12) (j := 449) batch2923Part002_window28_piece898 batch2923Part002_window28_piece899)) (join_windows (step := 24) (j := 225) (join_windows (step := 12) (j := 450) batch2923Part002_window28_piece900 batch2923Part002_window28_piece901) (join_windows (step := 12) (j := 451) batch2923Part002_window28_piece902 batch2923Part002_window28_piece903)))
private theorem batch2923Part002_through28 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 84 29 = true := Projected.grow batch2923Part002_through27 batch2923Part002_window28
private theorem batch2923Part002_window29_piece904 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 904=true := by kernel_check_true
private theorem batch2923Part002_window29_piece905 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 905=true := by kernel_check_true
private theorem batch2923Part002_window29_piece906 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 906=true := by kernel_check_true
private theorem batch2923Part002_window29_piece907 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 907=true := by kernel_check_true
private theorem batch2923Part002_window29_piece908 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 908=true := by kernel_check_true
private theorem batch2923Part002_window29_piece909 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 909=true := by kernel_check_true
private theorem batch2923Part002_window29_piece910 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 910=true := by kernel_check_true
private theorem batch2923Part002_window29_piece911 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 911=true := by kernel_check_true
private theorem batch2923Part002_window29 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 113 = true :=
  (join_windows (step := 48) (j := 113) (join_windows (step := 24) (j := 226) (join_windows (step := 12) (j := 452) batch2923Part002_window29_piece904 batch2923Part002_window29_piece905) (join_windows (step := 12) (j := 453) batch2923Part002_window29_piece906 batch2923Part002_window29_piece907)) (join_windows (step := 24) (j := 227) (join_windows (step := 12) (j := 454) batch2923Part002_window29_piece908 batch2923Part002_window29_piece909) (join_windows (step := 12) (j := 455) batch2923Part002_window29_piece910 batch2923Part002_window29_piece911)))
private theorem batch2923Part002_through29 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 84 30 = true := Projected.grow batch2923Part002_through28 batch2923Part002_window29
private theorem batch2923Part002_window30_piece912 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 912=true := by kernel_check_true
private theorem batch2923Part002_window30_piece913 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 913=true := by kernel_check_true
private theorem batch2923Part002_window30_piece914 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 914=true := by kernel_check_true
private theorem batch2923Part002_window30_piece915 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 915=true := by kernel_check_true
private theorem batch2923Part002_window30_piece916 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 916=true := by kernel_check_true
private theorem batch2923Part002_window30_piece917 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 917=true := by kernel_check_true
private theorem batch2923Part002_window30_piece918 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 918=true := by kernel_check_true
private theorem batch2923Part002_window30_piece919 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 919=true := by kernel_check_true
private theorem batch2923Part002_window30 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 114 = true :=
  (join_windows (step := 48) (j := 114) (join_windows (step := 24) (j := 228) (join_windows (step := 12) (j := 456) batch2923Part002_window30_piece912 batch2923Part002_window30_piece913) (join_windows (step := 12) (j := 457) batch2923Part002_window30_piece914 batch2923Part002_window30_piece915)) (join_windows (step := 24) (j := 229) (join_windows (step := 12) (j := 458) batch2923Part002_window30_piece916 batch2923Part002_window30_piece917) (join_windows (step := 12) (j := 459) batch2923Part002_window30_piece918 batch2923Part002_window30_piece919)))
private theorem batch2923Part002_through30 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 84 31 = true := Projected.grow batch2923Part002_through29 batch2923Part002_window30
private theorem batch2923Part002_window31_piece920 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 920=true := by kernel_check_true
private theorem batch2923Part002_window31_piece921 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 921=true := by kernel_check_true
private theorem batch2923Part002_window31_piece922 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 922=true := by kernel_check_true
private theorem batch2923Part002_window31_piece923 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 923=true := by kernel_check_true
private theorem batch2923Part002_window31_piece924 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 924=true := by kernel_check_true
private theorem batch2923Part002_window31_piece925 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 925=true := by kernel_check_true
private theorem batch2923Part002_window31_piece926 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 926=true := by kernel_check_true
private theorem batch2923Part002_window31_piece927 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 927=true := by kernel_check_true
private theorem batch2923Part002_window31 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 115 = true :=
  (join_windows (step := 48) (j := 115) (join_windows (step := 24) (j := 230) (join_windows (step := 12) (j := 460) batch2923Part002_window31_piece920 batch2923Part002_window31_piece921) (join_windows (step := 12) (j := 461) batch2923Part002_window31_piece922 batch2923Part002_window31_piece923)) (join_windows (step := 24) (j := 231) (join_windows (step := 12) (j := 462) batch2923Part002_window31_piece924 batch2923Part002_window31_piece925) (join_windows (step := 12) (j := 463) batch2923Part002_window31_piece926 batch2923Part002_window31_piece927)))
private theorem batch2923Part002_through31 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 84 32 = true := Projected.grow batch2923Part002_through30 batch2923Part002_window31
private theorem batch2923Part002_window32_piece928 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 928=true := by kernel_check_true
private theorem batch2923Part002_window32_piece929 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 929=true := by kernel_check_true
private theorem batch2923Part002_window32_piece930 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 930=true := by kernel_check_true
private theorem batch2923Part002_window32_piece931 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 931=true := by kernel_check_true
private theorem batch2923Part002_window32_piece932 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 932=true := by kernel_check_true
private theorem batch2923Part002_window32_piece933 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 933=true := by kernel_check_true
private theorem batch2923Part002_window32_piece934 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 934=true := by kernel_check_true
private theorem batch2923Part002_window32_piece935 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 935=true := by kernel_check_true
private theorem batch2923Part002_window32 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 116 = true :=
  (join_windows (step := 48) (j := 116) (join_windows (step := 24) (j := 232) (join_windows (step := 12) (j := 464) batch2923Part002_window32_piece928 batch2923Part002_window32_piece929) (join_windows (step := 12) (j := 465) batch2923Part002_window32_piece930 batch2923Part002_window32_piece931)) (join_windows (step := 24) (j := 233) (join_windows (step := 12) (j := 466) batch2923Part002_window32_piece932 batch2923Part002_window32_piece933) (join_windows (step := 12) (j := 467) batch2923Part002_window32_piece934 batch2923Part002_window32_piece935)))
private theorem batch2923Part002_through32 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 84 33 = true := Projected.grow batch2923Part002_through31 batch2923Part002_window32
private theorem batch2923Part002_window33_piece936 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 936=true := by kernel_check_true
private theorem batch2923Part002_window33_piece937 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 937=true := by kernel_check_true
private theorem batch2923Part002_window33_piece938 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 938=true := by kernel_check_true
private theorem batch2923Part002_window33_piece939 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 939=true := by kernel_check_true
private theorem batch2923Part002_window33_piece940 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 940=true := by kernel_check_true
private theorem batch2923Part002_window33_piece941 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 941=true := by kernel_check_true
private theorem batch2923Part002_window33_piece942 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 942=true := by kernel_check_true
private theorem batch2923Part002_window33_piece943 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 943=true := by kernel_check_true
private theorem batch2923Part002_window33 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 117 = true :=
  (join_windows (step := 48) (j := 117) (join_windows (step := 24) (j := 234) (join_windows (step := 12) (j := 468) batch2923Part002_window33_piece936 batch2923Part002_window33_piece937) (join_windows (step := 12) (j := 469) batch2923Part002_window33_piece938 batch2923Part002_window33_piece939)) (join_windows (step := 24) (j := 235) (join_windows (step := 12) (j := 470) batch2923Part002_window33_piece940 batch2923Part002_window33_piece941) (join_windows (step := 12) (j := 471) batch2923Part002_window33_piece942 batch2923Part002_window33_piece943)))
private theorem batch2923Part002_through33 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 84 34 = true := Projected.grow batch2923Part002_through32 batch2923Part002_window33
private theorem batch2923Part002_window34_piece944 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 944=true := by kernel_check_true
private theorem batch2923Part002_window34_piece945 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 945=true := by kernel_check_true
private theorem batch2923Part002_window34_piece946 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 946=true := by kernel_check_true
private theorem batch2923Part002_window34_piece947 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 947=true := by kernel_check_true
private theorem batch2923Part002_window34_piece948 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 948=true := by kernel_check_true
private theorem batch2923Part002_window34_piece949 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 949=true := by kernel_check_true
private theorem batch2923Part002_window34_piece950 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 950=true := by kernel_check_true
private theorem batch2923Part002_window34_piece951 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 951=true := by kernel_check_true
private theorem batch2923Part002_window34 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 118 = true :=
  (join_windows (step := 48) (j := 118) (join_windows (step := 24) (j := 236) (join_windows (step := 12) (j := 472) batch2923Part002_window34_piece944 batch2923Part002_window34_piece945) (join_windows (step := 12) (j := 473) batch2923Part002_window34_piece946 batch2923Part002_window34_piece947)) (join_windows (step := 24) (j := 237) (join_windows (step := 12) (j := 474) batch2923Part002_window34_piece948 batch2923Part002_window34_piece949) (join_windows (step := 12) (j := 475) batch2923Part002_window34_piece950 batch2923Part002_window34_piece951)))
private theorem batch2923Part002_through34 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 84 35 = true := Projected.grow batch2923Part002_through33 batch2923Part002_window34
private theorem batch2923Part002_window35_piece952 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 952=true := by kernel_check_true
private theorem batch2923Part002_window35_piece953 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 953=true := by kernel_check_true
private theorem batch2923Part002_window35_piece954 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 954=true := by kernel_check_true
private theorem batch2923Part002_window35_piece955 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 955=true := by kernel_check_true
private theorem batch2923Part002_window35_piece956 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 956=true := by kernel_check_true
private theorem batch2923Part002_window35_piece957 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 957=true := by kernel_check_true
private theorem batch2923Part002_window35_piece958 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 958=true := by kernel_check_true
private theorem batch2923Part002_window35_piece959 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 959=true := by kernel_check_true
private theorem batch2923Part002_window35 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 119 = true :=
  (join_windows (step := 48) (j := 119) (join_windows (step := 24) (j := 238) (join_windows (step := 12) (j := 476) batch2923Part002_window35_piece952 batch2923Part002_window35_piece953) (join_windows (step := 12) (j := 477) batch2923Part002_window35_piece954 batch2923Part002_window35_piece955)) (join_windows (step := 24) (j := 239) (join_windows (step := 12) (j := 478) batch2923Part002_window35_piece956 batch2923Part002_window35_piece957) (join_windows (step := 12) (j := 479) batch2923Part002_window35_piece958 batch2923Part002_window35_piece959)))
private theorem batch2923Part002_through35 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 84 36 = true := Projected.grow batch2923Part002_through34 batch2923Part002_window35
private theorem batch2923Part002_window36_piece960 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 960=true := by kernel_check_true
private theorem batch2923Part002_window36_piece961 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 961=true := by kernel_check_true
private theorem batch2923Part002_window36_piece962 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 962=true := by kernel_check_true
private theorem batch2923Part002_window36_piece963 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 963=true := by kernel_check_true
private theorem batch2923Part002_window36_piece964 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 964=true := by kernel_check_true
private theorem batch2923Part002_window36_piece965 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 965=true := by kernel_check_true
private theorem batch2923Part002_window36_piece966 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 966=true := by kernel_check_true
private theorem batch2923Part002_window36_piece967 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 967=true := by kernel_check_true
private theorem batch2923Part002_window36 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 120 = true :=
  (join_windows (step := 48) (j := 120) (join_windows (step := 24) (j := 240) (join_windows (step := 12) (j := 480) batch2923Part002_window36_piece960 batch2923Part002_window36_piece961) (join_windows (step := 12) (j := 481) batch2923Part002_window36_piece962 batch2923Part002_window36_piece963)) (join_windows (step := 24) (j := 241) (join_windows (step := 12) (j := 482) batch2923Part002_window36_piece964 batch2923Part002_window36_piece965) (join_windows (step := 12) (j := 483) batch2923Part002_window36_piece966 batch2923Part002_window36_piece967)))
private theorem batch2923Part002_through36 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 84 37 = true := Projected.grow batch2923Part002_through35 batch2923Part002_window36
private theorem batch2923Part002_window37_piece968 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 968=true := by kernel_check_true
private theorem batch2923Part002_window37_piece969 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 969=true := by kernel_check_true
private theorem batch2923Part002_window37_piece970 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 970=true := by kernel_check_true
private theorem batch2923Part002_window37_piece971 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 971=true := by kernel_check_true
private theorem batch2923Part002_window37_piece972 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 972=true := by kernel_check_true
private theorem batch2923Part002_window37_piece973 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 973=true := by kernel_check_true
private theorem batch2923Part002_window37_piece974 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 974=true := by kernel_check_true
private theorem batch2923Part002_window37_piece975 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 975=true := by kernel_check_true
private theorem batch2923Part002_window37 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 121 = true :=
  (join_windows (step := 48) (j := 121) (join_windows (step := 24) (j := 242) (join_windows (step := 12) (j := 484) batch2923Part002_window37_piece968 batch2923Part002_window37_piece969) (join_windows (step := 12) (j := 485) batch2923Part002_window37_piece970 batch2923Part002_window37_piece971)) (join_windows (step := 24) (j := 243) (join_windows (step := 12) (j := 486) batch2923Part002_window37_piece972 batch2923Part002_window37_piece973) (join_windows (step := 12) (j := 487) batch2923Part002_window37_piece974 batch2923Part002_window37_piece975)))
private theorem batch2923Part002_through37 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 84 38 = true := Projected.grow batch2923Part002_through36 batch2923Part002_window37
private theorem batch2923Part002_window38_piece976 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 976=true := by kernel_check_true
private theorem batch2923Part002_window38_piece977 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 977=true := by kernel_check_true
private theorem batch2923Part002_window38_piece978 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 978=true := by kernel_check_true
private theorem batch2923Part002_window38_piece979 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 979=true := by kernel_check_true
private theorem batch2923Part002_window38_piece980 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 980=true := by kernel_check_true
private theorem batch2923Part002_window38_piece981 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 981=true := by kernel_check_true
private theorem batch2923Part002_window38_piece982 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 982=true := by kernel_check_true
private theorem batch2923Part002_window38_piece983 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 983=true := by kernel_check_true
private theorem batch2923Part002_window38 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 122 = true :=
  (join_windows (step := 48) (j := 122) (join_windows (step := 24) (j := 244) (join_windows (step := 12) (j := 488) batch2923Part002_window38_piece976 batch2923Part002_window38_piece977) (join_windows (step := 12) (j := 489) batch2923Part002_window38_piece978 batch2923Part002_window38_piece979)) (join_windows (step := 24) (j := 245) (join_windows (step := 12) (j := 490) batch2923Part002_window38_piece980 batch2923Part002_window38_piece981) (join_windows (step := 12) (j := 491) batch2923Part002_window38_piece982 batch2923Part002_window38_piece983)))
private theorem batch2923Part002_through38 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 84 39 = true := Projected.grow batch2923Part002_through37 batch2923Part002_window38
private theorem batch2923Part002_window39_piece984 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 984=true := by kernel_check_true
private theorem batch2923Part002_window39_piece985 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 985=true := by kernel_check_true
private theorem batch2923Part002_window39_piece986 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 986=true := by kernel_check_true
private theorem batch2923Part002_window39_piece987 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 987=true := by kernel_check_true
private theorem batch2923Part002_window39_piece988 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 988=true := by kernel_check_true
private theorem batch2923Part002_window39_piece989 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 989=true := by kernel_check_true
private theorem batch2923Part002_window39_piece990 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 990=true := by kernel_check_true
private theorem batch2923Part002_window39_piece991 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 991=true := by kernel_check_true
private theorem batch2923Part002_window39 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 123 = true :=
  (join_windows (step := 48) (j := 123) (join_windows (step := 24) (j := 246) (join_windows (step := 12) (j := 492) batch2923Part002_window39_piece984 batch2923Part002_window39_piece985) (join_windows (step := 12) (j := 493) batch2923Part002_window39_piece986 batch2923Part002_window39_piece987)) (join_windows (step := 24) (j := 247) (join_windows (step := 12) (j := 494) batch2923Part002_window39_piece988 batch2923Part002_window39_piece989) (join_windows (step := 12) (j := 495) batch2923Part002_window39_piece990 batch2923Part002_window39_piece991)))
private theorem batch2923Part002_through39 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 84 40 = true := Projected.grow batch2923Part002_through38 batch2923Part002_window39
private theorem batch2923Part002_window40_piece992 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 992=true := by kernel_check_true
private theorem batch2923Part002_window40_piece993 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 993=true := by kernel_check_true
private theorem batch2923Part002_window40_piece994 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 994=true := by kernel_check_true
private theorem batch2923Part002_window40_piece995 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 995=true := by kernel_check_true
private theorem batch2923Part002_window40_piece996 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 996=true := by kernel_check_true
private theorem batch2923Part002_window40_piece997 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 997=true := by kernel_check_true
private theorem batch2923Part002_window40_piece998 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 998=true := by kernel_check_true
private theorem batch2923Part002_window40_piece999 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 999=true := by kernel_check_true
private theorem batch2923Part002_window40 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 124 = true :=
  (join_windows (step := 48) (j := 124) (join_windows (step := 24) (j := 248) (join_windows (step := 12) (j := 496) batch2923Part002_window40_piece992 batch2923Part002_window40_piece993) (join_windows (step := 12) (j := 497) batch2923Part002_window40_piece994 batch2923Part002_window40_piece995)) (join_windows (step := 24) (j := 249) (join_windows (step := 12) (j := 498) batch2923Part002_window40_piece996 batch2923Part002_window40_piece997) (join_windows (step := 12) (j := 499) batch2923Part002_window40_piece998 batch2923Part002_window40_piece999)))
private theorem batch2923Part002_through40 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 84 41 = true := Projected.grow batch2923Part002_through39 batch2923Part002_window40
private theorem batch2923Part002_window41_piece1000 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1000=true := by kernel_check_true
private theorem batch2923Part002_window41_piece1001 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1001=true := by kernel_check_true
private theorem batch2923Part002_window41_piece1002 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1002=true := by kernel_check_true
private theorem batch2923Part002_window41_piece1003 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1003=true := by kernel_check_true
private theorem batch2923Part002_window41_piece1004 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1004=true := by kernel_check_true
private theorem batch2923Part002_window41_piece1005 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1005=true := by kernel_check_true
private theorem batch2923Part002_window41_piece1006 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1006=true := by kernel_check_true
private theorem batch2923Part002_window41_piece1007 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1007=true := by kernel_check_true
private theorem batch2923Part002_window41 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 125 = true :=
  (join_windows (step := 48) (j := 125) (join_windows (step := 24) (j := 250) (join_windows (step := 12) (j := 500) batch2923Part002_window41_piece1000 batch2923Part002_window41_piece1001) (join_windows (step := 12) (j := 501) batch2923Part002_window41_piece1002 batch2923Part002_window41_piece1003)) (join_windows (step := 24) (j := 251) (join_windows (step := 12) (j := 502) batch2923Part002_window41_piece1004 batch2923Part002_window41_piece1005) (join_windows (step := 12) (j := 503) batch2923Part002_window41_piece1006 batch2923Part002_window41_piece1007)))
private theorem batch2923Part002_through41 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 84 42 = true := Projected.grow batch2923Part002_through40 batch2923Part002_window41
theorem batch2923Part002 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 84 42 = true := batch2923Part002_through41

end Levine.BookPair.IntegerChecks
