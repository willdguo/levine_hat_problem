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


private theorem batch8226Part010_initial : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 420 0 = true := rfl
private theorem batch8226Part010_window0_piece1680 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1680=true := by kernel_check_true
private theorem batch8226Part010_window0_piece1681 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1681=true := by kernel_check_true
private theorem batch8226Part010_window0_piece1682 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1682=true := by kernel_check_true
private theorem batch8226Part010_window0_piece1683 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1683=true := by kernel_check_true
private theorem batch8226Part010_window0 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 420 = true :=
  (join_windows (step := 48) (j := 420) (join_windows (step := 24) (j := 840) batch8226Part010_window0_piece1680 batch8226Part010_window0_piece1681) (join_windows (step := 24) (j := 841) batch8226Part010_window0_piece1682 batch8226Part010_window0_piece1683))
private theorem batch8226Part010_through0 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 420 1 = true := Projected.grow batch8226Part010_initial batch8226Part010_window0
private theorem batch8226Part010_window1_piece1684 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1684=true := by kernel_check_true
private theorem batch8226Part010_window1_piece1685 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1685=true := by kernel_check_true
private theorem batch8226Part010_window1_piece1686 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1686=true := by kernel_check_true
private theorem batch8226Part010_window1_piece1687 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1687=true := by kernel_check_true
private theorem batch8226Part010_window1 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 421 = true :=
  (join_windows (step := 48) (j := 421) (join_windows (step := 24) (j := 842) batch8226Part010_window1_piece1684 batch8226Part010_window1_piece1685) (join_windows (step := 24) (j := 843) batch8226Part010_window1_piece1686 batch8226Part010_window1_piece1687))
private theorem batch8226Part010_through1 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 420 2 = true := Projected.grow batch8226Part010_through0 batch8226Part010_window1
private theorem batch8226Part010_window2_piece1688 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1688=true := by kernel_check_true
private theorem batch8226Part010_window2_piece1689 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1689=true := by kernel_check_true
private theorem batch8226Part010_window2_piece1690 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1690=true := by kernel_check_true
private theorem batch8226Part010_window2_piece1691 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1691=true := by kernel_check_true
private theorem batch8226Part010_window2 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 422 = true :=
  (join_windows (step := 48) (j := 422) (join_windows (step := 24) (j := 844) batch8226Part010_window2_piece1688 batch8226Part010_window2_piece1689) (join_windows (step := 24) (j := 845) batch8226Part010_window2_piece1690 batch8226Part010_window2_piece1691))
private theorem batch8226Part010_through2 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 420 3 = true := Projected.grow batch8226Part010_through1 batch8226Part010_window2
private theorem batch8226Part010_window3_piece1692 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1692=true := by kernel_check_true
private theorem batch8226Part010_window3_piece1693 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1693=true := by kernel_check_true
private theorem batch8226Part010_window3_piece1694 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1694=true := by kernel_check_true
private theorem batch8226Part010_window3_piece1695 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1695=true := by kernel_check_true
private theorem batch8226Part010_window3 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 423 = true :=
  (join_windows (step := 48) (j := 423) (join_windows (step := 24) (j := 846) batch8226Part010_window3_piece1692 batch8226Part010_window3_piece1693) (join_windows (step := 24) (j := 847) batch8226Part010_window3_piece1694 batch8226Part010_window3_piece1695))
private theorem batch8226Part010_through3 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 420 4 = true := Projected.grow batch8226Part010_through2 batch8226Part010_window3
private theorem batch8226Part010_window4_piece1696 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1696=true := by kernel_check_true
private theorem batch8226Part010_window4_piece1697 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1697=true := by kernel_check_true
private theorem batch8226Part010_window4_piece1698 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1698=true := by kernel_check_true
private theorem batch8226Part010_window4_piece1699 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1699=true := by kernel_check_true
private theorem batch8226Part010_window4 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 424 = true :=
  (join_windows (step := 48) (j := 424) (join_windows (step := 24) (j := 848) batch8226Part010_window4_piece1696 batch8226Part010_window4_piece1697) (join_windows (step := 24) (j := 849) batch8226Part010_window4_piece1698 batch8226Part010_window4_piece1699))
private theorem batch8226Part010_through4 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 420 5 = true := Projected.grow batch8226Part010_through3 batch8226Part010_window4
private theorem batch8226Part010_window5_piece1700 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1700=true := by kernel_check_true
private theorem batch8226Part010_window5_piece1701 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1701=true := by kernel_check_true
private theorem batch8226Part010_window5_piece1702 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1702=true := by kernel_check_true
private theorem batch8226Part010_window5_piece1703 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1703=true := by kernel_check_true
private theorem batch8226Part010_window5 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 425 = true :=
  (join_windows (step := 48) (j := 425) (join_windows (step := 24) (j := 850) batch8226Part010_window5_piece1700 batch8226Part010_window5_piece1701) (join_windows (step := 24) (j := 851) batch8226Part010_window5_piece1702 batch8226Part010_window5_piece1703))
private theorem batch8226Part010_through5 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 420 6 = true := Projected.grow batch8226Part010_through4 batch8226Part010_window5
private theorem batch8226Part010_window6_piece1704 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1704=true := by kernel_check_true
private theorem batch8226Part010_window6_piece1705 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1705=true := by kernel_check_true
private theorem batch8226Part010_window6_piece1706 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1706=true := by kernel_check_true
private theorem batch8226Part010_window6_piece1707 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1707=true := by kernel_check_true
private theorem batch8226Part010_window6 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 426 = true :=
  (join_windows (step := 48) (j := 426) (join_windows (step := 24) (j := 852) batch8226Part010_window6_piece1704 batch8226Part010_window6_piece1705) (join_windows (step := 24) (j := 853) batch8226Part010_window6_piece1706 batch8226Part010_window6_piece1707))
private theorem batch8226Part010_through6 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 420 7 = true := Projected.grow batch8226Part010_through5 batch8226Part010_window6
private theorem batch8226Part010_window7_piece1708 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1708=true := by kernel_check_true
private theorem batch8226Part010_window7_piece1709 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1709=true := by kernel_check_true
private theorem batch8226Part010_window7_piece1710 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1710=true := by kernel_check_true
private theorem batch8226Part010_window7_piece1711 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1711=true := by kernel_check_true
private theorem batch8226Part010_window7 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 427 = true :=
  (join_windows (step := 48) (j := 427) (join_windows (step := 24) (j := 854) batch8226Part010_window7_piece1708 batch8226Part010_window7_piece1709) (join_windows (step := 24) (j := 855) batch8226Part010_window7_piece1710 batch8226Part010_window7_piece1711))
private theorem batch8226Part010_through7 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 420 8 = true := Projected.grow batch8226Part010_through6 batch8226Part010_window7
private theorem batch8226Part010_window8_piece1712 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1712=true := by kernel_check_true
private theorem batch8226Part010_window8_piece1713 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1713=true := by kernel_check_true
private theorem batch8226Part010_window8_piece1714 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1714=true := by kernel_check_true
private theorem batch8226Part010_window8_piece1715 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1715=true := by kernel_check_true
private theorem batch8226Part010_window8 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 428 = true :=
  (join_windows (step := 48) (j := 428) (join_windows (step := 24) (j := 856) batch8226Part010_window8_piece1712 batch8226Part010_window8_piece1713) (join_windows (step := 24) (j := 857) batch8226Part010_window8_piece1714 batch8226Part010_window8_piece1715))
private theorem batch8226Part010_through8 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 420 9 = true := Projected.grow batch8226Part010_through7 batch8226Part010_window8
private theorem batch8226Part010_window9_piece1716 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1716=true := by kernel_check_true
private theorem batch8226Part010_window9_piece1717 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1717=true := by kernel_check_true
private theorem batch8226Part010_window9_piece1718 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1718=true := by kernel_check_true
private theorem batch8226Part010_window9_piece1719 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1719=true := by kernel_check_true
private theorem batch8226Part010_window9 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 429 = true :=
  (join_windows (step := 48) (j := 429) (join_windows (step := 24) (j := 858) batch8226Part010_window9_piece1716 batch8226Part010_window9_piece1717) (join_windows (step := 24) (j := 859) batch8226Part010_window9_piece1718 batch8226Part010_window9_piece1719))
private theorem batch8226Part010_through9 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 420 10 = true := Projected.grow batch8226Part010_through8 batch8226Part010_window9
private theorem batch8226Part010_window10_piece1720 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1720=true := by kernel_check_true
private theorem batch8226Part010_window10_piece1721 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1721=true := by kernel_check_true
private theorem batch8226Part010_window10_piece1722 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1722=true := by kernel_check_true
private theorem batch8226Part010_window10_piece1723 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1723=true := by kernel_check_true
private theorem batch8226Part010_window10 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 430 = true :=
  (join_windows (step := 48) (j := 430) (join_windows (step := 24) (j := 860) batch8226Part010_window10_piece1720 batch8226Part010_window10_piece1721) (join_windows (step := 24) (j := 861) batch8226Part010_window10_piece1722 batch8226Part010_window10_piece1723))
private theorem batch8226Part010_through10 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 420 11 = true := Projected.grow batch8226Part010_through9 batch8226Part010_window10
private theorem batch8226Part010_window11_piece1724 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1724=true := by kernel_check_true
private theorem batch8226Part010_window11_piece1725 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1725=true := by kernel_check_true
private theorem batch8226Part010_window11_piece1726 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1726=true := by kernel_check_true
private theorem batch8226Part010_window11_piece1727 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1727=true := by kernel_check_true
private theorem batch8226Part010_window11 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 431 = true :=
  (join_windows (step := 48) (j := 431) (join_windows (step := 24) (j := 862) batch8226Part010_window11_piece1724 batch8226Part010_window11_piece1725) (join_windows (step := 24) (j := 863) batch8226Part010_window11_piece1726 batch8226Part010_window11_piece1727))
private theorem batch8226Part010_through11 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 420 12 = true := Projected.grow batch8226Part010_through10 batch8226Part010_window11
private theorem batch8226Part010_window12_piece1728 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1728=true := by kernel_check_true
private theorem batch8226Part010_window12_piece1729 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1729=true := by kernel_check_true
private theorem batch8226Part010_window12_piece1730 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1730=true := by kernel_check_true
private theorem batch8226Part010_window12_piece1731 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1731=true := by kernel_check_true
private theorem batch8226Part010_window12 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 432 = true :=
  (join_windows (step := 48) (j := 432) (join_windows (step := 24) (j := 864) batch8226Part010_window12_piece1728 batch8226Part010_window12_piece1729) (join_windows (step := 24) (j := 865) batch8226Part010_window12_piece1730 batch8226Part010_window12_piece1731))
private theorem batch8226Part010_through12 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 420 13 = true := Projected.grow batch8226Part010_through11 batch8226Part010_window12
private theorem batch8226Part010_window13_piece1732 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1732=true := by kernel_check_true
private theorem batch8226Part010_window13_piece1733 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1733=true := by kernel_check_true
private theorem batch8226Part010_window13_piece1734 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1734=true := by kernel_check_true
private theorem batch8226Part010_window13_piece1735 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1735=true := by kernel_check_true
private theorem batch8226Part010_window13 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 433 = true :=
  (join_windows (step := 48) (j := 433) (join_windows (step := 24) (j := 866) batch8226Part010_window13_piece1732 batch8226Part010_window13_piece1733) (join_windows (step := 24) (j := 867) batch8226Part010_window13_piece1734 batch8226Part010_window13_piece1735))
private theorem batch8226Part010_through13 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 420 14 = true := Projected.grow batch8226Part010_through12 batch8226Part010_window13
private theorem batch8226Part010_window14_piece1736 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1736=true := by kernel_check_true
private theorem batch8226Part010_window14_piece1737 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1737=true := by kernel_check_true
private theorem batch8226Part010_window14_piece1738 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1738=true := by kernel_check_true
private theorem batch8226Part010_window14_piece1739 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1739=true := by kernel_check_true
private theorem batch8226Part010_window14 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 434 = true :=
  (join_windows (step := 48) (j := 434) (join_windows (step := 24) (j := 868) batch8226Part010_window14_piece1736 batch8226Part010_window14_piece1737) (join_windows (step := 24) (j := 869) batch8226Part010_window14_piece1738 batch8226Part010_window14_piece1739))
private theorem batch8226Part010_through14 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 420 15 = true := Projected.grow batch8226Part010_through13 batch8226Part010_window14
private theorem batch8226Part010_window15_piece1740 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1740=true := by kernel_check_true
private theorem batch8226Part010_window15_piece1741 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1741=true := by kernel_check_true
private theorem batch8226Part010_window15_piece1742 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1742=true := by kernel_check_true
private theorem batch8226Part010_window15_piece1743 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1743=true := by kernel_check_true
private theorem batch8226Part010_window15 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 435 = true :=
  (join_windows (step := 48) (j := 435) (join_windows (step := 24) (j := 870) batch8226Part010_window15_piece1740 batch8226Part010_window15_piece1741) (join_windows (step := 24) (j := 871) batch8226Part010_window15_piece1742 batch8226Part010_window15_piece1743))
private theorem batch8226Part010_through15 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 420 16 = true := Projected.grow batch8226Part010_through14 batch8226Part010_window15
private theorem batch8226Part010_window16_piece1744 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1744=true := by kernel_check_true
private theorem batch8226Part010_window16_piece1745 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1745=true := by kernel_check_true
private theorem batch8226Part010_window16_piece1746 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1746=true := by kernel_check_true
private theorem batch8226Part010_window16_piece1747 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1747=true := by kernel_check_true
private theorem batch8226Part010_window16 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 436 = true :=
  (join_windows (step := 48) (j := 436) (join_windows (step := 24) (j := 872) batch8226Part010_window16_piece1744 batch8226Part010_window16_piece1745) (join_windows (step := 24) (j := 873) batch8226Part010_window16_piece1746 batch8226Part010_window16_piece1747))
private theorem batch8226Part010_through16 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 420 17 = true := Projected.grow batch8226Part010_through15 batch8226Part010_window16
private theorem batch8226Part010_window17_piece1748 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1748=true := by kernel_check_true
private theorem batch8226Part010_window17_piece1749 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1749=true := by kernel_check_true
private theorem batch8226Part010_window17_piece1750 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1750=true := by kernel_check_true
private theorem batch8226Part010_window17_piece1751 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1751=true := by kernel_check_true
private theorem batch8226Part010_window17 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 437 = true :=
  (join_windows (step := 48) (j := 437) (join_windows (step := 24) (j := 874) batch8226Part010_window17_piece1748 batch8226Part010_window17_piece1749) (join_windows (step := 24) (j := 875) batch8226Part010_window17_piece1750 batch8226Part010_window17_piece1751))
private theorem batch8226Part010_through17 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 420 18 = true := Projected.grow batch8226Part010_through16 batch8226Part010_window17
private theorem batch8226Part010_window18_piece1752 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1752=true := by kernel_check_true
private theorem batch8226Part010_window18_piece1753 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1753=true := by kernel_check_true
private theorem batch8226Part010_window18_piece1754 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1754=true := by kernel_check_true
private theorem batch8226Part010_window18_piece1755 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1755=true := by kernel_check_true
private theorem batch8226Part010_window18 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 438 = true :=
  (join_windows (step := 48) (j := 438) (join_windows (step := 24) (j := 876) batch8226Part010_window18_piece1752 batch8226Part010_window18_piece1753) (join_windows (step := 24) (j := 877) batch8226Part010_window18_piece1754 batch8226Part010_window18_piece1755))
private theorem batch8226Part010_through18 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 420 19 = true := Projected.grow batch8226Part010_through17 batch8226Part010_window18
private theorem batch8226Part010_window19_piece1756 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1756=true := by kernel_check_true
private theorem batch8226Part010_window19_piece1757 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1757=true := by kernel_check_true
private theorem batch8226Part010_window19_piece1758 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1758=true := by kernel_check_true
private theorem batch8226Part010_window19_piece1759 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1759=true := by kernel_check_true
private theorem batch8226Part010_window19 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 439 = true :=
  (join_windows (step := 48) (j := 439) (join_windows (step := 24) (j := 878) batch8226Part010_window19_piece1756 batch8226Part010_window19_piece1757) (join_windows (step := 24) (j := 879) batch8226Part010_window19_piece1758 batch8226Part010_window19_piece1759))
private theorem batch8226Part010_through19 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 420 20 = true := Projected.grow batch8226Part010_through18 batch8226Part010_window19
private theorem batch8226Part010_window20_piece1760 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1760=true := by kernel_check_true
private theorem batch8226Part010_window20_piece1761 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1761=true := by kernel_check_true
private theorem batch8226Part010_window20_piece1762 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1762=true := by kernel_check_true
private theorem batch8226Part010_window20_piece1763 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1763=true := by kernel_check_true
private theorem batch8226Part010_window20 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 440 = true :=
  (join_windows (step := 48) (j := 440) (join_windows (step := 24) (j := 880) batch8226Part010_window20_piece1760 batch8226Part010_window20_piece1761) (join_windows (step := 24) (j := 881) batch8226Part010_window20_piece1762 batch8226Part010_window20_piece1763))
private theorem batch8226Part010_through20 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 420 21 = true := Projected.grow batch8226Part010_through19 batch8226Part010_window20
private theorem batch8226Part010_window21_piece1764 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1764=true := by kernel_check_true
private theorem batch8226Part010_window21_piece1765 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1765=true := by kernel_check_true
private theorem batch8226Part010_window21_piece1766 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1766=true := by kernel_check_true
private theorem batch8226Part010_window21_piece1767 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1767=true := by kernel_check_true
private theorem batch8226Part010_window21 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 441 = true :=
  (join_windows (step := 48) (j := 441) (join_windows (step := 24) (j := 882) batch8226Part010_window21_piece1764 batch8226Part010_window21_piece1765) (join_windows (step := 24) (j := 883) batch8226Part010_window21_piece1766 batch8226Part010_window21_piece1767))
private theorem batch8226Part010_through21 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 420 22 = true := Projected.grow batch8226Part010_through20 batch8226Part010_window21
private theorem batch8226Part010_window22_piece1768 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1768=true := by kernel_check_true
private theorem batch8226Part010_window22_piece1769 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1769=true := by kernel_check_true
private theorem batch8226Part010_window22_piece1770 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1770=true := by kernel_check_true
private theorem batch8226Part010_window22_piece1771 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1771=true := by kernel_check_true
private theorem batch8226Part010_window22 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 442 = true :=
  (join_windows (step := 48) (j := 442) (join_windows (step := 24) (j := 884) batch8226Part010_window22_piece1768 batch8226Part010_window22_piece1769) (join_windows (step := 24) (j := 885) batch8226Part010_window22_piece1770 batch8226Part010_window22_piece1771))
private theorem batch8226Part010_through22 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 420 23 = true := Projected.grow batch8226Part010_through21 batch8226Part010_window22
private theorem batch8226Part010_window23_piece1772 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1772=true := by kernel_check_true
private theorem batch8226Part010_window23_piece1773 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1773=true := by kernel_check_true
private theorem batch8226Part010_window23_piece1774 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1774=true := by kernel_check_true
private theorem batch8226Part010_window23_piece1775 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1775=true := by kernel_check_true
private theorem batch8226Part010_window23 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 443 = true :=
  (join_windows (step := 48) (j := 443) (join_windows (step := 24) (j := 886) batch8226Part010_window23_piece1772 batch8226Part010_window23_piece1773) (join_windows (step := 24) (j := 887) batch8226Part010_window23_piece1774 batch8226Part010_window23_piece1775))
private theorem batch8226Part010_through23 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 420 24 = true := Projected.grow batch8226Part010_through22 batch8226Part010_window23
private theorem batch8226Part010_window24_piece1776 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1776=true := by kernel_check_true
private theorem batch8226Part010_window24_piece1777 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1777=true := by kernel_check_true
private theorem batch8226Part010_window24_piece1778 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1778=true := by kernel_check_true
private theorem batch8226Part010_window24_piece1779 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1779=true := by kernel_check_true
private theorem batch8226Part010_window24 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 444 = true :=
  (join_windows (step := 48) (j := 444) (join_windows (step := 24) (j := 888) batch8226Part010_window24_piece1776 batch8226Part010_window24_piece1777) (join_windows (step := 24) (j := 889) batch8226Part010_window24_piece1778 batch8226Part010_window24_piece1779))
private theorem batch8226Part010_through24 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 420 25 = true := Projected.grow batch8226Part010_through23 batch8226Part010_window24
private theorem batch8226Part010_window25_piece1780 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1780=true := by kernel_check_true
private theorem batch8226Part010_window25_piece1781 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1781=true := by kernel_check_true
private theorem batch8226Part010_window25_piece1782 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1782=true := by kernel_check_true
private theorem batch8226Part010_window25_piece1783 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1783=true := by kernel_check_true
private theorem batch8226Part010_window25 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 445 = true :=
  (join_windows (step := 48) (j := 445) (join_windows (step := 24) (j := 890) batch8226Part010_window25_piece1780 batch8226Part010_window25_piece1781) (join_windows (step := 24) (j := 891) batch8226Part010_window25_piece1782 batch8226Part010_window25_piece1783))
private theorem batch8226Part010_through25 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 420 26 = true := Projected.grow batch8226Part010_through24 batch8226Part010_window25
private theorem batch8226Part010_window26_piece1784 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1784=true := by kernel_check_true
private theorem batch8226Part010_window26_piece1785 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1785=true := by kernel_check_true
private theorem batch8226Part010_window26_piece1786 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1786=true := by kernel_check_true
private theorem batch8226Part010_window26_piece1787 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1787=true := by kernel_check_true
private theorem batch8226Part010_window26 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 446 = true :=
  (join_windows (step := 48) (j := 446) (join_windows (step := 24) (j := 892) batch8226Part010_window26_piece1784 batch8226Part010_window26_piece1785) (join_windows (step := 24) (j := 893) batch8226Part010_window26_piece1786 batch8226Part010_window26_piece1787))
private theorem batch8226Part010_through26 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 420 27 = true := Projected.grow batch8226Part010_through25 batch8226Part010_window26
private theorem batch8226Part010_window27_piece1788 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1788=true := by kernel_check_true
private theorem batch8226Part010_window27_piece1789 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1789=true := by kernel_check_true
private theorem batch8226Part010_window27_piece1790 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1790=true := by kernel_check_true
private theorem batch8226Part010_window27_piece1791 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1791=true := by kernel_check_true
private theorem batch8226Part010_window27 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 447 = true :=
  (join_windows (step := 48) (j := 447) (join_windows (step := 24) (j := 894) batch8226Part010_window27_piece1788 batch8226Part010_window27_piece1789) (join_windows (step := 24) (j := 895) batch8226Part010_window27_piece1790 batch8226Part010_window27_piece1791))
private theorem batch8226Part010_through27 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 420 28 = true := Projected.grow batch8226Part010_through26 batch8226Part010_window27
private theorem batch8226Part010_window28_piece1792 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1792=true := by kernel_check_true
private theorem batch8226Part010_window28_piece1793 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1793=true := by kernel_check_true
private theorem batch8226Part010_window28_piece1794 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1794=true := by kernel_check_true
private theorem batch8226Part010_window28_piece1795 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1795=true := by kernel_check_true
private theorem batch8226Part010_window28 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 448 = true :=
  (join_windows (step := 48) (j := 448) (join_windows (step := 24) (j := 896) batch8226Part010_window28_piece1792 batch8226Part010_window28_piece1793) (join_windows (step := 24) (j := 897) batch8226Part010_window28_piece1794 batch8226Part010_window28_piece1795))
private theorem batch8226Part010_through28 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 420 29 = true := Projected.grow batch8226Part010_through27 batch8226Part010_window28
private theorem batch8226Part010_window29_piece1796 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1796=true := by kernel_check_true
private theorem batch8226Part010_window29_piece1797 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1797=true := by kernel_check_true
private theorem batch8226Part010_window29_piece1798 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1798=true := by kernel_check_true
private theorem batch8226Part010_window29_piece1799 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1799=true := by kernel_check_true
private theorem batch8226Part010_window29 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 449 = true :=
  (join_windows (step := 48) (j := 449) (join_windows (step := 24) (j := 898) batch8226Part010_window29_piece1796 batch8226Part010_window29_piece1797) (join_windows (step := 24) (j := 899) batch8226Part010_window29_piece1798 batch8226Part010_window29_piece1799))
private theorem batch8226Part010_through29 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 420 30 = true := Projected.grow batch8226Part010_through28 batch8226Part010_window29
private theorem batch8226Part010_window30_piece1800 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1800=true := by kernel_check_true
private theorem batch8226Part010_window30_piece1801 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1801=true := by kernel_check_true
private theorem batch8226Part010_window30_piece1802 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1802=true := by kernel_check_true
private theorem batch8226Part010_window30_piece1803 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1803=true := by kernel_check_true
private theorem batch8226Part010_window30 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 450 = true :=
  (join_windows (step := 48) (j := 450) (join_windows (step := 24) (j := 900) batch8226Part010_window30_piece1800 batch8226Part010_window30_piece1801) (join_windows (step := 24) (j := 901) batch8226Part010_window30_piece1802 batch8226Part010_window30_piece1803))
private theorem batch8226Part010_through30 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 420 31 = true := Projected.grow batch8226Part010_through29 batch8226Part010_window30
private theorem batch8226Part010_window31_piece1804 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1804=true := by kernel_check_true
private theorem batch8226Part010_window31_piece1805 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1805=true := by kernel_check_true
private theorem batch8226Part010_window31_piece1806 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1806=true := by kernel_check_true
private theorem batch8226Part010_window31_piece1807 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1807=true := by kernel_check_true
private theorem batch8226Part010_window31 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 451 = true :=
  (join_windows (step := 48) (j := 451) (join_windows (step := 24) (j := 902) batch8226Part010_window31_piece1804 batch8226Part010_window31_piece1805) (join_windows (step := 24) (j := 903) batch8226Part010_window31_piece1806 batch8226Part010_window31_piece1807))
private theorem batch8226Part010_through31 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 420 32 = true := Projected.grow batch8226Part010_through30 batch8226Part010_window31
private theorem batch8226Part010_window32_piece1808 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1808=true := by kernel_check_true
private theorem batch8226Part010_window32_piece1809 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1809=true := by kernel_check_true
private theorem batch8226Part010_window32_piece1810 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1810=true := by kernel_check_true
private theorem batch8226Part010_window32_piece1811 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1811=true := by kernel_check_true
private theorem batch8226Part010_window32 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 452 = true :=
  (join_windows (step := 48) (j := 452) (join_windows (step := 24) (j := 904) batch8226Part010_window32_piece1808 batch8226Part010_window32_piece1809) (join_windows (step := 24) (j := 905) batch8226Part010_window32_piece1810 batch8226Part010_window32_piece1811))
private theorem batch8226Part010_through32 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 420 33 = true := Projected.grow batch8226Part010_through31 batch8226Part010_window32
private theorem batch8226Part010_window33_piece1812 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1812=true := by kernel_check_true
private theorem batch8226Part010_window33_piece1813 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1813=true := by kernel_check_true
private theorem batch8226Part010_window33_piece1814 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1814=true := by kernel_check_true
private theorem batch8226Part010_window33_piece1815 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1815=true := by kernel_check_true
private theorem batch8226Part010_window33 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 453 = true :=
  (join_windows (step := 48) (j := 453) (join_windows (step := 24) (j := 906) batch8226Part010_window33_piece1812 batch8226Part010_window33_piece1813) (join_windows (step := 24) (j := 907) batch8226Part010_window33_piece1814 batch8226Part010_window33_piece1815))
private theorem batch8226Part010_through33 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 420 34 = true := Projected.grow batch8226Part010_through32 batch8226Part010_window33
private theorem batch8226Part010_window34_piece1816 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1816=true := by kernel_check_true
private theorem batch8226Part010_window34_piece1817 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1817=true := by kernel_check_true
private theorem batch8226Part010_window34_piece1818 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1818=true := by kernel_check_true
private theorem batch8226Part010_window34_piece1819 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1819=true := by kernel_check_true
private theorem batch8226Part010_window34 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 454 = true :=
  (join_windows (step := 48) (j := 454) (join_windows (step := 24) (j := 908) batch8226Part010_window34_piece1816 batch8226Part010_window34_piece1817) (join_windows (step := 24) (j := 909) batch8226Part010_window34_piece1818 batch8226Part010_window34_piece1819))
private theorem batch8226Part010_through34 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 420 35 = true := Projected.grow batch8226Part010_through33 batch8226Part010_window34
private theorem batch8226Part010_window35_piece1820 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1820=true := by kernel_check_true
private theorem batch8226Part010_window35_piece1821 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1821=true := by kernel_check_true
private theorem batch8226Part010_window35_piece1822 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1822=true := by kernel_check_true
private theorem batch8226Part010_window35_piece1823 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1823=true := by kernel_check_true
private theorem batch8226Part010_window35 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 455 = true :=
  (join_windows (step := 48) (j := 455) (join_windows (step := 24) (j := 910) batch8226Part010_window35_piece1820 batch8226Part010_window35_piece1821) (join_windows (step := 24) (j := 911) batch8226Part010_window35_piece1822 batch8226Part010_window35_piece1823))
private theorem batch8226Part010_through35 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 420 36 = true := Projected.grow batch8226Part010_through34 batch8226Part010_window35
private theorem batch8226Part010_window36_piece1824 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1824=true := by kernel_check_true
private theorem batch8226Part010_window36_piece1825 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1825=true := by kernel_check_true
private theorem batch8226Part010_window36_piece1826 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1826=true := by kernel_check_true
private theorem batch8226Part010_window36_piece1827 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1827=true := by kernel_check_true
private theorem batch8226Part010_window36 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 456 = true :=
  (join_windows (step := 48) (j := 456) (join_windows (step := 24) (j := 912) batch8226Part010_window36_piece1824 batch8226Part010_window36_piece1825) (join_windows (step := 24) (j := 913) batch8226Part010_window36_piece1826 batch8226Part010_window36_piece1827))
private theorem batch8226Part010_through36 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 420 37 = true := Projected.grow batch8226Part010_through35 batch8226Part010_window36
private theorem batch8226Part010_window37_piece1828 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1828=true := by kernel_check_true
private theorem batch8226Part010_window37_piece1829 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1829=true := by kernel_check_true
private theorem batch8226Part010_window37_piece1830 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1830=true := by kernel_check_true
private theorem batch8226Part010_window37_piece1831 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1831=true := by kernel_check_true
private theorem batch8226Part010_window37 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 457 = true :=
  (join_windows (step := 48) (j := 457) (join_windows (step := 24) (j := 914) batch8226Part010_window37_piece1828 batch8226Part010_window37_piece1829) (join_windows (step := 24) (j := 915) batch8226Part010_window37_piece1830 batch8226Part010_window37_piece1831))
private theorem batch8226Part010_through37 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 420 38 = true := Projected.grow batch8226Part010_through36 batch8226Part010_window37
private theorem batch8226Part010_window38_piece1832 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1832=true := by kernel_check_true
private theorem batch8226Part010_window38_piece1833 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1833=true := by kernel_check_true
private theorem batch8226Part010_window38_piece1834 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1834=true := by kernel_check_true
private theorem batch8226Part010_window38_piece1835 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1835=true := by kernel_check_true
private theorem batch8226Part010_window38 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 458 = true :=
  (join_windows (step := 48) (j := 458) (join_windows (step := 24) (j := 916) batch8226Part010_window38_piece1832 batch8226Part010_window38_piece1833) (join_windows (step := 24) (j := 917) batch8226Part010_window38_piece1834 batch8226Part010_window38_piece1835))
private theorem batch8226Part010_through38 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 420 39 = true := Projected.grow batch8226Part010_through37 batch8226Part010_window38
private theorem batch8226Part010_window39_piece1836 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1836=true := by kernel_check_true
private theorem batch8226Part010_window39_piece1837 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1837=true := by kernel_check_true
private theorem batch8226Part010_window39_piece1838 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1838=true := by kernel_check_true
private theorem batch8226Part010_window39_piece1839 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1839=true := by kernel_check_true
private theorem batch8226Part010_window39 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 459 = true :=
  (join_windows (step := 48) (j := 459) (join_windows (step := 24) (j := 918) batch8226Part010_window39_piece1836 batch8226Part010_window39_piece1837) (join_windows (step := 24) (j := 919) batch8226Part010_window39_piece1838 batch8226Part010_window39_piece1839))
private theorem batch8226Part010_through39 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 420 40 = true := Projected.grow batch8226Part010_through38 batch8226Part010_window39
private theorem batch8226Part010_window40_piece1840 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1840=true := by kernel_check_true
private theorem batch8226Part010_window40_piece1841 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1841=true := by kernel_check_true
private theorem batch8226Part010_window40_piece1842 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1842=true := by kernel_check_true
private theorem batch8226Part010_window40_piece1843 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1843=true := by kernel_check_true
private theorem batch8226Part010_window40 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 460 = true :=
  (join_windows (step := 48) (j := 460) (join_windows (step := 24) (j := 920) batch8226Part010_window40_piece1840 batch8226Part010_window40_piece1841) (join_windows (step := 24) (j := 921) batch8226Part010_window40_piece1842 batch8226Part010_window40_piece1843))
private theorem batch8226Part010_through40 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 420 41 = true := Projected.grow batch8226Part010_through39 batch8226Part010_window40
private theorem batch8226Part010_window41_piece1844 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1844=true := by kernel_check_true
private theorem batch8226Part010_window41_piece1845 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1845=true := by kernel_check_true
private theorem batch8226Part010_window41_piece1846 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1846=true := by kernel_check_true
private theorem batch8226Part010_window41_piece1847 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1847=true := by kernel_check_true
private theorem batch8226Part010_window41 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 461 = true :=
  (join_windows (step := 48) (j := 461) (join_windows (step := 24) (j := 922) batch8226Part010_window41_piece1844 batch8226Part010_window41_piece1845) (join_windows (step := 24) (j := 923) batch8226Part010_window41_piece1846 batch8226Part010_window41_piece1847))
private theorem batch8226Part010_through41 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 420 42 = true := Projected.grow batch8226Part010_through40 batch8226Part010_window41
theorem batch8226Part010 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 420 42 = true := batch8226Part010_through41

end Levine.BookPair.IntegerChecks
