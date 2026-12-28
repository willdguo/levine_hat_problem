import Levine.BookPairClassNumbers.Part056
import Levine.BookPairPriceData.Part056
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


private theorem batch2922Part004_initial : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 168 0 = true := rfl
private theorem batch2922Part004_window0_piece672 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 672=true := by kernel_check_true
private theorem batch2922Part004_window0_piece673 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 673=true := by kernel_check_true
private theorem batch2922Part004_window0_piece674 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 674=true := by kernel_check_true
private theorem batch2922Part004_window0_piece675 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 675=true := by kernel_check_true
private theorem batch2922Part004_window0 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 168 = true :=
  (join_windows (step := 48) (j := 168) (join_windows (step := 24) (j := 336) batch2922Part004_window0_piece672 batch2922Part004_window0_piece673) (join_windows (step := 24) (j := 337) batch2922Part004_window0_piece674 batch2922Part004_window0_piece675))
private theorem batch2922Part004_through0 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 168 1 = true := Projected.grow batch2922Part004_initial batch2922Part004_window0
private theorem batch2922Part004_window1_piece676 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 676=true := by kernel_check_true
private theorem batch2922Part004_window1_piece677 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 677=true := by kernel_check_true
private theorem batch2922Part004_window1_piece678 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 678=true := by kernel_check_true
private theorem batch2922Part004_window1_piece679 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 679=true := by kernel_check_true
private theorem batch2922Part004_window1 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 169 = true :=
  (join_windows (step := 48) (j := 169) (join_windows (step := 24) (j := 338) batch2922Part004_window1_piece676 batch2922Part004_window1_piece677) (join_windows (step := 24) (j := 339) batch2922Part004_window1_piece678 batch2922Part004_window1_piece679))
private theorem batch2922Part004_through1 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 168 2 = true := Projected.grow batch2922Part004_through0 batch2922Part004_window1
private theorem batch2922Part004_window2_piece680 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 680=true := by kernel_check_true
private theorem batch2922Part004_window2_piece681 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 681=true := by kernel_check_true
private theorem batch2922Part004_window2_piece682 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 682=true := by kernel_check_true
private theorem batch2922Part004_window2_piece683 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 683=true := by kernel_check_true
private theorem batch2922Part004_window2 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 170 = true :=
  (join_windows (step := 48) (j := 170) (join_windows (step := 24) (j := 340) batch2922Part004_window2_piece680 batch2922Part004_window2_piece681) (join_windows (step := 24) (j := 341) batch2922Part004_window2_piece682 batch2922Part004_window2_piece683))
private theorem batch2922Part004_through2 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 168 3 = true := Projected.grow batch2922Part004_through1 batch2922Part004_window2
private theorem batch2922Part004_window3_piece684 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 684=true := by kernel_check_true
private theorem batch2922Part004_window3_piece685 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 685=true := by kernel_check_true
private theorem batch2922Part004_window3_piece686 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 686=true := by kernel_check_true
private theorem batch2922Part004_window3_piece687 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 687=true := by kernel_check_true
private theorem batch2922Part004_window3 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 171 = true :=
  (join_windows (step := 48) (j := 171) (join_windows (step := 24) (j := 342) batch2922Part004_window3_piece684 batch2922Part004_window3_piece685) (join_windows (step := 24) (j := 343) batch2922Part004_window3_piece686 batch2922Part004_window3_piece687))
private theorem batch2922Part004_through3 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 168 4 = true := Projected.grow batch2922Part004_through2 batch2922Part004_window3
private theorem batch2922Part004_window4_piece688 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 688=true := by kernel_check_true
private theorem batch2922Part004_window4_piece689 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 689=true := by kernel_check_true
private theorem batch2922Part004_window4_piece690 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 690=true := by kernel_check_true
private theorem batch2922Part004_window4_piece691 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 691=true := by kernel_check_true
private theorem batch2922Part004_window4 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 172 = true :=
  (join_windows (step := 48) (j := 172) (join_windows (step := 24) (j := 344) batch2922Part004_window4_piece688 batch2922Part004_window4_piece689) (join_windows (step := 24) (j := 345) batch2922Part004_window4_piece690 batch2922Part004_window4_piece691))
private theorem batch2922Part004_through4 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 168 5 = true := Projected.grow batch2922Part004_through3 batch2922Part004_window4
private theorem batch2922Part004_window5_piece692 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 692=true := by kernel_check_true
private theorem batch2922Part004_window5_piece693 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 693=true := by kernel_check_true
private theorem batch2922Part004_window5_piece694 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 694=true := by kernel_check_true
private theorem batch2922Part004_window5_piece695 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 695=true := by kernel_check_true
private theorem batch2922Part004_window5 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 173 = true :=
  (join_windows (step := 48) (j := 173) (join_windows (step := 24) (j := 346) batch2922Part004_window5_piece692 batch2922Part004_window5_piece693) (join_windows (step := 24) (j := 347) batch2922Part004_window5_piece694 batch2922Part004_window5_piece695))
private theorem batch2922Part004_through5 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 168 6 = true := Projected.grow batch2922Part004_through4 batch2922Part004_window5
private theorem batch2922Part004_window6_piece696 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 696=true := by kernel_check_true
private theorem batch2922Part004_window6_piece697 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 697=true := by kernel_check_true
private theorem batch2922Part004_window6_piece698 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 698=true := by kernel_check_true
private theorem batch2922Part004_window6_piece699 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 699=true := by kernel_check_true
private theorem batch2922Part004_window6 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 174 = true :=
  (join_windows (step := 48) (j := 174) (join_windows (step := 24) (j := 348) batch2922Part004_window6_piece696 batch2922Part004_window6_piece697) (join_windows (step := 24) (j := 349) batch2922Part004_window6_piece698 batch2922Part004_window6_piece699))
private theorem batch2922Part004_through6 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 168 7 = true := Projected.grow batch2922Part004_through5 batch2922Part004_window6
private theorem batch2922Part004_window7_piece700 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 700=true := by kernel_check_true
private theorem batch2922Part004_window7_piece701 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 701=true := by kernel_check_true
private theorem batch2922Part004_window7_piece702 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 702=true := by kernel_check_true
private theorem batch2922Part004_window7_piece703 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 703=true := by kernel_check_true
private theorem batch2922Part004_window7 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 175 = true :=
  (join_windows (step := 48) (j := 175) (join_windows (step := 24) (j := 350) batch2922Part004_window7_piece700 batch2922Part004_window7_piece701) (join_windows (step := 24) (j := 351) batch2922Part004_window7_piece702 batch2922Part004_window7_piece703))
private theorem batch2922Part004_through7 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 168 8 = true := Projected.grow batch2922Part004_through6 batch2922Part004_window7
private theorem batch2922Part004_window8_piece704 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 704=true := by kernel_check_true
private theorem batch2922Part004_window8_piece705 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 705=true := by kernel_check_true
private theorem batch2922Part004_window8_piece706 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 706=true := by kernel_check_true
private theorem batch2922Part004_window8_piece707 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 707=true := by kernel_check_true
private theorem batch2922Part004_window8 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 176 = true :=
  (join_windows (step := 48) (j := 176) (join_windows (step := 24) (j := 352) batch2922Part004_window8_piece704 batch2922Part004_window8_piece705) (join_windows (step := 24) (j := 353) batch2922Part004_window8_piece706 batch2922Part004_window8_piece707))
private theorem batch2922Part004_through8 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 168 9 = true := Projected.grow batch2922Part004_through7 batch2922Part004_window8
private theorem batch2922Part004_window9_piece708 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 708=true := by kernel_check_true
private theorem batch2922Part004_window9_piece709 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 709=true := by kernel_check_true
private theorem batch2922Part004_window9_piece710 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 710=true := by kernel_check_true
private theorem batch2922Part004_window9_piece711 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 711=true := by kernel_check_true
private theorem batch2922Part004_window9 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 177 = true :=
  (join_windows (step := 48) (j := 177) (join_windows (step := 24) (j := 354) batch2922Part004_window9_piece708 batch2922Part004_window9_piece709) (join_windows (step := 24) (j := 355) batch2922Part004_window9_piece710 batch2922Part004_window9_piece711))
private theorem batch2922Part004_through9 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 168 10 = true := Projected.grow batch2922Part004_through8 batch2922Part004_window9
private theorem batch2922Part004_window10_piece712 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 712=true := by kernel_check_true
private theorem batch2922Part004_window10_piece713 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 713=true := by kernel_check_true
private theorem batch2922Part004_window10_piece714 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 714=true := by kernel_check_true
private theorem batch2922Part004_window10_piece715 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 715=true := by kernel_check_true
private theorem batch2922Part004_window10 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 178 = true :=
  (join_windows (step := 48) (j := 178) (join_windows (step := 24) (j := 356) batch2922Part004_window10_piece712 batch2922Part004_window10_piece713) (join_windows (step := 24) (j := 357) batch2922Part004_window10_piece714 batch2922Part004_window10_piece715))
private theorem batch2922Part004_through10 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 168 11 = true := Projected.grow batch2922Part004_through9 batch2922Part004_window10
private theorem batch2922Part004_window11_piece716 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 716=true := by kernel_check_true
private theorem batch2922Part004_window11_piece717 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 717=true := by kernel_check_true
private theorem batch2922Part004_window11_piece718 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 718=true := by kernel_check_true
private theorem batch2922Part004_window11_piece719 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 719=true := by kernel_check_true
private theorem batch2922Part004_window11 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 179 = true :=
  (join_windows (step := 48) (j := 179) (join_windows (step := 24) (j := 358) batch2922Part004_window11_piece716 batch2922Part004_window11_piece717) (join_windows (step := 24) (j := 359) batch2922Part004_window11_piece718 batch2922Part004_window11_piece719))
private theorem batch2922Part004_through11 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 168 12 = true := Projected.grow batch2922Part004_through10 batch2922Part004_window11
private theorem batch2922Part004_window12_piece720 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 720=true := by kernel_check_true
private theorem batch2922Part004_window12_piece721 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 721=true := by kernel_check_true
private theorem batch2922Part004_window12_piece722 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 722=true := by kernel_check_true
private theorem batch2922Part004_window12_piece723 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 723=true := by kernel_check_true
private theorem batch2922Part004_window12 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 180 = true :=
  (join_windows (step := 48) (j := 180) (join_windows (step := 24) (j := 360) batch2922Part004_window12_piece720 batch2922Part004_window12_piece721) (join_windows (step := 24) (j := 361) batch2922Part004_window12_piece722 batch2922Part004_window12_piece723))
private theorem batch2922Part004_through12 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 168 13 = true := Projected.grow batch2922Part004_through11 batch2922Part004_window12
private theorem batch2922Part004_window13_piece724 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 724=true := by kernel_check_true
private theorem batch2922Part004_window13_piece725 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 725=true := by kernel_check_true
private theorem batch2922Part004_window13_piece726 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 726=true := by kernel_check_true
private theorem batch2922Part004_window13_piece727 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 727=true := by kernel_check_true
private theorem batch2922Part004_window13 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 181 = true :=
  (join_windows (step := 48) (j := 181) (join_windows (step := 24) (j := 362) batch2922Part004_window13_piece724 batch2922Part004_window13_piece725) (join_windows (step := 24) (j := 363) batch2922Part004_window13_piece726 batch2922Part004_window13_piece727))
private theorem batch2922Part004_through13 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 168 14 = true := Projected.grow batch2922Part004_through12 batch2922Part004_window13
private theorem batch2922Part004_window14_piece728 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 728=true := by kernel_check_true
private theorem batch2922Part004_window14_piece729 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 729=true := by kernel_check_true
private theorem batch2922Part004_window14_piece730 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 730=true := by kernel_check_true
private theorem batch2922Part004_window14_piece731 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 731=true := by kernel_check_true
private theorem batch2922Part004_window14 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 182 = true :=
  (join_windows (step := 48) (j := 182) (join_windows (step := 24) (j := 364) batch2922Part004_window14_piece728 batch2922Part004_window14_piece729) (join_windows (step := 24) (j := 365) batch2922Part004_window14_piece730 batch2922Part004_window14_piece731))
private theorem batch2922Part004_through14 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 168 15 = true := Projected.grow batch2922Part004_through13 batch2922Part004_window14
private theorem batch2922Part004_window15_piece732 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 732=true := by kernel_check_true
private theorem batch2922Part004_window15_piece733 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 733=true := by kernel_check_true
private theorem batch2922Part004_window15_piece734 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 734=true := by kernel_check_true
private theorem batch2922Part004_window15_piece735 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 735=true := by kernel_check_true
private theorem batch2922Part004_window15 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 183 = true :=
  (join_windows (step := 48) (j := 183) (join_windows (step := 24) (j := 366) batch2922Part004_window15_piece732 batch2922Part004_window15_piece733) (join_windows (step := 24) (j := 367) batch2922Part004_window15_piece734 batch2922Part004_window15_piece735))
private theorem batch2922Part004_through15 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 168 16 = true := Projected.grow batch2922Part004_through14 batch2922Part004_window15
private theorem batch2922Part004_window16_piece736 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 736=true := by kernel_check_true
private theorem batch2922Part004_window16_piece737 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 737=true := by kernel_check_true
private theorem batch2922Part004_window16_piece738 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 738=true := by kernel_check_true
private theorem batch2922Part004_window16_piece739 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 739=true := by kernel_check_true
private theorem batch2922Part004_window16 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 184 = true :=
  (join_windows (step := 48) (j := 184) (join_windows (step := 24) (j := 368) batch2922Part004_window16_piece736 batch2922Part004_window16_piece737) (join_windows (step := 24) (j := 369) batch2922Part004_window16_piece738 batch2922Part004_window16_piece739))
private theorem batch2922Part004_through16 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 168 17 = true := Projected.grow batch2922Part004_through15 batch2922Part004_window16
private theorem batch2922Part004_window17_piece740 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 740=true := by kernel_check_true
private theorem batch2922Part004_window17_piece741 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 741=true := by kernel_check_true
private theorem batch2922Part004_window17_piece742 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 742=true := by kernel_check_true
private theorem batch2922Part004_window17_piece743 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 743=true := by kernel_check_true
private theorem batch2922Part004_window17 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 185 = true :=
  (join_windows (step := 48) (j := 185) (join_windows (step := 24) (j := 370) batch2922Part004_window17_piece740 batch2922Part004_window17_piece741) (join_windows (step := 24) (j := 371) batch2922Part004_window17_piece742 batch2922Part004_window17_piece743))
private theorem batch2922Part004_through17 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 168 18 = true := Projected.grow batch2922Part004_through16 batch2922Part004_window17
private theorem batch2922Part004_window18_piece744 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 744=true := by kernel_check_true
private theorem batch2922Part004_window18_piece745 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 745=true := by kernel_check_true
private theorem batch2922Part004_window18_piece746 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 746=true := by kernel_check_true
private theorem batch2922Part004_window18_piece747 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 747=true := by kernel_check_true
private theorem batch2922Part004_window18 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 186 = true :=
  (join_windows (step := 48) (j := 186) (join_windows (step := 24) (j := 372) batch2922Part004_window18_piece744 batch2922Part004_window18_piece745) (join_windows (step := 24) (j := 373) batch2922Part004_window18_piece746 batch2922Part004_window18_piece747))
private theorem batch2922Part004_through18 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 168 19 = true := Projected.grow batch2922Part004_through17 batch2922Part004_window18
private theorem batch2922Part004_window19_piece748 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 748=true := by kernel_check_true
private theorem batch2922Part004_window19_piece749 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 749=true := by kernel_check_true
private theorem batch2922Part004_window19_piece750 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 750=true := by kernel_check_true
private theorem batch2922Part004_window19_piece751 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 751=true := by kernel_check_true
private theorem batch2922Part004_window19 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 187 = true :=
  (join_windows (step := 48) (j := 187) (join_windows (step := 24) (j := 374) batch2922Part004_window19_piece748 batch2922Part004_window19_piece749) (join_windows (step := 24) (j := 375) batch2922Part004_window19_piece750 batch2922Part004_window19_piece751))
private theorem batch2922Part004_through19 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 168 20 = true := Projected.grow batch2922Part004_through18 batch2922Part004_window19
private theorem batch2922Part004_window20_piece752 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 752=true := by kernel_check_true
private theorem batch2922Part004_window20_piece753 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 753=true := by kernel_check_true
private theorem batch2922Part004_window20_piece754 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 754=true := by kernel_check_true
private theorem batch2922Part004_window20_piece755 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 755=true := by kernel_check_true
private theorem batch2922Part004_window20 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 188 = true :=
  (join_windows (step := 48) (j := 188) (join_windows (step := 24) (j := 376) batch2922Part004_window20_piece752 batch2922Part004_window20_piece753) (join_windows (step := 24) (j := 377) batch2922Part004_window20_piece754 batch2922Part004_window20_piece755))
private theorem batch2922Part004_through20 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 168 21 = true := Projected.grow batch2922Part004_through19 batch2922Part004_window20
private theorem batch2922Part004_window21_piece756 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 756=true := by kernel_check_true
private theorem batch2922Part004_window21_piece757 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 757=true := by kernel_check_true
private theorem batch2922Part004_window21_piece758 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 758=true := by kernel_check_true
private theorem batch2922Part004_window21_piece759 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 759=true := by kernel_check_true
private theorem batch2922Part004_window21 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 189 = true :=
  (join_windows (step := 48) (j := 189) (join_windows (step := 24) (j := 378) batch2922Part004_window21_piece756 batch2922Part004_window21_piece757) (join_windows (step := 24) (j := 379) batch2922Part004_window21_piece758 batch2922Part004_window21_piece759))
private theorem batch2922Part004_through21 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 168 22 = true := Projected.grow batch2922Part004_through20 batch2922Part004_window21
private theorem batch2922Part004_window22_piece760 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 760=true := by kernel_check_true
private theorem batch2922Part004_window22_piece761 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 761=true := by kernel_check_true
private theorem batch2922Part004_window22_piece762 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 762=true := by kernel_check_true
private theorem batch2922Part004_window22_piece763 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 763=true := by kernel_check_true
private theorem batch2922Part004_window22 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 190 = true :=
  (join_windows (step := 48) (j := 190) (join_windows (step := 24) (j := 380) batch2922Part004_window22_piece760 batch2922Part004_window22_piece761) (join_windows (step := 24) (j := 381) batch2922Part004_window22_piece762 batch2922Part004_window22_piece763))
private theorem batch2922Part004_through22 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 168 23 = true := Projected.grow batch2922Part004_through21 batch2922Part004_window22
private theorem batch2922Part004_window23_piece764 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 764=true := by kernel_check_true
private theorem batch2922Part004_window23_piece765 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 765=true := by kernel_check_true
private theorem batch2922Part004_window23_piece766 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 766=true := by kernel_check_true
private theorem batch2922Part004_window23_piece767 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 767=true := by kernel_check_true
private theorem batch2922Part004_window23 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 191 = true :=
  (join_windows (step := 48) (j := 191) (join_windows (step := 24) (j := 382) batch2922Part004_window23_piece764 batch2922Part004_window23_piece765) (join_windows (step := 24) (j := 383) batch2922Part004_window23_piece766 batch2922Part004_window23_piece767))
private theorem batch2922Part004_through23 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 168 24 = true := Projected.grow batch2922Part004_through22 batch2922Part004_window23
private theorem batch2922Part004_window24_piece768 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 768=true := by kernel_check_true
private theorem batch2922Part004_window24_piece769 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 769=true := by kernel_check_true
private theorem batch2922Part004_window24_piece770 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 770=true := by kernel_check_true
private theorem batch2922Part004_window24_piece771 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 771=true := by kernel_check_true
private theorem batch2922Part004_window24 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 192 = true :=
  (join_windows (step := 48) (j := 192) (join_windows (step := 24) (j := 384) batch2922Part004_window24_piece768 batch2922Part004_window24_piece769) (join_windows (step := 24) (j := 385) batch2922Part004_window24_piece770 batch2922Part004_window24_piece771))
private theorem batch2922Part004_through24 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 168 25 = true := Projected.grow batch2922Part004_through23 batch2922Part004_window24
private theorem batch2922Part004_window25_piece772 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 772=true := by kernel_check_true
private theorem batch2922Part004_window25_piece773 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 773=true := by kernel_check_true
private theorem batch2922Part004_window25_piece774 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 774=true := by kernel_check_true
private theorem batch2922Part004_window25_piece775 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 775=true := by kernel_check_true
private theorem batch2922Part004_window25 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 193 = true :=
  (join_windows (step := 48) (j := 193) (join_windows (step := 24) (j := 386) batch2922Part004_window25_piece772 batch2922Part004_window25_piece773) (join_windows (step := 24) (j := 387) batch2922Part004_window25_piece774 batch2922Part004_window25_piece775))
private theorem batch2922Part004_through25 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 168 26 = true := Projected.grow batch2922Part004_through24 batch2922Part004_window25
private theorem batch2922Part004_window26_piece776 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 776=true := by kernel_check_true
private theorem batch2922Part004_window26_piece777 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 777=true := by kernel_check_true
private theorem batch2922Part004_window26_piece778 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 778=true := by kernel_check_true
private theorem batch2922Part004_window26_piece779 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 779=true := by kernel_check_true
private theorem batch2922Part004_window26 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 194 = true :=
  (join_windows (step := 48) (j := 194) (join_windows (step := 24) (j := 388) batch2922Part004_window26_piece776 batch2922Part004_window26_piece777) (join_windows (step := 24) (j := 389) batch2922Part004_window26_piece778 batch2922Part004_window26_piece779))
private theorem batch2922Part004_through26 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 168 27 = true := Projected.grow batch2922Part004_through25 batch2922Part004_window26
private theorem batch2922Part004_window27_piece780 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 780=true := by kernel_check_true
private theorem batch2922Part004_window27_piece781 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 781=true := by kernel_check_true
private theorem batch2922Part004_window27_piece782 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 782=true := by kernel_check_true
private theorem batch2922Part004_window27_piece783 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 783=true := by kernel_check_true
private theorem batch2922Part004_window27 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 195 = true :=
  (join_windows (step := 48) (j := 195) (join_windows (step := 24) (j := 390) batch2922Part004_window27_piece780 batch2922Part004_window27_piece781) (join_windows (step := 24) (j := 391) batch2922Part004_window27_piece782 batch2922Part004_window27_piece783))
private theorem batch2922Part004_through27 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 168 28 = true := Projected.grow batch2922Part004_through26 batch2922Part004_window27
private theorem batch2922Part004_window28_piece784 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 784=true := by kernel_check_true
private theorem batch2922Part004_window28_piece785 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 785=true := by kernel_check_true
private theorem batch2922Part004_window28_piece786 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 786=true := by kernel_check_true
private theorem batch2922Part004_window28_piece787 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 787=true := by kernel_check_true
private theorem batch2922Part004_window28 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 196 = true :=
  (join_windows (step := 48) (j := 196) (join_windows (step := 24) (j := 392) batch2922Part004_window28_piece784 batch2922Part004_window28_piece785) (join_windows (step := 24) (j := 393) batch2922Part004_window28_piece786 batch2922Part004_window28_piece787))
private theorem batch2922Part004_through28 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 168 29 = true := Projected.grow batch2922Part004_through27 batch2922Part004_window28
private theorem batch2922Part004_window29_piece788 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 788=true := by kernel_check_true
private theorem batch2922Part004_window29_piece789 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 789=true := by kernel_check_true
private theorem batch2922Part004_window29_piece790 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 790=true := by kernel_check_true
private theorem batch2922Part004_window29_piece791 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 791=true := by kernel_check_true
private theorem batch2922Part004_window29 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 197 = true :=
  (join_windows (step := 48) (j := 197) (join_windows (step := 24) (j := 394) batch2922Part004_window29_piece788 batch2922Part004_window29_piece789) (join_windows (step := 24) (j := 395) batch2922Part004_window29_piece790 batch2922Part004_window29_piece791))
private theorem batch2922Part004_through29 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 168 30 = true := Projected.grow batch2922Part004_through28 batch2922Part004_window29
private theorem batch2922Part004_window30_piece792 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 792=true := by kernel_check_true
private theorem batch2922Part004_window30_piece793 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 793=true := by kernel_check_true
private theorem batch2922Part004_window30_piece794 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 794=true := by kernel_check_true
private theorem batch2922Part004_window30_piece795 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 795=true := by kernel_check_true
private theorem batch2922Part004_window30 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 198 = true :=
  (join_windows (step := 48) (j := 198) (join_windows (step := 24) (j := 396) batch2922Part004_window30_piece792 batch2922Part004_window30_piece793) (join_windows (step := 24) (j := 397) batch2922Part004_window30_piece794 batch2922Part004_window30_piece795))
private theorem batch2922Part004_through30 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 168 31 = true := Projected.grow batch2922Part004_through29 batch2922Part004_window30
private theorem batch2922Part004_window31_piece796 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 796=true := by kernel_check_true
private theorem batch2922Part004_window31_piece797 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 797=true := by kernel_check_true
private theorem batch2922Part004_window31_piece798 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 798=true := by kernel_check_true
private theorem batch2922Part004_window31_piece799 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 799=true := by kernel_check_true
private theorem batch2922Part004_window31 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 199 = true :=
  (join_windows (step := 48) (j := 199) (join_windows (step := 24) (j := 398) batch2922Part004_window31_piece796 batch2922Part004_window31_piece797) (join_windows (step := 24) (j := 399) batch2922Part004_window31_piece798 batch2922Part004_window31_piece799))
private theorem batch2922Part004_through31 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 168 32 = true := Projected.grow batch2922Part004_through30 batch2922Part004_window31
private theorem batch2922Part004_window32_piece800 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 800=true := by kernel_check_true
private theorem batch2922Part004_window32_piece801 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 801=true := by kernel_check_true
private theorem batch2922Part004_window32_piece802 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 802=true := by kernel_check_true
private theorem batch2922Part004_window32_piece803 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 803=true := by kernel_check_true
private theorem batch2922Part004_window32 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 200 = true :=
  (join_windows (step := 48) (j := 200) (join_windows (step := 24) (j := 400) batch2922Part004_window32_piece800 batch2922Part004_window32_piece801) (join_windows (step := 24) (j := 401) batch2922Part004_window32_piece802 batch2922Part004_window32_piece803))
private theorem batch2922Part004_through32 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 168 33 = true := Projected.grow batch2922Part004_through31 batch2922Part004_window32
private theorem batch2922Part004_window33_piece804 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 804=true := by kernel_check_true
private theorem batch2922Part004_window33_piece805 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 805=true := by kernel_check_true
private theorem batch2922Part004_window33_piece806 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 806=true := by kernel_check_true
private theorem batch2922Part004_window33_piece807 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 807=true := by kernel_check_true
private theorem batch2922Part004_window33 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 201 = true :=
  (join_windows (step := 48) (j := 201) (join_windows (step := 24) (j := 402) batch2922Part004_window33_piece804 batch2922Part004_window33_piece805) (join_windows (step := 24) (j := 403) batch2922Part004_window33_piece806 batch2922Part004_window33_piece807))
private theorem batch2922Part004_through33 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 168 34 = true := Projected.grow batch2922Part004_through32 batch2922Part004_window33
private theorem batch2922Part004_window34_piece808 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 808=true := by kernel_check_true
private theorem batch2922Part004_window34_piece809 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 809=true := by kernel_check_true
private theorem batch2922Part004_window34_piece810 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 810=true := by kernel_check_true
private theorem batch2922Part004_window34_piece811 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 811=true := by kernel_check_true
private theorem batch2922Part004_window34 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 202 = true :=
  (join_windows (step := 48) (j := 202) (join_windows (step := 24) (j := 404) batch2922Part004_window34_piece808 batch2922Part004_window34_piece809) (join_windows (step := 24) (j := 405) batch2922Part004_window34_piece810 batch2922Part004_window34_piece811))
private theorem batch2922Part004_through34 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 168 35 = true := Projected.grow batch2922Part004_through33 batch2922Part004_window34
private theorem batch2922Part004_window35_piece812 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 812=true := by kernel_check_true
private theorem batch2922Part004_window35_piece813 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 813=true := by kernel_check_true
private theorem batch2922Part004_window35_piece814 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 814=true := by kernel_check_true
private theorem batch2922Part004_window35_piece815 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 815=true := by kernel_check_true
private theorem batch2922Part004_window35 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 203 = true :=
  (join_windows (step := 48) (j := 203) (join_windows (step := 24) (j := 406) batch2922Part004_window35_piece812 batch2922Part004_window35_piece813) (join_windows (step := 24) (j := 407) batch2922Part004_window35_piece814 batch2922Part004_window35_piece815))
private theorem batch2922Part004_through35 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 168 36 = true := Projected.grow batch2922Part004_through34 batch2922Part004_window35
private theorem batch2922Part004_window36_piece816 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 816=true := by kernel_check_true
private theorem batch2922Part004_window36_piece817 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 817=true := by kernel_check_true
private theorem batch2922Part004_window36_piece818 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 818=true := by kernel_check_true
private theorem batch2922Part004_window36_piece819 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 819=true := by kernel_check_true
private theorem batch2922Part004_window36 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 204 = true :=
  (join_windows (step := 48) (j := 204) (join_windows (step := 24) (j := 408) batch2922Part004_window36_piece816 batch2922Part004_window36_piece817) (join_windows (step := 24) (j := 409) batch2922Part004_window36_piece818 batch2922Part004_window36_piece819))
private theorem batch2922Part004_through36 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 168 37 = true := Projected.grow batch2922Part004_through35 batch2922Part004_window36
private theorem batch2922Part004_window37_piece820 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 820=true := by kernel_check_true
private theorem batch2922Part004_window37_piece821 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 821=true := by kernel_check_true
private theorem batch2922Part004_window37_piece822 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 822=true := by kernel_check_true
private theorem batch2922Part004_window37_piece823 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 823=true := by kernel_check_true
private theorem batch2922Part004_window37 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 205 = true :=
  (join_windows (step := 48) (j := 205) (join_windows (step := 24) (j := 410) batch2922Part004_window37_piece820 batch2922Part004_window37_piece821) (join_windows (step := 24) (j := 411) batch2922Part004_window37_piece822 batch2922Part004_window37_piece823))
private theorem batch2922Part004_through37 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 168 38 = true := Projected.grow batch2922Part004_through36 batch2922Part004_window37
private theorem batch2922Part004_window38_piece824 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 824=true := by kernel_check_true
private theorem batch2922Part004_window38_piece825 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 825=true := by kernel_check_true
private theorem batch2922Part004_window38_piece826 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 826=true := by kernel_check_true
private theorem batch2922Part004_window38_piece827 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 827=true := by kernel_check_true
private theorem batch2922Part004_window38 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 206 = true :=
  (join_windows (step := 48) (j := 206) (join_windows (step := 24) (j := 412) batch2922Part004_window38_piece824 batch2922Part004_window38_piece825) (join_windows (step := 24) (j := 413) batch2922Part004_window38_piece826 batch2922Part004_window38_piece827))
private theorem batch2922Part004_through38 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 168 39 = true := Projected.grow batch2922Part004_through37 batch2922Part004_window38
private theorem batch2922Part004_window39_piece828 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 828=true := by kernel_check_true
private theorem batch2922Part004_window39_piece829 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 829=true := by kernel_check_true
private theorem batch2922Part004_window39_piece830 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 830=true := by kernel_check_true
private theorem batch2922Part004_window39_piece831 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 831=true := by kernel_check_true
private theorem batch2922Part004_window39 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 207 = true :=
  (join_windows (step := 48) (j := 207) (join_windows (step := 24) (j := 414) batch2922Part004_window39_piece828 batch2922Part004_window39_piece829) (join_windows (step := 24) (j := 415) batch2922Part004_window39_piece830 batch2922Part004_window39_piece831))
private theorem batch2922Part004_through39 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 168 40 = true := Projected.grow batch2922Part004_through38 batch2922Part004_window39
private theorem batch2922Part004_window40_piece832 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 832=true := by kernel_check_true
private theorem batch2922Part004_window40_piece833 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 833=true := by kernel_check_true
private theorem batch2922Part004_window40_piece834 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 834=true := by kernel_check_true
private theorem batch2922Part004_window40_piece835 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 835=true := by kernel_check_true
private theorem batch2922Part004_window40 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 208 = true :=
  (join_windows (step := 48) (j := 208) (join_windows (step := 24) (j := 416) batch2922Part004_window40_piece832 batch2922Part004_window40_piece833) (join_windows (step := 24) (j := 417) batch2922Part004_window40_piece834 batch2922Part004_window40_piece835))
private theorem batch2922Part004_through40 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 168 41 = true := Projected.grow batch2922Part004_through39 batch2922Part004_window40
private theorem batch2922Part004_window41_piece836 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 836=true := by kernel_check_true
private theorem batch2922Part004_window41_piece837 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 837=true := by kernel_check_true
private theorem batch2922Part004_window41_piece838 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 838=true := by kernel_check_true
private theorem batch2922Part004_window41_piece839 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 839=true := by kernel_check_true
private theorem batch2922Part004_window41 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 209 = true :=
  (join_windows (step := 48) (j := 209) (join_windows (step := 24) (j := 418) batch2922Part004_window41_piece836 batch2922Part004_window41_piece837) (join_windows (step := 24) (j := 419) batch2922Part004_window41_piece838 batch2922Part004_window41_piece839))
private theorem batch2922Part004_through41 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 168 42 = true := Projected.grow batch2922Part004_through40 batch2922Part004_window41
theorem batch2922Part004 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 168 42 = true := batch2922Part004_through41

end Levine.BookPair.IntegerChecks
