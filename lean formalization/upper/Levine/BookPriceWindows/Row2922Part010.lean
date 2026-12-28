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


private theorem batch2922Part010_initial : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 420 0 = true := rfl
private theorem batch2922Part010_window0_piece1680 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1680=true := by kernel_check_true
private theorem batch2922Part010_window0_piece1681 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1681=true := by kernel_check_true
private theorem batch2922Part010_window0_piece1682 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1682=true := by kernel_check_true
private theorem batch2922Part010_window0_piece1683 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1683=true := by kernel_check_true
private theorem batch2922Part010_window0 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 420 = true :=
  (join_windows (step := 48) (j := 420) (join_windows (step := 24) (j := 840) batch2922Part010_window0_piece1680 batch2922Part010_window0_piece1681) (join_windows (step := 24) (j := 841) batch2922Part010_window0_piece1682 batch2922Part010_window0_piece1683))
private theorem batch2922Part010_through0 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 420 1 = true := Projected.grow batch2922Part010_initial batch2922Part010_window0
private theorem batch2922Part010_window1_piece1684 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1684=true := by kernel_check_true
private theorem batch2922Part010_window1_piece1685 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1685=true := by kernel_check_true
private theorem batch2922Part010_window1_piece1686 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1686=true := by kernel_check_true
private theorem batch2922Part010_window1_piece1687 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1687=true := by kernel_check_true
private theorem batch2922Part010_window1 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 421 = true :=
  (join_windows (step := 48) (j := 421) (join_windows (step := 24) (j := 842) batch2922Part010_window1_piece1684 batch2922Part010_window1_piece1685) (join_windows (step := 24) (j := 843) batch2922Part010_window1_piece1686 batch2922Part010_window1_piece1687))
private theorem batch2922Part010_through1 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 420 2 = true := Projected.grow batch2922Part010_through0 batch2922Part010_window1
private theorem batch2922Part010_window2_piece1688 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1688=true := by kernel_check_true
private theorem batch2922Part010_window2_piece1689 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1689=true := by kernel_check_true
private theorem batch2922Part010_window2_piece1690 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1690=true := by kernel_check_true
private theorem batch2922Part010_window2_piece1691 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1691=true := by kernel_check_true
private theorem batch2922Part010_window2 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 422 = true :=
  (join_windows (step := 48) (j := 422) (join_windows (step := 24) (j := 844) batch2922Part010_window2_piece1688 batch2922Part010_window2_piece1689) (join_windows (step := 24) (j := 845) batch2922Part010_window2_piece1690 batch2922Part010_window2_piece1691))
private theorem batch2922Part010_through2 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 420 3 = true := Projected.grow batch2922Part010_through1 batch2922Part010_window2
private theorem batch2922Part010_window3_piece1692 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1692=true := by kernel_check_true
private theorem batch2922Part010_window3_piece1693 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1693=true := by kernel_check_true
private theorem batch2922Part010_window3_piece1694 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1694=true := by kernel_check_true
private theorem batch2922Part010_window3_piece1695 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1695=true := by kernel_check_true
private theorem batch2922Part010_window3 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 423 = true :=
  (join_windows (step := 48) (j := 423) (join_windows (step := 24) (j := 846) batch2922Part010_window3_piece1692 batch2922Part010_window3_piece1693) (join_windows (step := 24) (j := 847) batch2922Part010_window3_piece1694 batch2922Part010_window3_piece1695))
private theorem batch2922Part010_through3 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 420 4 = true := Projected.grow batch2922Part010_through2 batch2922Part010_window3
private theorem batch2922Part010_window4_piece1696 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1696=true := by kernel_check_true
private theorem batch2922Part010_window4_piece1697 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1697=true := by kernel_check_true
private theorem batch2922Part010_window4_piece1698 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1698=true := by kernel_check_true
private theorem batch2922Part010_window4_piece1699 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1699=true := by kernel_check_true
private theorem batch2922Part010_window4 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 424 = true :=
  (join_windows (step := 48) (j := 424) (join_windows (step := 24) (j := 848) batch2922Part010_window4_piece1696 batch2922Part010_window4_piece1697) (join_windows (step := 24) (j := 849) batch2922Part010_window4_piece1698 batch2922Part010_window4_piece1699))
private theorem batch2922Part010_through4 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 420 5 = true := Projected.grow batch2922Part010_through3 batch2922Part010_window4
private theorem batch2922Part010_window5_piece1700 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1700=true := by kernel_check_true
private theorem batch2922Part010_window5_piece1701 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1701=true := by kernel_check_true
private theorem batch2922Part010_window5_piece1702 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1702=true := by kernel_check_true
private theorem batch2922Part010_window5_piece1703 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1703=true := by kernel_check_true
private theorem batch2922Part010_window5 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 425 = true :=
  (join_windows (step := 48) (j := 425) (join_windows (step := 24) (j := 850) batch2922Part010_window5_piece1700 batch2922Part010_window5_piece1701) (join_windows (step := 24) (j := 851) batch2922Part010_window5_piece1702 batch2922Part010_window5_piece1703))
private theorem batch2922Part010_through5 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 420 6 = true := Projected.grow batch2922Part010_through4 batch2922Part010_window5
private theorem batch2922Part010_window6_piece1704 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1704=true := by kernel_check_true
private theorem batch2922Part010_window6_piece1705 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1705=true := by kernel_check_true
private theorem batch2922Part010_window6_piece1706 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1706=true := by kernel_check_true
private theorem batch2922Part010_window6_piece1707 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1707=true := by kernel_check_true
private theorem batch2922Part010_window6 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 426 = true :=
  (join_windows (step := 48) (j := 426) (join_windows (step := 24) (j := 852) batch2922Part010_window6_piece1704 batch2922Part010_window6_piece1705) (join_windows (step := 24) (j := 853) batch2922Part010_window6_piece1706 batch2922Part010_window6_piece1707))
private theorem batch2922Part010_through6 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 420 7 = true := Projected.grow batch2922Part010_through5 batch2922Part010_window6
private theorem batch2922Part010_window7_piece1708 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1708=true := by kernel_check_true
private theorem batch2922Part010_window7_piece1709 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1709=true := by kernel_check_true
private theorem batch2922Part010_window7_piece1710 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1710=true := by kernel_check_true
private theorem batch2922Part010_window7_piece1711 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1711=true := by kernel_check_true
private theorem batch2922Part010_window7 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 427 = true :=
  (join_windows (step := 48) (j := 427) (join_windows (step := 24) (j := 854) batch2922Part010_window7_piece1708 batch2922Part010_window7_piece1709) (join_windows (step := 24) (j := 855) batch2922Part010_window7_piece1710 batch2922Part010_window7_piece1711))
private theorem batch2922Part010_through7 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 420 8 = true := Projected.grow batch2922Part010_through6 batch2922Part010_window7
private theorem batch2922Part010_window8_piece1712 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1712=true := by kernel_check_true
private theorem batch2922Part010_window8_piece1713 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1713=true := by kernel_check_true
private theorem batch2922Part010_window8_piece1714 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1714=true := by kernel_check_true
private theorem batch2922Part010_window8_piece1715 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1715=true := by kernel_check_true
private theorem batch2922Part010_window8 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 428 = true :=
  (join_windows (step := 48) (j := 428) (join_windows (step := 24) (j := 856) batch2922Part010_window8_piece1712 batch2922Part010_window8_piece1713) (join_windows (step := 24) (j := 857) batch2922Part010_window8_piece1714 batch2922Part010_window8_piece1715))
private theorem batch2922Part010_through8 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 420 9 = true := Projected.grow batch2922Part010_through7 batch2922Part010_window8
private theorem batch2922Part010_window9_piece1716 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1716=true := by kernel_check_true
private theorem batch2922Part010_window9_piece1717 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1717=true := by kernel_check_true
private theorem batch2922Part010_window9_piece1718 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1718=true := by kernel_check_true
private theorem batch2922Part010_window9_piece1719 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1719=true := by kernel_check_true
private theorem batch2922Part010_window9 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 429 = true :=
  (join_windows (step := 48) (j := 429) (join_windows (step := 24) (j := 858) batch2922Part010_window9_piece1716 batch2922Part010_window9_piece1717) (join_windows (step := 24) (j := 859) batch2922Part010_window9_piece1718 batch2922Part010_window9_piece1719))
private theorem batch2922Part010_through9 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 420 10 = true := Projected.grow batch2922Part010_through8 batch2922Part010_window9
private theorem batch2922Part010_window10_piece1720 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1720=true := by kernel_check_true
private theorem batch2922Part010_window10_piece1721 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1721=true := by kernel_check_true
private theorem batch2922Part010_window10_piece1722 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1722=true := by kernel_check_true
private theorem batch2922Part010_window10_piece1723 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1723=true := by kernel_check_true
private theorem batch2922Part010_window10 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 430 = true :=
  (join_windows (step := 48) (j := 430) (join_windows (step := 24) (j := 860) batch2922Part010_window10_piece1720 batch2922Part010_window10_piece1721) (join_windows (step := 24) (j := 861) batch2922Part010_window10_piece1722 batch2922Part010_window10_piece1723))
private theorem batch2922Part010_through10 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 420 11 = true := Projected.grow batch2922Part010_through9 batch2922Part010_window10
private theorem batch2922Part010_window11_piece1724 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1724=true := by kernel_check_true
private theorem batch2922Part010_window11_piece1725 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1725=true := by kernel_check_true
private theorem batch2922Part010_window11_piece1726 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1726=true := by kernel_check_true
private theorem batch2922Part010_window11_piece1727 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1727=true := by kernel_check_true
private theorem batch2922Part010_window11 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 431 = true :=
  (join_windows (step := 48) (j := 431) (join_windows (step := 24) (j := 862) batch2922Part010_window11_piece1724 batch2922Part010_window11_piece1725) (join_windows (step := 24) (j := 863) batch2922Part010_window11_piece1726 batch2922Part010_window11_piece1727))
private theorem batch2922Part010_through11 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 420 12 = true := Projected.grow batch2922Part010_through10 batch2922Part010_window11
private theorem batch2922Part010_window12_piece1728 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1728=true := by kernel_check_true
private theorem batch2922Part010_window12_piece1729 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1729=true := by kernel_check_true
private theorem batch2922Part010_window12_piece1730 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1730=true := by kernel_check_true
private theorem batch2922Part010_window12_piece1731 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1731=true := by kernel_check_true
private theorem batch2922Part010_window12 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 432 = true :=
  (join_windows (step := 48) (j := 432) (join_windows (step := 24) (j := 864) batch2922Part010_window12_piece1728 batch2922Part010_window12_piece1729) (join_windows (step := 24) (j := 865) batch2922Part010_window12_piece1730 batch2922Part010_window12_piece1731))
private theorem batch2922Part010_through12 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 420 13 = true := Projected.grow batch2922Part010_through11 batch2922Part010_window12
private theorem batch2922Part010_window13_piece1732 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1732=true := by kernel_check_true
private theorem batch2922Part010_window13_piece1733 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1733=true := by kernel_check_true
private theorem batch2922Part010_window13_piece1734 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1734=true := by kernel_check_true
private theorem batch2922Part010_window13_piece1735 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1735=true := by kernel_check_true
private theorem batch2922Part010_window13 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 433 = true :=
  (join_windows (step := 48) (j := 433) (join_windows (step := 24) (j := 866) batch2922Part010_window13_piece1732 batch2922Part010_window13_piece1733) (join_windows (step := 24) (j := 867) batch2922Part010_window13_piece1734 batch2922Part010_window13_piece1735))
private theorem batch2922Part010_through13 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 420 14 = true := Projected.grow batch2922Part010_through12 batch2922Part010_window13
private theorem batch2922Part010_window14_piece1736 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1736=true := by kernel_check_true
private theorem batch2922Part010_window14_piece1737 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1737=true := by kernel_check_true
private theorem batch2922Part010_window14_piece1738 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1738=true := by kernel_check_true
private theorem batch2922Part010_window14_piece1739 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1739=true := by kernel_check_true
private theorem batch2922Part010_window14 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 434 = true :=
  (join_windows (step := 48) (j := 434) (join_windows (step := 24) (j := 868) batch2922Part010_window14_piece1736 batch2922Part010_window14_piece1737) (join_windows (step := 24) (j := 869) batch2922Part010_window14_piece1738 batch2922Part010_window14_piece1739))
private theorem batch2922Part010_through14 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 420 15 = true := Projected.grow batch2922Part010_through13 batch2922Part010_window14
private theorem batch2922Part010_window15_piece1740 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1740=true := by kernel_check_true
private theorem batch2922Part010_window15_piece1741 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1741=true := by kernel_check_true
private theorem batch2922Part010_window15_piece1742 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1742=true := by kernel_check_true
private theorem batch2922Part010_window15_piece1743 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1743=true := by kernel_check_true
private theorem batch2922Part010_window15 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 435 = true :=
  (join_windows (step := 48) (j := 435) (join_windows (step := 24) (j := 870) batch2922Part010_window15_piece1740 batch2922Part010_window15_piece1741) (join_windows (step := 24) (j := 871) batch2922Part010_window15_piece1742 batch2922Part010_window15_piece1743))
private theorem batch2922Part010_through15 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 420 16 = true := Projected.grow batch2922Part010_through14 batch2922Part010_window15
private theorem batch2922Part010_window16_piece1744 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1744=true := by kernel_check_true
private theorem batch2922Part010_window16_piece1745 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1745=true := by kernel_check_true
private theorem batch2922Part010_window16_piece1746 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1746=true := by kernel_check_true
private theorem batch2922Part010_window16_piece1747 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1747=true := by kernel_check_true
private theorem batch2922Part010_window16 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 436 = true :=
  (join_windows (step := 48) (j := 436) (join_windows (step := 24) (j := 872) batch2922Part010_window16_piece1744 batch2922Part010_window16_piece1745) (join_windows (step := 24) (j := 873) batch2922Part010_window16_piece1746 batch2922Part010_window16_piece1747))
private theorem batch2922Part010_through16 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 420 17 = true := Projected.grow batch2922Part010_through15 batch2922Part010_window16
theorem batch2922Part010 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 420 17 = true := batch2922Part010_through16

end Levine.BookPair.IntegerChecks
