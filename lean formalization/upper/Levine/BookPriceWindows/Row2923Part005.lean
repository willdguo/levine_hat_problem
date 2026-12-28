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


private theorem batch2923Part005_initial : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 210 0 = true := rfl
private theorem batch2923Part005_window0_piece1680 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1680=true := by kernel_check_true
private theorem batch2923Part005_window0_piece1681 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1681=true := by kernel_check_true
private theorem batch2923Part005_window0_piece1682 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1682=true := by kernel_check_true
private theorem batch2923Part005_window0_piece1683 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1683=true := by kernel_check_true
private theorem batch2923Part005_window0_piece1684 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1684=true := by kernel_check_true
private theorem batch2923Part005_window0_piece1685 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1685=true := by kernel_check_true
private theorem batch2923Part005_window0_piece1686 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1686=true := by kernel_check_true
private theorem batch2923Part005_window0_piece1687 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1687=true := by kernel_check_true
private theorem batch2923Part005_window0 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 210 = true :=
  (join_windows (step := 48) (j := 210) (join_windows (step := 24) (j := 420) (join_windows (step := 12) (j := 840) batch2923Part005_window0_piece1680 batch2923Part005_window0_piece1681) (join_windows (step := 12) (j := 841) batch2923Part005_window0_piece1682 batch2923Part005_window0_piece1683)) (join_windows (step := 24) (j := 421) (join_windows (step := 12) (j := 842) batch2923Part005_window0_piece1684 batch2923Part005_window0_piece1685) (join_windows (step := 12) (j := 843) batch2923Part005_window0_piece1686 batch2923Part005_window0_piece1687)))
private theorem batch2923Part005_through0 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 210 1 = true := Projected.grow batch2923Part005_initial batch2923Part005_window0
private theorem batch2923Part005_window1_piece1688 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1688=true := by kernel_check_true
private theorem batch2923Part005_window1_piece1689 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1689=true := by kernel_check_true
private theorem batch2923Part005_window1_piece1690 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1690=true := by kernel_check_true
private theorem batch2923Part005_window1_piece1691 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1691=true := by kernel_check_true
private theorem batch2923Part005_window1_piece1692 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1692=true := by kernel_check_true
private theorem batch2923Part005_window1_piece1693 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1693=true := by kernel_check_true
private theorem batch2923Part005_window1_piece1694 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1694=true := by kernel_check_true
private theorem batch2923Part005_window1_piece1695 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1695=true := by kernel_check_true
private theorem batch2923Part005_window1 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 211 = true :=
  (join_windows (step := 48) (j := 211) (join_windows (step := 24) (j := 422) (join_windows (step := 12) (j := 844) batch2923Part005_window1_piece1688 batch2923Part005_window1_piece1689) (join_windows (step := 12) (j := 845) batch2923Part005_window1_piece1690 batch2923Part005_window1_piece1691)) (join_windows (step := 24) (j := 423) (join_windows (step := 12) (j := 846) batch2923Part005_window1_piece1692 batch2923Part005_window1_piece1693) (join_windows (step := 12) (j := 847) batch2923Part005_window1_piece1694 batch2923Part005_window1_piece1695)))
private theorem batch2923Part005_through1 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 210 2 = true := Projected.grow batch2923Part005_through0 batch2923Part005_window1
private theorem batch2923Part005_window2_piece1696 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1696=true := by kernel_check_true
private theorem batch2923Part005_window2_piece1697 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1697=true := by kernel_check_true
private theorem batch2923Part005_window2_piece1698 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1698=true := by kernel_check_true
private theorem batch2923Part005_window2_piece1699 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1699=true := by kernel_check_true
private theorem batch2923Part005_window2_piece1700 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1700=true := by kernel_check_true
private theorem batch2923Part005_window2_piece1701 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1701=true := by kernel_check_true
private theorem batch2923Part005_window2_piece1702 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1702=true := by kernel_check_true
private theorem batch2923Part005_window2_piece1703 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1703=true := by kernel_check_true
private theorem batch2923Part005_window2 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 212 = true :=
  (join_windows (step := 48) (j := 212) (join_windows (step := 24) (j := 424) (join_windows (step := 12) (j := 848) batch2923Part005_window2_piece1696 batch2923Part005_window2_piece1697) (join_windows (step := 12) (j := 849) batch2923Part005_window2_piece1698 batch2923Part005_window2_piece1699)) (join_windows (step := 24) (j := 425) (join_windows (step := 12) (j := 850) batch2923Part005_window2_piece1700 batch2923Part005_window2_piece1701) (join_windows (step := 12) (j := 851) batch2923Part005_window2_piece1702 batch2923Part005_window2_piece1703)))
private theorem batch2923Part005_through2 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 210 3 = true := Projected.grow batch2923Part005_through1 batch2923Part005_window2
private theorem batch2923Part005_window3_piece1704 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1704=true := by kernel_check_true
private theorem batch2923Part005_window3_piece1705 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1705=true := by kernel_check_true
private theorem batch2923Part005_window3_piece1706 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1706=true := by kernel_check_true
private theorem batch2923Part005_window3_piece1707 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1707=true := by kernel_check_true
private theorem batch2923Part005_window3_piece1708 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1708=true := by kernel_check_true
private theorem batch2923Part005_window3_piece1709 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1709=true := by kernel_check_true
private theorem batch2923Part005_window3_piece1710 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1710=true := by kernel_check_true
private theorem batch2923Part005_window3_piece1711 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1711=true := by kernel_check_true
private theorem batch2923Part005_window3 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 213 = true :=
  (join_windows (step := 48) (j := 213) (join_windows (step := 24) (j := 426) (join_windows (step := 12) (j := 852) batch2923Part005_window3_piece1704 batch2923Part005_window3_piece1705) (join_windows (step := 12) (j := 853) batch2923Part005_window3_piece1706 batch2923Part005_window3_piece1707)) (join_windows (step := 24) (j := 427) (join_windows (step := 12) (j := 854) batch2923Part005_window3_piece1708 batch2923Part005_window3_piece1709) (join_windows (step := 12) (j := 855) batch2923Part005_window3_piece1710 batch2923Part005_window3_piece1711)))
private theorem batch2923Part005_through3 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 210 4 = true := Projected.grow batch2923Part005_through2 batch2923Part005_window3
private theorem batch2923Part005_window4_piece1712 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1712=true := by kernel_check_true
private theorem batch2923Part005_window4_piece1713 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1713=true := by kernel_check_true
private theorem batch2923Part005_window4_piece1714 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1714=true := by kernel_check_true
private theorem batch2923Part005_window4_piece1715 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1715=true := by kernel_check_true
private theorem batch2923Part005_window4_piece1716 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1716=true := by kernel_check_true
private theorem batch2923Part005_window4_piece1717 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1717=true := by kernel_check_true
private theorem batch2923Part005_window4_piece1718 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1718=true := by kernel_check_true
private theorem batch2923Part005_window4_piece1719 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1719=true := by kernel_check_true
private theorem batch2923Part005_window4 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 214 = true :=
  (join_windows (step := 48) (j := 214) (join_windows (step := 24) (j := 428) (join_windows (step := 12) (j := 856) batch2923Part005_window4_piece1712 batch2923Part005_window4_piece1713) (join_windows (step := 12) (j := 857) batch2923Part005_window4_piece1714 batch2923Part005_window4_piece1715)) (join_windows (step := 24) (j := 429) (join_windows (step := 12) (j := 858) batch2923Part005_window4_piece1716 batch2923Part005_window4_piece1717) (join_windows (step := 12) (j := 859) batch2923Part005_window4_piece1718 batch2923Part005_window4_piece1719)))
private theorem batch2923Part005_through4 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 210 5 = true := Projected.grow batch2923Part005_through3 batch2923Part005_window4
private theorem batch2923Part005_window5_piece1720 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1720=true := by kernel_check_true
private theorem batch2923Part005_window5_piece1721 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1721=true := by kernel_check_true
private theorem batch2923Part005_window5_piece1722 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1722=true := by kernel_check_true
private theorem batch2923Part005_window5_piece1723 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1723=true := by kernel_check_true
private theorem batch2923Part005_window5_piece1724 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1724=true := by kernel_check_true
private theorem batch2923Part005_window5_piece1725 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1725=true := by kernel_check_true
private theorem batch2923Part005_window5_piece1726 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1726=true := by kernel_check_true
private theorem batch2923Part005_window5_piece1727 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1727=true := by kernel_check_true
private theorem batch2923Part005_window5 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 215 = true :=
  (join_windows (step := 48) (j := 215) (join_windows (step := 24) (j := 430) (join_windows (step := 12) (j := 860) batch2923Part005_window5_piece1720 batch2923Part005_window5_piece1721) (join_windows (step := 12) (j := 861) batch2923Part005_window5_piece1722 batch2923Part005_window5_piece1723)) (join_windows (step := 24) (j := 431) (join_windows (step := 12) (j := 862) batch2923Part005_window5_piece1724 batch2923Part005_window5_piece1725) (join_windows (step := 12) (j := 863) batch2923Part005_window5_piece1726 batch2923Part005_window5_piece1727)))
private theorem batch2923Part005_through5 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 210 6 = true := Projected.grow batch2923Part005_through4 batch2923Part005_window5
private theorem batch2923Part005_window6_piece1728 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1728=true := by kernel_check_true
private theorem batch2923Part005_window6_piece1729 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1729=true := by kernel_check_true
private theorem batch2923Part005_window6_piece1730 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1730=true := by kernel_check_true
private theorem batch2923Part005_window6_piece1731 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1731=true := by kernel_check_true
private theorem batch2923Part005_window6_piece1732 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1732=true := by kernel_check_true
private theorem batch2923Part005_window6_piece1733 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1733=true := by kernel_check_true
private theorem batch2923Part005_window6_piece1734 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1734=true := by kernel_check_true
private theorem batch2923Part005_window6_piece1735 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1735=true := by kernel_check_true
private theorem batch2923Part005_window6 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 216 = true :=
  (join_windows (step := 48) (j := 216) (join_windows (step := 24) (j := 432) (join_windows (step := 12) (j := 864) batch2923Part005_window6_piece1728 batch2923Part005_window6_piece1729) (join_windows (step := 12) (j := 865) batch2923Part005_window6_piece1730 batch2923Part005_window6_piece1731)) (join_windows (step := 24) (j := 433) (join_windows (step := 12) (j := 866) batch2923Part005_window6_piece1732 batch2923Part005_window6_piece1733) (join_windows (step := 12) (j := 867) batch2923Part005_window6_piece1734 batch2923Part005_window6_piece1735)))
private theorem batch2923Part005_through6 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 210 7 = true := Projected.grow batch2923Part005_through5 batch2923Part005_window6
private theorem batch2923Part005_window7_piece1736 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1736=true := by kernel_check_true
private theorem batch2923Part005_window7_piece1737 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1737=true := by kernel_check_true
private theorem batch2923Part005_window7_piece1738 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1738=true := by kernel_check_true
private theorem batch2923Part005_window7_piece1739 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1739=true := by kernel_check_true
private theorem batch2923Part005_window7_piece1740 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1740=true := by kernel_check_true
private theorem batch2923Part005_window7_piece1741 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1741=true := by kernel_check_true
private theorem batch2923Part005_window7_piece1742 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1742=true := by kernel_check_true
private theorem batch2923Part005_window7_piece1743 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1743=true := by kernel_check_true
private theorem batch2923Part005_window7 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 217 = true :=
  (join_windows (step := 48) (j := 217) (join_windows (step := 24) (j := 434) (join_windows (step := 12) (j := 868) batch2923Part005_window7_piece1736 batch2923Part005_window7_piece1737) (join_windows (step := 12) (j := 869) batch2923Part005_window7_piece1738 batch2923Part005_window7_piece1739)) (join_windows (step := 24) (j := 435) (join_windows (step := 12) (j := 870) batch2923Part005_window7_piece1740 batch2923Part005_window7_piece1741) (join_windows (step := 12) (j := 871) batch2923Part005_window7_piece1742 batch2923Part005_window7_piece1743)))
private theorem batch2923Part005_through7 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 210 8 = true := Projected.grow batch2923Part005_through6 batch2923Part005_window7
private theorem batch2923Part005_window8_piece1744 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1744=true := by kernel_check_true
private theorem batch2923Part005_window8_piece1745 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1745=true := by kernel_check_true
private theorem batch2923Part005_window8_piece1746 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1746=true := by kernel_check_true
private theorem batch2923Part005_window8_piece1747 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1747=true := by kernel_check_true
private theorem batch2923Part005_window8_piece1748 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1748=true := by kernel_check_true
private theorem batch2923Part005_window8_piece1749 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1749=true := by kernel_check_true
private theorem batch2923Part005_window8_piece1750 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1750=true := by kernel_check_true
private theorem batch2923Part005_window8_piece1751 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1751=true := by kernel_check_true
private theorem batch2923Part005_window8 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 218 = true :=
  (join_windows (step := 48) (j := 218) (join_windows (step := 24) (j := 436) (join_windows (step := 12) (j := 872) batch2923Part005_window8_piece1744 batch2923Part005_window8_piece1745) (join_windows (step := 12) (j := 873) batch2923Part005_window8_piece1746 batch2923Part005_window8_piece1747)) (join_windows (step := 24) (j := 437) (join_windows (step := 12) (j := 874) batch2923Part005_window8_piece1748 batch2923Part005_window8_piece1749) (join_windows (step := 12) (j := 875) batch2923Part005_window8_piece1750 batch2923Part005_window8_piece1751)))
private theorem batch2923Part005_through8 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 210 9 = true := Projected.grow batch2923Part005_through7 batch2923Part005_window8
private theorem batch2923Part005_window9_piece1752 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1752=true := by kernel_check_true
private theorem batch2923Part005_window9_piece1753 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1753=true := by kernel_check_true
private theorem batch2923Part005_window9_piece1754 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1754=true := by kernel_check_true
private theorem batch2923Part005_window9_piece1755 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1755=true := by kernel_check_true
private theorem batch2923Part005_window9_piece1756 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1756=true := by kernel_check_true
private theorem batch2923Part005_window9_piece1757 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1757=true := by kernel_check_true
private theorem batch2923Part005_window9_piece1758 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1758=true := by kernel_check_true
private theorem batch2923Part005_window9_piece1759 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1759=true := by kernel_check_true
private theorem batch2923Part005_window9 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 219 = true :=
  (join_windows (step := 48) (j := 219) (join_windows (step := 24) (j := 438) (join_windows (step := 12) (j := 876) batch2923Part005_window9_piece1752 batch2923Part005_window9_piece1753) (join_windows (step := 12) (j := 877) batch2923Part005_window9_piece1754 batch2923Part005_window9_piece1755)) (join_windows (step := 24) (j := 439) (join_windows (step := 12) (j := 878) batch2923Part005_window9_piece1756 batch2923Part005_window9_piece1757) (join_windows (step := 12) (j := 879) batch2923Part005_window9_piece1758 batch2923Part005_window9_piece1759)))
private theorem batch2923Part005_through9 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 210 10 = true := Projected.grow batch2923Part005_through8 batch2923Part005_window9
private theorem batch2923Part005_window10_piece1760 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1760=true := by kernel_check_true
private theorem batch2923Part005_window10_piece1761 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1761=true := by kernel_check_true
private theorem batch2923Part005_window10_piece1762 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1762=true := by kernel_check_true
private theorem batch2923Part005_window10_piece1763 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1763=true := by kernel_check_true
private theorem batch2923Part005_window10_piece1764 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1764=true := by kernel_check_true
private theorem batch2923Part005_window10_piece1765 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1765=true := by kernel_check_true
private theorem batch2923Part005_window10_piece1766 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1766=true := by kernel_check_true
private theorem batch2923Part005_window10_piece1767 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1767=true := by kernel_check_true
private theorem batch2923Part005_window10 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 220 = true :=
  (join_windows (step := 48) (j := 220) (join_windows (step := 24) (j := 440) (join_windows (step := 12) (j := 880) batch2923Part005_window10_piece1760 batch2923Part005_window10_piece1761) (join_windows (step := 12) (j := 881) batch2923Part005_window10_piece1762 batch2923Part005_window10_piece1763)) (join_windows (step := 24) (j := 441) (join_windows (step := 12) (j := 882) batch2923Part005_window10_piece1764 batch2923Part005_window10_piece1765) (join_windows (step := 12) (j := 883) batch2923Part005_window10_piece1766 batch2923Part005_window10_piece1767)))
private theorem batch2923Part005_through10 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 210 11 = true := Projected.grow batch2923Part005_through9 batch2923Part005_window10
private theorem batch2923Part005_window11_piece1768 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1768=true := by kernel_check_true
private theorem batch2923Part005_window11_piece1769 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1769=true := by kernel_check_true
private theorem batch2923Part005_window11_piece1770 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1770=true := by kernel_check_true
private theorem batch2923Part005_window11_piece1771 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1771=true := by kernel_check_true
private theorem batch2923Part005_window11_piece1772 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1772=true := by kernel_check_true
private theorem batch2923Part005_window11_piece1773 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1773=true := by kernel_check_true
private theorem batch2923Part005_window11_piece1774 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1774=true := by kernel_check_true
private theorem batch2923Part005_window11_piece1775 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1775=true := by kernel_check_true
private theorem batch2923Part005_window11 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 221 = true :=
  (join_windows (step := 48) (j := 221) (join_windows (step := 24) (j := 442) (join_windows (step := 12) (j := 884) batch2923Part005_window11_piece1768 batch2923Part005_window11_piece1769) (join_windows (step := 12) (j := 885) batch2923Part005_window11_piece1770 batch2923Part005_window11_piece1771)) (join_windows (step := 24) (j := 443) (join_windows (step := 12) (j := 886) batch2923Part005_window11_piece1772 batch2923Part005_window11_piece1773) (join_windows (step := 12) (j := 887) batch2923Part005_window11_piece1774 batch2923Part005_window11_piece1775)))
private theorem batch2923Part005_through11 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 210 12 = true := Projected.grow batch2923Part005_through10 batch2923Part005_window11
private theorem batch2923Part005_window12_piece1776 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1776=true := by kernel_check_true
private theorem batch2923Part005_window12_piece1777 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1777=true := by kernel_check_true
private theorem batch2923Part005_window12_piece1778 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1778=true := by kernel_check_true
private theorem batch2923Part005_window12_piece1779 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1779=true := by kernel_check_true
private theorem batch2923Part005_window12_piece1780 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1780=true := by kernel_check_true
private theorem batch2923Part005_window12_piece1781 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1781=true := by kernel_check_true
private theorem batch2923Part005_window12_piece1782 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1782=true := by kernel_check_true
private theorem batch2923Part005_window12_piece1783 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1783=true := by kernel_check_true
private theorem batch2923Part005_window12 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 222 = true :=
  (join_windows (step := 48) (j := 222) (join_windows (step := 24) (j := 444) (join_windows (step := 12) (j := 888) batch2923Part005_window12_piece1776 batch2923Part005_window12_piece1777) (join_windows (step := 12) (j := 889) batch2923Part005_window12_piece1778 batch2923Part005_window12_piece1779)) (join_windows (step := 24) (j := 445) (join_windows (step := 12) (j := 890) batch2923Part005_window12_piece1780 batch2923Part005_window12_piece1781) (join_windows (step := 12) (j := 891) batch2923Part005_window12_piece1782 batch2923Part005_window12_piece1783)))
private theorem batch2923Part005_through12 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 210 13 = true := Projected.grow batch2923Part005_through11 batch2923Part005_window12
private theorem batch2923Part005_window13_piece1784 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1784=true := by kernel_check_true
private theorem batch2923Part005_window13_piece1785 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1785=true := by kernel_check_true
private theorem batch2923Part005_window13_piece1786 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1786=true := by kernel_check_true
private theorem batch2923Part005_window13_piece1787 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1787=true := by kernel_check_true
private theorem batch2923Part005_window13_piece1788 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1788=true := by kernel_check_true
private theorem batch2923Part005_window13_piece1789 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1789=true := by kernel_check_true
private theorem batch2923Part005_window13_piece1790 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1790=true := by kernel_check_true
private theorem batch2923Part005_window13_piece1791 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1791=true := by kernel_check_true
private theorem batch2923Part005_window13 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 223 = true :=
  (join_windows (step := 48) (j := 223) (join_windows (step := 24) (j := 446) (join_windows (step := 12) (j := 892) batch2923Part005_window13_piece1784 batch2923Part005_window13_piece1785) (join_windows (step := 12) (j := 893) batch2923Part005_window13_piece1786 batch2923Part005_window13_piece1787)) (join_windows (step := 24) (j := 447) (join_windows (step := 12) (j := 894) batch2923Part005_window13_piece1788 batch2923Part005_window13_piece1789) (join_windows (step := 12) (j := 895) batch2923Part005_window13_piece1790 batch2923Part005_window13_piece1791)))
private theorem batch2923Part005_through13 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 210 14 = true := Projected.grow batch2923Part005_through12 batch2923Part005_window13
private theorem batch2923Part005_window14_piece1792 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1792=true := by kernel_check_true
private theorem batch2923Part005_window14_piece1793 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1793=true := by kernel_check_true
private theorem batch2923Part005_window14_piece1794 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1794=true := by kernel_check_true
private theorem batch2923Part005_window14_piece1795 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1795=true := by kernel_check_true
private theorem batch2923Part005_window14_piece1796 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1796=true := by kernel_check_true
private theorem batch2923Part005_window14_piece1797 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1797=true := by kernel_check_true
private theorem batch2923Part005_window14_piece1798 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1798=true := by kernel_check_true
private theorem batch2923Part005_window14_piece1799 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1799=true := by kernel_check_true
private theorem batch2923Part005_window14 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 224 = true :=
  (join_windows (step := 48) (j := 224) (join_windows (step := 24) (j := 448) (join_windows (step := 12) (j := 896) batch2923Part005_window14_piece1792 batch2923Part005_window14_piece1793) (join_windows (step := 12) (j := 897) batch2923Part005_window14_piece1794 batch2923Part005_window14_piece1795)) (join_windows (step := 24) (j := 449) (join_windows (step := 12) (j := 898) batch2923Part005_window14_piece1796 batch2923Part005_window14_piece1797) (join_windows (step := 12) (j := 899) batch2923Part005_window14_piece1798 batch2923Part005_window14_piece1799)))
private theorem batch2923Part005_through14 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 210 15 = true := Projected.grow batch2923Part005_through13 batch2923Part005_window14
private theorem batch2923Part005_window15_piece1800 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1800=true := by kernel_check_true
private theorem batch2923Part005_window15_piece1801 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1801=true := by kernel_check_true
private theorem batch2923Part005_window15_piece1802 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1802=true := by kernel_check_true
private theorem batch2923Part005_window15_piece1803 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1803=true := by kernel_check_true
private theorem batch2923Part005_window15_piece1804 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1804=true := by kernel_check_true
private theorem batch2923Part005_window15_piece1805 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1805=true := by kernel_check_true
private theorem batch2923Part005_window15_piece1806 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1806=true := by kernel_check_true
private theorem batch2923Part005_window15_piece1807 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1807=true := by kernel_check_true
private theorem batch2923Part005_window15 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 225 = true :=
  (join_windows (step := 48) (j := 225) (join_windows (step := 24) (j := 450) (join_windows (step := 12) (j := 900) batch2923Part005_window15_piece1800 batch2923Part005_window15_piece1801) (join_windows (step := 12) (j := 901) batch2923Part005_window15_piece1802 batch2923Part005_window15_piece1803)) (join_windows (step := 24) (j := 451) (join_windows (step := 12) (j := 902) batch2923Part005_window15_piece1804 batch2923Part005_window15_piece1805) (join_windows (step := 12) (j := 903) batch2923Part005_window15_piece1806 batch2923Part005_window15_piece1807)))
private theorem batch2923Part005_through15 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 210 16 = true := Projected.grow batch2923Part005_through14 batch2923Part005_window15
private theorem batch2923Part005_window16_piece1808 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1808=true := by kernel_check_true
private theorem batch2923Part005_window16_piece1809 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1809=true := by kernel_check_true
private theorem batch2923Part005_window16_piece1810 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1810=true := by kernel_check_true
private theorem batch2923Part005_window16_piece1811 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1811=true := by kernel_check_true
private theorem batch2923Part005_window16_piece1812 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1812=true := by kernel_check_true
private theorem batch2923Part005_window16_piece1813 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1813=true := by kernel_check_true
private theorem batch2923Part005_window16_piece1814 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1814=true := by kernel_check_true
private theorem batch2923Part005_window16_piece1815 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1815=true := by kernel_check_true
private theorem batch2923Part005_window16 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 226 = true :=
  (join_windows (step := 48) (j := 226) (join_windows (step := 24) (j := 452) (join_windows (step := 12) (j := 904) batch2923Part005_window16_piece1808 batch2923Part005_window16_piece1809) (join_windows (step := 12) (j := 905) batch2923Part005_window16_piece1810 batch2923Part005_window16_piece1811)) (join_windows (step := 24) (j := 453) (join_windows (step := 12) (j := 906) batch2923Part005_window16_piece1812 batch2923Part005_window16_piece1813) (join_windows (step := 12) (j := 907) batch2923Part005_window16_piece1814 batch2923Part005_window16_piece1815)))
private theorem batch2923Part005_through16 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 210 17 = true := Projected.grow batch2923Part005_through15 batch2923Part005_window16
private theorem batch2923Part005_window17_piece1816 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1816=true := by kernel_check_true
private theorem batch2923Part005_window17_piece1817 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1817=true := by kernel_check_true
private theorem batch2923Part005_window17_piece1818 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1818=true := by kernel_check_true
private theorem batch2923Part005_window17_piece1819 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1819=true := by kernel_check_true
private theorem batch2923Part005_window17_piece1820 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1820=true := by kernel_check_true
private theorem batch2923Part005_window17_piece1821 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1821=true := by kernel_check_true
private theorem batch2923Part005_window17_piece1822 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1822=true := by kernel_check_true
private theorem batch2923Part005_window17_piece1823 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1823=true := by kernel_check_true
private theorem batch2923Part005_window17 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 227 = true :=
  (join_windows (step := 48) (j := 227) (join_windows (step := 24) (j := 454) (join_windows (step := 12) (j := 908) batch2923Part005_window17_piece1816 batch2923Part005_window17_piece1817) (join_windows (step := 12) (j := 909) batch2923Part005_window17_piece1818 batch2923Part005_window17_piece1819)) (join_windows (step := 24) (j := 455) (join_windows (step := 12) (j := 910) batch2923Part005_window17_piece1820 batch2923Part005_window17_piece1821) (join_windows (step := 12) (j := 911) batch2923Part005_window17_piece1822 batch2923Part005_window17_piece1823)))
private theorem batch2923Part005_through17 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 210 18 = true := Projected.grow batch2923Part005_through16 batch2923Part005_window17
private theorem batch2923Part005_window18_piece1824 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1824=true := by kernel_check_true
private theorem batch2923Part005_window18_piece1825 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1825=true := by kernel_check_true
private theorem batch2923Part005_window18_piece1826 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1826=true := by kernel_check_true
private theorem batch2923Part005_window18_piece1827 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1827=true := by kernel_check_true
private theorem batch2923Part005_window18_piece1828 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1828=true := by kernel_check_true
private theorem batch2923Part005_window18_piece1829 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1829=true := by kernel_check_true
private theorem batch2923Part005_window18_piece1830 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1830=true := by kernel_check_true
private theorem batch2923Part005_window18_piece1831 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1831=true := by kernel_check_true
private theorem batch2923Part005_window18 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 228 = true :=
  (join_windows (step := 48) (j := 228) (join_windows (step := 24) (j := 456) (join_windows (step := 12) (j := 912) batch2923Part005_window18_piece1824 batch2923Part005_window18_piece1825) (join_windows (step := 12) (j := 913) batch2923Part005_window18_piece1826 batch2923Part005_window18_piece1827)) (join_windows (step := 24) (j := 457) (join_windows (step := 12) (j := 914) batch2923Part005_window18_piece1828 batch2923Part005_window18_piece1829) (join_windows (step := 12) (j := 915) batch2923Part005_window18_piece1830 batch2923Part005_window18_piece1831)))
private theorem batch2923Part005_through18 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 210 19 = true := Projected.grow batch2923Part005_through17 batch2923Part005_window18
private theorem batch2923Part005_window19_piece1832 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1832=true := by kernel_check_true
private theorem batch2923Part005_window19_piece1833 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1833=true := by kernel_check_true
private theorem batch2923Part005_window19_piece1834 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1834=true := by kernel_check_true
private theorem batch2923Part005_window19_piece1835 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1835=true := by kernel_check_true
private theorem batch2923Part005_window19_piece1836 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1836=true := by kernel_check_true
private theorem batch2923Part005_window19_piece1837 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1837=true := by kernel_check_true
private theorem batch2923Part005_window19_piece1838 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1838=true := by kernel_check_true
private theorem batch2923Part005_window19_piece1839 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1839=true := by kernel_check_true
private theorem batch2923Part005_window19 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 229 = true :=
  (join_windows (step := 48) (j := 229) (join_windows (step := 24) (j := 458) (join_windows (step := 12) (j := 916) batch2923Part005_window19_piece1832 batch2923Part005_window19_piece1833) (join_windows (step := 12) (j := 917) batch2923Part005_window19_piece1834 batch2923Part005_window19_piece1835)) (join_windows (step := 24) (j := 459) (join_windows (step := 12) (j := 918) batch2923Part005_window19_piece1836 batch2923Part005_window19_piece1837) (join_windows (step := 12) (j := 919) batch2923Part005_window19_piece1838 batch2923Part005_window19_piece1839)))
private theorem batch2923Part005_through19 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 210 20 = true := Projected.grow batch2923Part005_through18 batch2923Part005_window19
private theorem batch2923Part005_window20_piece1840 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1840=true := by kernel_check_true
private theorem batch2923Part005_window20_piece1841 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1841=true := by kernel_check_true
private theorem batch2923Part005_window20_piece1842 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1842=true := by kernel_check_true
private theorem batch2923Part005_window20_piece1843 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1843=true := by kernel_check_true
private theorem batch2923Part005_window20_piece1844 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1844=true := by kernel_check_true
private theorem batch2923Part005_window20_piece1845 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1845=true := by kernel_check_true
private theorem batch2923Part005_window20_piece1846 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1846=true := by kernel_check_true
private theorem batch2923Part005_window20_piece1847 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1847=true := by kernel_check_true
private theorem batch2923Part005_window20 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 230 = true :=
  (join_windows (step := 48) (j := 230) (join_windows (step := 24) (j := 460) (join_windows (step := 12) (j := 920) batch2923Part005_window20_piece1840 batch2923Part005_window20_piece1841) (join_windows (step := 12) (j := 921) batch2923Part005_window20_piece1842 batch2923Part005_window20_piece1843)) (join_windows (step := 24) (j := 461) (join_windows (step := 12) (j := 922) batch2923Part005_window20_piece1844 batch2923Part005_window20_piece1845) (join_windows (step := 12) (j := 923) batch2923Part005_window20_piece1846 batch2923Part005_window20_piece1847)))
private theorem batch2923Part005_through20 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 210 21 = true := Projected.grow batch2923Part005_through19 batch2923Part005_window20
private theorem batch2923Part005_window21_piece1848 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1848=true := by kernel_check_true
private theorem batch2923Part005_window21_piece1849 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1849=true := by kernel_check_true
private theorem batch2923Part005_window21_piece1850 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1850=true := by kernel_check_true
private theorem batch2923Part005_window21_piece1851 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1851=true := by kernel_check_true
private theorem batch2923Part005_window21_piece1852 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1852=true := by kernel_check_true
private theorem batch2923Part005_window21_piece1853 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1853=true := by kernel_check_true
private theorem batch2923Part005_window21_piece1854 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1854=true := by kernel_check_true
private theorem batch2923Part005_window21_piece1855 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1855=true := by kernel_check_true
private theorem batch2923Part005_window21 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 231 = true :=
  (join_windows (step := 48) (j := 231) (join_windows (step := 24) (j := 462) (join_windows (step := 12) (j := 924) batch2923Part005_window21_piece1848 batch2923Part005_window21_piece1849) (join_windows (step := 12) (j := 925) batch2923Part005_window21_piece1850 batch2923Part005_window21_piece1851)) (join_windows (step := 24) (j := 463) (join_windows (step := 12) (j := 926) batch2923Part005_window21_piece1852 batch2923Part005_window21_piece1853) (join_windows (step := 12) (j := 927) batch2923Part005_window21_piece1854 batch2923Part005_window21_piece1855)))
private theorem batch2923Part005_through21 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 210 22 = true := Projected.grow batch2923Part005_through20 batch2923Part005_window21
private theorem batch2923Part005_window22_piece1856 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1856=true := by kernel_check_true
private theorem batch2923Part005_window22_piece1857 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1857=true := by kernel_check_true
private theorem batch2923Part005_window22_piece1858 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1858=true := by kernel_check_true
private theorem batch2923Part005_window22_piece1859 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1859=true := by kernel_check_true
private theorem batch2923Part005_window22_piece1860 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1860=true := by kernel_check_true
private theorem batch2923Part005_window22_piece1861 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1861=true := by kernel_check_true
private theorem batch2923Part005_window22_piece1862 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1862=true := by kernel_check_true
private theorem batch2923Part005_window22_piece1863 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1863=true := by kernel_check_true
private theorem batch2923Part005_window22 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 232 = true :=
  (join_windows (step := 48) (j := 232) (join_windows (step := 24) (j := 464) (join_windows (step := 12) (j := 928) batch2923Part005_window22_piece1856 batch2923Part005_window22_piece1857) (join_windows (step := 12) (j := 929) batch2923Part005_window22_piece1858 batch2923Part005_window22_piece1859)) (join_windows (step := 24) (j := 465) (join_windows (step := 12) (j := 930) batch2923Part005_window22_piece1860 batch2923Part005_window22_piece1861) (join_windows (step := 12) (j := 931) batch2923Part005_window22_piece1862 batch2923Part005_window22_piece1863)))
private theorem batch2923Part005_through22 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 210 23 = true := Projected.grow batch2923Part005_through21 batch2923Part005_window22
private theorem batch2923Part005_window23_piece1864 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1864=true := by kernel_check_true
private theorem batch2923Part005_window23_piece1865 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1865=true := by kernel_check_true
private theorem batch2923Part005_window23_piece1866 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1866=true := by kernel_check_true
private theorem batch2923Part005_window23_piece1867 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1867=true := by kernel_check_true
private theorem batch2923Part005_window23_piece1868 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1868=true := by kernel_check_true
private theorem batch2923Part005_window23_piece1869 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1869=true := by kernel_check_true
private theorem batch2923Part005_window23_piece1870 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1870=true := by kernel_check_true
private theorem batch2923Part005_window23_piece1871 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1871=true := by kernel_check_true
private theorem batch2923Part005_window23 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 233 = true :=
  (join_windows (step := 48) (j := 233) (join_windows (step := 24) (j := 466) (join_windows (step := 12) (j := 932) batch2923Part005_window23_piece1864 batch2923Part005_window23_piece1865) (join_windows (step := 12) (j := 933) batch2923Part005_window23_piece1866 batch2923Part005_window23_piece1867)) (join_windows (step := 24) (j := 467) (join_windows (step := 12) (j := 934) batch2923Part005_window23_piece1868 batch2923Part005_window23_piece1869) (join_windows (step := 12) (j := 935) batch2923Part005_window23_piece1870 batch2923Part005_window23_piece1871)))
private theorem batch2923Part005_through23 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 210 24 = true := Projected.grow batch2923Part005_through22 batch2923Part005_window23
private theorem batch2923Part005_window24_piece1872 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1872=true := by kernel_check_true
private theorem batch2923Part005_window24_piece1873 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1873=true := by kernel_check_true
private theorem batch2923Part005_window24_piece1874 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1874=true := by kernel_check_true
private theorem batch2923Part005_window24_piece1875 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1875=true := by kernel_check_true
private theorem batch2923Part005_window24_piece1876 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1876=true := by kernel_check_true
private theorem batch2923Part005_window24_piece1877 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1877=true := by kernel_check_true
private theorem batch2923Part005_window24_piece1878 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1878=true := by kernel_check_true
private theorem batch2923Part005_window24_piece1879 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1879=true := by kernel_check_true
private theorem batch2923Part005_window24 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 234 = true :=
  (join_windows (step := 48) (j := 234) (join_windows (step := 24) (j := 468) (join_windows (step := 12) (j := 936) batch2923Part005_window24_piece1872 batch2923Part005_window24_piece1873) (join_windows (step := 12) (j := 937) batch2923Part005_window24_piece1874 batch2923Part005_window24_piece1875)) (join_windows (step := 24) (j := 469) (join_windows (step := 12) (j := 938) batch2923Part005_window24_piece1876 batch2923Part005_window24_piece1877) (join_windows (step := 12) (j := 939) batch2923Part005_window24_piece1878 batch2923Part005_window24_piece1879)))
private theorem batch2923Part005_through24 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 210 25 = true := Projected.grow batch2923Part005_through23 batch2923Part005_window24
private theorem batch2923Part005_window25_piece1880 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1880=true := by kernel_check_true
private theorem batch2923Part005_window25_piece1881 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1881=true := by kernel_check_true
private theorem batch2923Part005_window25_piece1882 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1882=true := by kernel_check_true
private theorem batch2923Part005_window25_piece1883 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1883=true := by kernel_check_true
private theorem batch2923Part005_window25_piece1884 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1884=true := by kernel_check_true
private theorem batch2923Part005_window25_piece1885 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1885=true := by kernel_check_true
private theorem batch2923Part005_window25_piece1886 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1886=true := by kernel_check_true
private theorem batch2923Part005_window25_piece1887 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1887=true := by kernel_check_true
private theorem batch2923Part005_window25 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 235 = true :=
  (join_windows (step := 48) (j := 235) (join_windows (step := 24) (j := 470) (join_windows (step := 12) (j := 940) batch2923Part005_window25_piece1880 batch2923Part005_window25_piece1881) (join_windows (step := 12) (j := 941) batch2923Part005_window25_piece1882 batch2923Part005_window25_piece1883)) (join_windows (step := 24) (j := 471) (join_windows (step := 12) (j := 942) batch2923Part005_window25_piece1884 batch2923Part005_window25_piece1885) (join_windows (step := 12) (j := 943) batch2923Part005_window25_piece1886 batch2923Part005_window25_piece1887)))
private theorem batch2923Part005_through25 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 210 26 = true := Projected.grow batch2923Part005_through24 batch2923Part005_window25
private theorem batch2923Part005_window26_piece1888 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1888=true := by kernel_check_true
private theorem batch2923Part005_window26_piece1889 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1889=true := by kernel_check_true
private theorem batch2923Part005_window26_piece1890 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1890=true := by kernel_check_true
private theorem batch2923Part005_window26_piece1891 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1891=true := by kernel_check_true
private theorem batch2923Part005_window26_piece1892 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1892=true := by kernel_check_true
private theorem batch2923Part005_window26_piece1893 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1893=true := by kernel_check_true
private theorem batch2923Part005_window26_piece1894 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1894=true := by kernel_check_true
private theorem batch2923Part005_window26_piece1895 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1895=true := by kernel_check_true
private theorem batch2923Part005_window26 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 236 = true :=
  (join_windows (step := 48) (j := 236) (join_windows (step := 24) (j := 472) (join_windows (step := 12) (j := 944) batch2923Part005_window26_piece1888 batch2923Part005_window26_piece1889) (join_windows (step := 12) (j := 945) batch2923Part005_window26_piece1890 batch2923Part005_window26_piece1891)) (join_windows (step := 24) (j := 473) (join_windows (step := 12) (j := 946) batch2923Part005_window26_piece1892 batch2923Part005_window26_piece1893) (join_windows (step := 12) (j := 947) batch2923Part005_window26_piece1894 batch2923Part005_window26_piece1895)))
private theorem batch2923Part005_through26 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 210 27 = true := Projected.grow batch2923Part005_through25 batch2923Part005_window26
private theorem batch2923Part005_window27_piece1896 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1896=true := by kernel_check_true
private theorem batch2923Part005_window27_piece1897 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1897=true := by kernel_check_true
private theorem batch2923Part005_window27_piece1898 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1898=true := by kernel_check_true
private theorem batch2923Part005_window27_piece1899 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1899=true := by kernel_check_true
private theorem batch2923Part005_window27_piece1900 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1900=true := by kernel_check_true
private theorem batch2923Part005_window27_piece1901 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1901=true := by kernel_check_true
private theorem batch2923Part005_window27_piece1902 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1902=true := by kernel_check_true
private theorem batch2923Part005_window27_piece1903 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1903=true := by kernel_check_true
private theorem batch2923Part005_window27 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 237 = true :=
  (join_windows (step := 48) (j := 237) (join_windows (step := 24) (j := 474) (join_windows (step := 12) (j := 948) batch2923Part005_window27_piece1896 batch2923Part005_window27_piece1897) (join_windows (step := 12) (j := 949) batch2923Part005_window27_piece1898 batch2923Part005_window27_piece1899)) (join_windows (step := 24) (j := 475) (join_windows (step := 12) (j := 950) batch2923Part005_window27_piece1900 batch2923Part005_window27_piece1901) (join_windows (step := 12) (j := 951) batch2923Part005_window27_piece1902 batch2923Part005_window27_piece1903)))
private theorem batch2923Part005_through27 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 210 28 = true := Projected.grow batch2923Part005_through26 batch2923Part005_window27
private theorem batch2923Part005_window28_piece1904 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1904=true := by kernel_check_true
private theorem batch2923Part005_window28_piece1905 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1905=true := by kernel_check_true
private theorem batch2923Part005_window28_piece1906 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1906=true := by kernel_check_true
private theorem batch2923Part005_window28_piece1907 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1907=true := by kernel_check_true
private theorem batch2923Part005_window28_piece1908 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1908=true := by kernel_check_true
private theorem batch2923Part005_window28_piece1909 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1909=true := by kernel_check_true
private theorem batch2923Part005_window28_piece1910 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1910=true := by kernel_check_true
private theorem batch2923Part005_window28_piece1911 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1911=true := by kernel_check_true
private theorem batch2923Part005_window28 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 238 = true :=
  (join_windows (step := 48) (j := 238) (join_windows (step := 24) (j := 476) (join_windows (step := 12) (j := 952) batch2923Part005_window28_piece1904 batch2923Part005_window28_piece1905) (join_windows (step := 12) (j := 953) batch2923Part005_window28_piece1906 batch2923Part005_window28_piece1907)) (join_windows (step := 24) (j := 477) (join_windows (step := 12) (j := 954) batch2923Part005_window28_piece1908 batch2923Part005_window28_piece1909) (join_windows (step := 12) (j := 955) batch2923Part005_window28_piece1910 batch2923Part005_window28_piece1911)))
private theorem batch2923Part005_through28 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 210 29 = true := Projected.grow batch2923Part005_through27 batch2923Part005_window28
private theorem batch2923Part005_window29_piece1912 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1912=true := by kernel_check_true
private theorem batch2923Part005_window29_piece1913 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1913=true := by kernel_check_true
private theorem batch2923Part005_window29_piece1914 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1914=true := by kernel_check_true
private theorem batch2923Part005_window29_piece1915 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1915=true := by kernel_check_true
private theorem batch2923Part005_window29_piece1916 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1916=true := by kernel_check_true
private theorem batch2923Part005_window29_piece1917 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1917=true := by kernel_check_true
private theorem batch2923Part005_window29_piece1918 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1918=true := by kernel_check_true
private theorem batch2923Part005_window29_piece1919 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1919=true := by kernel_check_true
private theorem batch2923Part005_window29 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 239 = true :=
  (join_windows (step := 48) (j := 239) (join_windows (step := 24) (j := 478) (join_windows (step := 12) (j := 956) batch2923Part005_window29_piece1912 batch2923Part005_window29_piece1913) (join_windows (step := 12) (j := 957) batch2923Part005_window29_piece1914 batch2923Part005_window29_piece1915)) (join_windows (step := 24) (j := 479) (join_windows (step := 12) (j := 958) batch2923Part005_window29_piece1916 batch2923Part005_window29_piece1917) (join_windows (step := 12) (j := 959) batch2923Part005_window29_piece1918 batch2923Part005_window29_piece1919)))
private theorem batch2923Part005_through29 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 210 30 = true := Projected.grow batch2923Part005_through28 batch2923Part005_window29
private theorem batch2923Part005_window30_piece1920 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1920=true := by kernel_check_true
private theorem batch2923Part005_window30_piece1921 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1921=true := by kernel_check_true
private theorem batch2923Part005_window30_piece1922 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1922=true := by kernel_check_true
private theorem batch2923Part005_window30_piece1923 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1923=true := by kernel_check_true
private theorem batch2923Part005_window30_piece1924 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1924=true := by kernel_check_true
private theorem batch2923Part005_window30_piece1925 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1925=true := by kernel_check_true
private theorem batch2923Part005_window30_piece1926 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1926=true := by kernel_check_true
private theorem batch2923Part005_window30_piece1927 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1927=true := by kernel_check_true
private theorem batch2923Part005_window30 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 240 = true :=
  (join_windows (step := 48) (j := 240) (join_windows (step := 24) (j := 480) (join_windows (step := 12) (j := 960) batch2923Part005_window30_piece1920 batch2923Part005_window30_piece1921) (join_windows (step := 12) (j := 961) batch2923Part005_window30_piece1922 batch2923Part005_window30_piece1923)) (join_windows (step := 24) (j := 481) (join_windows (step := 12) (j := 962) batch2923Part005_window30_piece1924 batch2923Part005_window30_piece1925) (join_windows (step := 12) (j := 963) batch2923Part005_window30_piece1926 batch2923Part005_window30_piece1927)))
private theorem batch2923Part005_through30 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 210 31 = true := Projected.grow batch2923Part005_through29 batch2923Part005_window30
private theorem batch2923Part005_window31_piece1928 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1928=true := by kernel_check_true
private theorem batch2923Part005_window31_piece1929 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1929=true := by kernel_check_true
private theorem batch2923Part005_window31_piece1930 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1930=true := by kernel_check_true
private theorem batch2923Part005_window31_piece1931 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1931=true := by kernel_check_true
private theorem batch2923Part005_window31_piece1932 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1932=true := by kernel_check_true
private theorem batch2923Part005_window31_piece1933 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1933=true := by kernel_check_true
private theorem batch2923Part005_window31_piece1934 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1934=true := by kernel_check_true
private theorem batch2923Part005_window31_piece1935 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1935=true := by kernel_check_true
private theorem batch2923Part005_window31 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 241 = true :=
  (join_windows (step := 48) (j := 241) (join_windows (step := 24) (j := 482) (join_windows (step := 12) (j := 964) batch2923Part005_window31_piece1928 batch2923Part005_window31_piece1929) (join_windows (step := 12) (j := 965) batch2923Part005_window31_piece1930 batch2923Part005_window31_piece1931)) (join_windows (step := 24) (j := 483) (join_windows (step := 12) (j := 966) batch2923Part005_window31_piece1932 batch2923Part005_window31_piece1933) (join_windows (step := 12) (j := 967) batch2923Part005_window31_piece1934 batch2923Part005_window31_piece1935)))
private theorem batch2923Part005_through31 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 210 32 = true := Projected.grow batch2923Part005_through30 batch2923Part005_window31
private theorem batch2923Part005_window32_piece1936 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1936=true := by kernel_check_true
private theorem batch2923Part005_window32_piece1937 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1937=true := by kernel_check_true
private theorem batch2923Part005_window32_piece1938 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1938=true := by kernel_check_true
private theorem batch2923Part005_window32_piece1939 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1939=true := by kernel_check_true
private theorem batch2923Part005_window32_piece1940 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1940=true := by kernel_check_true
private theorem batch2923Part005_window32_piece1941 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1941=true := by kernel_check_true
private theorem batch2923Part005_window32_piece1942 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1942=true := by kernel_check_true
private theorem batch2923Part005_window32_piece1943 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1943=true := by kernel_check_true
private theorem batch2923Part005_window32 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 242 = true :=
  (join_windows (step := 48) (j := 242) (join_windows (step := 24) (j := 484) (join_windows (step := 12) (j := 968) batch2923Part005_window32_piece1936 batch2923Part005_window32_piece1937) (join_windows (step := 12) (j := 969) batch2923Part005_window32_piece1938 batch2923Part005_window32_piece1939)) (join_windows (step := 24) (j := 485) (join_windows (step := 12) (j := 970) batch2923Part005_window32_piece1940 batch2923Part005_window32_piece1941) (join_windows (step := 12) (j := 971) batch2923Part005_window32_piece1942 batch2923Part005_window32_piece1943)))
private theorem batch2923Part005_through32 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 210 33 = true := Projected.grow batch2923Part005_through31 batch2923Part005_window32
private theorem batch2923Part005_window33_piece1944 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1944=true := by kernel_check_true
private theorem batch2923Part005_window33_piece1945 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1945=true := by kernel_check_true
private theorem batch2923Part005_window33_piece1946 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1946=true := by kernel_check_true
private theorem batch2923Part005_window33_piece1947 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1947=true := by kernel_check_true
private theorem batch2923Part005_window33_piece1948 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1948=true := by kernel_check_true
private theorem batch2923Part005_window33_piece1949 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1949=true := by kernel_check_true
private theorem batch2923Part005_window33_piece1950 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1950=true := by kernel_check_true
private theorem batch2923Part005_window33_piece1951 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1951=true := by kernel_check_true
private theorem batch2923Part005_window33 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 243 = true :=
  (join_windows (step := 48) (j := 243) (join_windows (step := 24) (j := 486) (join_windows (step := 12) (j := 972) batch2923Part005_window33_piece1944 batch2923Part005_window33_piece1945) (join_windows (step := 12) (j := 973) batch2923Part005_window33_piece1946 batch2923Part005_window33_piece1947)) (join_windows (step := 24) (j := 487) (join_windows (step := 12) (j := 974) batch2923Part005_window33_piece1948 batch2923Part005_window33_piece1949) (join_windows (step := 12) (j := 975) batch2923Part005_window33_piece1950 batch2923Part005_window33_piece1951)))
private theorem batch2923Part005_through33 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 210 34 = true := Projected.grow batch2923Part005_through32 batch2923Part005_window33
private theorem batch2923Part005_window34_piece1952 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1952=true := by kernel_check_true
private theorem batch2923Part005_window34_piece1953 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1953=true := by kernel_check_true
private theorem batch2923Part005_window34_piece1954 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1954=true := by kernel_check_true
private theorem batch2923Part005_window34_piece1955 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1955=true := by kernel_check_true
private theorem batch2923Part005_window34_piece1956 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1956=true := by kernel_check_true
private theorem batch2923Part005_window34_piece1957 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1957=true := by kernel_check_true
private theorem batch2923Part005_window34_piece1958 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1958=true := by kernel_check_true
private theorem batch2923Part005_window34_piece1959 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1959=true := by kernel_check_true
private theorem batch2923Part005_window34 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 244 = true :=
  (join_windows (step := 48) (j := 244) (join_windows (step := 24) (j := 488) (join_windows (step := 12) (j := 976) batch2923Part005_window34_piece1952 batch2923Part005_window34_piece1953) (join_windows (step := 12) (j := 977) batch2923Part005_window34_piece1954 batch2923Part005_window34_piece1955)) (join_windows (step := 24) (j := 489) (join_windows (step := 12) (j := 978) batch2923Part005_window34_piece1956 batch2923Part005_window34_piece1957) (join_windows (step := 12) (j := 979) batch2923Part005_window34_piece1958 batch2923Part005_window34_piece1959)))
private theorem batch2923Part005_through34 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 210 35 = true := Projected.grow batch2923Part005_through33 batch2923Part005_window34
private theorem batch2923Part005_window35_piece1960 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1960=true := by kernel_check_true
private theorem batch2923Part005_window35_piece1961 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1961=true := by kernel_check_true
private theorem batch2923Part005_window35_piece1962 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1962=true := by kernel_check_true
private theorem batch2923Part005_window35_piece1963 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1963=true := by kernel_check_true
private theorem batch2923Part005_window35_piece1964 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1964=true := by kernel_check_true
private theorem batch2923Part005_window35_piece1965 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1965=true := by kernel_check_true
private theorem batch2923Part005_window35_piece1966 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1966=true := by kernel_check_true
private theorem batch2923Part005_window35_piece1967 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1967=true := by kernel_check_true
private theorem batch2923Part005_window35 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 245 = true :=
  (join_windows (step := 48) (j := 245) (join_windows (step := 24) (j := 490) (join_windows (step := 12) (j := 980) batch2923Part005_window35_piece1960 batch2923Part005_window35_piece1961) (join_windows (step := 12) (j := 981) batch2923Part005_window35_piece1962 batch2923Part005_window35_piece1963)) (join_windows (step := 24) (j := 491) (join_windows (step := 12) (j := 982) batch2923Part005_window35_piece1964 batch2923Part005_window35_piece1965) (join_windows (step := 12) (j := 983) batch2923Part005_window35_piece1966 batch2923Part005_window35_piece1967)))
private theorem batch2923Part005_through35 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 210 36 = true := Projected.grow batch2923Part005_through34 batch2923Part005_window35
private theorem batch2923Part005_window36_piece1968 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1968=true := by kernel_check_true
private theorem batch2923Part005_window36_piece1969 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1969=true := by kernel_check_true
private theorem batch2923Part005_window36_piece1970 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1970=true := by kernel_check_true
private theorem batch2923Part005_window36_piece1971 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1971=true := by kernel_check_true
private theorem batch2923Part005_window36_piece1972 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1972=true := by kernel_check_true
private theorem batch2923Part005_window36_piece1973 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1973=true := by kernel_check_true
private theorem batch2923Part005_window36_piece1974 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1974=true := by kernel_check_true
private theorem batch2923Part005_window36_piece1975 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1975=true := by kernel_check_true
private theorem batch2923Part005_window36 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 246 = true :=
  (join_windows (step := 48) (j := 246) (join_windows (step := 24) (j := 492) (join_windows (step := 12) (j := 984) batch2923Part005_window36_piece1968 batch2923Part005_window36_piece1969) (join_windows (step := 12) (j := 985) batch2923Part005_window36_piece1970 batch2923Part005_window36_piece1971)) (join_windows (step := 24) (j := 493) (join_windows (step := 12) (j := 986) batch2923Part005_window36_piece1972 batch2923Part005_window36_piece1973) (join_windows (step := 12) (j := 987) batch2923Part005_window36_piece1974 batch2923Part005_window36_piece1975)))
private theorem batch2923Part005_through36 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 210 37 = true := Projected.grow batch2923Part005_through35 batch2923Part005_window36
private theorem batch2923Part005_window37_piece1976 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1976=true := by kernel_check_true
private theorem batch2923Part005_window37_piece1977 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1977=true := by kernel_check_true
private theorem batch2923Part005_window37_piece1978 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1978=true := by kernel_check_true
private theorem batch2923Part005_window37_piece1979 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1979=true := by kernel_check_true
private theorem batch2923Part005_window37_piece1980 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1980=true := by kernel_check_true
private theorem batch2923Part005_window37_piece1981 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1981=true := by kernel_check_true
private theorem batch2923Part005_window37_piece1982 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1982=true := by kernel_check_true
private theorem batch2923Part005_window37_piece1983 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1983=true := by kernel_check_true
private theorem batch2923Part005_window37 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 247 = true :=
  (join_windows (step := 48) (j := 247) (join_windows (step := 24) (j := 494) (join_windows (step := 12) (j := 988) batch2923Part005_window37_piece1976 batch2923Part005_window37_piece1977) (join_windows (step := 12) (j := 989) batch2923Part005_window37_piece1978 batch2923Part005_window37_piece1979)) (join_windows (step := 24) (j := 495) (join_windows (step := 12) (j := 990) batch2923Part005_window37_piece1980 batch2923Part005_window37_piece1981) (join_windows (step := 12) (j := 991) batch2923Part005_window37_piece1982 batch2923Part005_window37_piece1983)))
private theorem batch2923Part005_through37 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 210 38 = true := Projected.grow batch2923Part005_through36 batch2923Part005_window37
private theorem batch2923Part005_window38_piece1984 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1984=true := by kernel_check_true
private theorem batch2923Part005_window38_piece1985 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1985=true := by kernel_check_true
private theorem batch2923Part005_window38_piece1986 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1986=true := by kernel_check_true
private theorem batch2923Part005_window38_piece1987 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1987=true := by kernel_check_true
private theorem batch2923Part005_window38_piece1988 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1988=true := by kernel_check_true
private theorem batch2923Part005_window38_piece1989 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1989=true := by kernel_check_true
private theorem batch2923Part005_window38_piece1990 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1990=true := by kernel_check_true
private theorem batch2923Part005_window38_piece1991 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1991=true := by kernel_check_true
private theorem batch2923Part005_window38 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 248 = true :=
  (join_windows (step := 48) (j := 248) (join_windows (step := 24) (j := 496) (join_windows (step := 12) (j := 992) batch2923Part005_window38_piece1984 batch2923Part005_window38_piece1985) (join_windows (step := 12) (j := 993) batch2923Part005_window38_piece1986 batch2923Part005_window38_piece1987)) (join_windows (step := 24) (j := 497) (join_windows (step := 12) (j := 994) batch2923Part005_window38_piece1988 batch2923Part005_window38_piece1989) (join_windows (step := 12) (j := 995) batch2923Part005_window38_piece1990 batch2923Part005_window38_piece1991)))
private theorem batch2923Part005_through38 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 210 39 = true := Projected.grow batch2923Part005_through37 batch2923Part005_window38
private theorem batch2923Part005_window39_piece1992 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1992=true := by kernel_check_true
private theorem batch2923Part005_window39_piece1993 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1993=true := by kernel_check_true
private theorem batch2923Part005_window39_piece1994 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1994=true := by kernel_check_true
private theorem batch2923Part005_window39_piece1995 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1995=true := by kernel_check_true
private theorem batch2923Part005_window39_piece1996 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1996=true := by kernel_check_true
private theorem batch2923Part005_window39_piece1997 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1997=true := by kernel_check_true
private theorem batch2923Part005_window39_piece1998 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1998=true := by kernel_check_true
private theorem batch2923Part005_window39_piece1999 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1999=true := by kernel_check_true
private theorem batch2923Part005_window39 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 249 = true :=
  (join_windows (step := 48) (j := 249) (join_windows (step := 24) (j := 498) (join_windows (step := 12) (j := 996) batch2923Part005_window39_piece1992 batch2923Part005_window39_piece1993) (join_windows (step := 12) (j := 997) batch2923Part005_window39_piece1994 batch2923Part005_window39_piece1995)) (join_windows (step := 24) (j := 499) (join_windows (step := 12) (j := 998) batch2923Part005_window39_piece1996 batch2923Part005_window39_piece1997) (join_windows (step := 12) (j := 999) batch2923Part005_window39_piece1998 batch2923Part005_window39_piece1999)))
private theorem batch2923Part005_through39 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 210 40 = true := Projected.grow batch2923Part005_through38 batch2923Part005_window39
private theorem batch2923Part005_window40_piece2000 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 2000=true := by kernel_check_true
private theorem batch2923Part005_window40_piece2001 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 2001=true := by kernel_check_true
private theorem batch2923Part005_window40_piece2002 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 2002=true := by kernel_check_true
private theorem batch2923Part005_window40_piece2003 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 2003=true := by kernel_check_true
private theorem batch2923Part005_window40_piece2004 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 2004=true := by kernel_check_true
private theorem batch2923Part005_window40_piece2005 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 2005=true := by kernel_check_true
private theorem batch2923Part005_window40_piece2006 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 2006=true := by kernel_check_true
private theorem batch2923Part005_window40_piece2007 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 2007=true := by kernel_check_true
private theorem batch2923Part005_window40 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 250 = true :=
  (join_windows (step := 48) (j := 250) (join_windows (step := 24) (j := 500) (join_windows (step := 12) (j := 1000) batch2923Part005_window40_piece2000 batch2923Part005_window40_piece2001) (join_windows (step := 12) (j := 1001) batch2923Part005_window40_piece2002 batch2923Part005_window40_piece2003)) (join_windows (step := 24) (j := 501) (join_windows (step := 12) (j := 1002) batch2923Part005_window40_piece2004 batch2923Part005_window40_piece2005) (join_windows (step := 12) (j := 1003) batch2923Part005_window40_piece2006 batch2923Part005_window40_piece2007)))
private theorem batch2923Part005_through40 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 210 41 = true := Projected.grow batch2923Part005_through39 batch2923Part005_window40
theorem batch2923Part005 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 210 41 = true := batch2923Part005_through40

end Levine.BookPair.IntegerChecks
