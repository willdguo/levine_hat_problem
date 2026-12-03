import Levine.BookPairRankedSearch
import Levine.Quotient.CensusBoolean
import Levine.BookPairPriceCheckParts.GroupedRow0001_03

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state0001_1792 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,4),(1,0,3)],[0,2,4,5,6,7],423493632⟩

private def saved0001_1792 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_1752 verified0001_1752 (
    PriceSearch.Saved.insert state0001_1753 verified0001_1753 (
    PriceSearch.Saved.insert state0001_1754 verified0001_1754 (
    PriceSearch.Saved.insert state0001_1755 verified0001_1755 (
    PriceSearch.Saved.insert state0001_1756 verified0001_1756 (
    PriceSearch.Saved.insert state0001_1757 verified0001_1757 (
    PriceSearch.Saved.insert state0001_1758 verified0001_1758 (
    PriceSearch.Saved.insert state0001_1759 verified0001_1759 (
    PriceSearch.Saved.empty ledger0001 ranks0001))))))))

theorem verified0001_1792 : state0001_1792.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_1792 state0001_1792 (by kernel_check_true)

def state0001_1793 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,4),(1,0,4)],[0,2,4,5,6,7],397934592⟩

private def saved0001_1793 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_1760 verified0001_1760 (
    PriceSearch.Saved.insert state0001_1761 verified0001_1761 (
    PriceSearch.Saved.insert state0001_1762 verified0001_1762 (
    PriceSearch.Saved.empty ledger0001 ranks0001)))

theorem verified0001_1793 : state0001_1793.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_1793 state0001_1793 (by kernel_check_true)

def state0001_1794 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,4),(1,0,5)],[0,2,4,5,6,7],396951552⟩

private def saved0001_1794 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_1780 verified0001_1780 (
    PriceSearch.Saved.insert state0001_1781 verified0001_1781 (
    PriceSearch.Saved.insert state0001_1782 verified0001_1782 (
    PriceSearch.Saved.insert state0001_1783 verified0001_1783 (
    PriceSearch.Saved.empty ledger0001 ranks0001))))

theorem verified0001_1794 : state0001_1794.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_1794 state0001_1794 (by kernel_check_true)

def state0001_1795 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,4),(1,0,7)],[0,2,4,5,6,7],394985472⟩

private def saved0001_1795 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_1788 verified0001_1788 (
    PriceSearch.Saved.insert state0001_1789 verified0001_1789 (
    PriceSearch.Saved.insert state0001_1790 verified0001_1790 (
    PriceSearch.Saved.insert state0001_1791 verified0001_1791 (
    PriceSearch.Saved.empty ledger0001 ranks0001))))

theorem verified0001_1795 : state0001_1795.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_1795 state0001_1795 (by kernel_check_true)

def state0001_1796 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,4),(1,0,6)],[0,2,4,5,6,7],396951552⟩

private def saved0001_1796 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_1784 verified0001_1784 (
    PriceSearch.Saved.insert state0001_1785 verified0001_1785 (
    PriceSearch.Saved.insert state0001_1786 verified0001_1786 (
    PriceSearch.Saved.insert state0001_1787 verified0001_1787 (
    PriceSearch.Saved.empty ledger0001 ranks0001))))

theorem verified0001_1796 : state0001_1796.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_1796 state0001_1796 (by kernel_check_true)

def state0001_1797 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,4),(1,0,2)],[0,2,4,5,6,7],433324032⟩

private def saved0001_1797 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_1737 verified0001_1737 (
    PriceSearch.Saved.insert state0001_1738 verified0001_1738 (
    PriceSearch.Saved.insert state0001_1739 verified0001_1739 (
    PriceSearch.Saved.insert state0001_1740 verified0001_1740 (
    PriceSearch.Saved.insert state0001_1741 verified0001_1741 (
    PriceSearch.Saved.insert state0001_1742 verified0001_1742 (
    PriceSearch.Saved.insert state0001_1743 verified0001_1743 (
    PriceSearch.Saved.insert state0001_1744 verified0001_1744 (
    PriceSearch.Saved.insert state0001_1745 verified0001_1745 (
    PriceSearch.Saved.insert state0001_1746 verified0001_1746 (
    PriceSearch.Saved.insert state0001_1747 verified0001_1747 (
    PriceSearch.Saved.insert state0001_1748 verified0001_1748 (
    PriceSearch.Saved.insert state0001_1749 verified0001_1749 (
    PriceSearch.Saved.insert state0001_1750 verified0001_1750 (
    PriceSearch.Saved.insert state0001_1751 verified0001_1751 (
    PriceSearch.Saved.empty ledger0001 ranks0001)))))))))))))))

theorem verified0001_1797 : state0001_1797.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_1797 state0001_1797 (by kernel_check_true)

def state0001_1798 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,4),(1,0,10)],[0,2,4,5,6,7],402849792⟩

private def saved0001_1798 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_1763 verified0001_1763 (
    PriceSearch.Saved.insert state0001_1764 verified0001_1764 (
    PriceSearch.Saved.insert state0001_1765 verified0001_1765 (
    PriceSearch.Saved.insert state0001_1766 verified0001_1766 (
    PriceSearch.Saved.insert state0001_1767 verified0001_1767 (
    PriceSearch.Saved.insert state0001_1768 verified0001_1768 (
    PriceSearch.Saved.insert state0001_1769 verified0001_1769 (
    PriceSearch.Saved.empty ledger0001 ranks0001)))))))

theorem verified0001_1798 : state0001_1798.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_1798 state0001_1798 (by kernel_check_true)

def state0001_1799 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,4),(1,0,8)],[0,2,4,5,6,7],399900672⟩

private def saved0001_1799 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_1770 verified0001_1770 (
    PriceSearch.Saved.insert state0001_1771 verified0001_1771 (
    PriceSearch.Saved.insert state0001_1772 verified0001_1772 (
    PriceSearch.Saved.insert state0001_1773 verified0001_1773 (
    PriceSearch.Saved.insert state0001_1774 verified0001_1774 (
    PriceSearch.Saved.empty ledger0001 ranks0001)))))

theorem verified0001_1799 : state0001_1799.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_1799 state0001_1799 (by kernel_check_true)

def state0001_1800 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,4),(1,0,9)],[0,2,4,5,6,7],399900672⟩

private def saved0001_1800 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_1775 verified0001_1775 (
    PriceSearch.Saved.insert state0001_1776 verified0001_1776 (
    PriceSearch.Saved.insert state0001_1777 verified0001_1777 (
    PriceSearch.Saved.insert state0001_1778 verified0001_1778 (
    PriceSearch.Saved.insert state0001_1779 verified0001_1779 (
    PriceSearch.Saved.empty ledger0001 ranks0001)))))

theorem verified0001_1800 : state0001_1800.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_1800 state0001_1800 (by kernel_check_true)

def state0001_1801 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,4),(1,0,1)],[0,2,4,5,6,7],391053312⟩

theorem verified0001_1801 : state0001_1801.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1801 (by kernel_check_true)

def state0001_1802 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,4),(1,1,2)],[0,2,4,5,6,7],311427072⟩

theorem verified0001_1802 : state0001_1802.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1802 (by kernel_check_true)

def state0001_1803 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,4),(1,10,2)],[0,2,4,5,6,7],326172672⟩

theorem verified0001_1803 : state0001_1803.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1803 (by kernel_check_true)

def state0001_1804 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,4),(1,8,2)],[0,2,4,5,6,7],322240512⟩

theorem verified0001_1804 : state0001_1804.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1804 (by kernel_check_true)

def state0001_1805 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,4),(1,9,2)],[0,2,4,5,6,7],322240512⟩

theorem verified0001_1805 : state0001_1805.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1805 (by kernel_check_true)

def state0001_1806 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,4),(1,5,2)],[0,2,4,5,6,7],320274432⟩

theorem verified0001_1806 : state0001_1806.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1806 (by kernel_check_true)

def state0001_1807 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,4),(1,6,2)],[0,2,4,5,6,7],320274432⟩

theorem verified0001_1807 : state0001_1807.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1807 (by kernel_check_true)

def state0001_1808 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,4),(1,7,2)],[0,2,4,5,6,7],316342272⟩

theorem verified0001_1808 : state0001_1808.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1808 (by kernel_check_true)

def state0001_1809 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,4),(1,4,2)],[0,2,4,5,6,7],318308352⟩

theorem verified0001_1809 : state0001_1809.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1809 (by kernel_check_true)

def state0001_1810 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,4),(1,1,3)],[0,2,4,5,6,7],301596672⟩

theorem verified0001_1810 : state0001_1810.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1810 (by kernel_check_true)

def state0001_1811 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,4),(1,1,4)],[0,2,4,5,6,7],289800192⟩

theorem verified0001_1811 : state0001_1811.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1811 (by kernel_check_true)

def state0001_1812 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,4),(1,3,2)],[0,2,4,5,6,7],296681472⟩

theorem verified0001_1812 : state0001_1812.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1812 (by kernel_check_true)

def state0001_1813 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,4),(1,10,3)],[0,2,4,5,6,7],310444032⟩

theorem verified0001_1813 : state0001_1813.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1813 (by kernel_check_true)

def state0001_1814 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,4),(1,8,3)],[0,2,4,5,6,7],308477952⟩

theorem verified0001_1814 : state0001_1814.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1814 (by kernel_check_true)

def state0001_1815 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,4),(1,9,3)],[0,2,4,5,6,7],308477952⟩

theorem verified0001_1815 : state0001_1815.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1815 (by kernel_check_true)

def state0001_1816 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,4),(1,1,10)],[0,2,4,5,6,7],278986752⟩

theorem verified0001_1816 : state0001_1816.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1816 (by kernel_check_true)

def state0001_1817 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,4),(1,5,3)],[0,2,4,5,6,7],307494912⟩

theorem verified0001_1817 : state0001_1817.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1817 (by kernel_check_true)

def state0001_1818 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,4),(1,6,3)],[0,2,4,5,6,7],305528832⟩

theorem verified0001_1818 : state0001_1818.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1818 (by kernel_check_true)

def state0001_1819 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,4),(1,7,3)],[0,2,4,5,6,7],303562752⟩

theorem verified0001_1819 : state0001_1819.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1819 (by kernel_check_true)

def state0001_1820 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,4),(1,4,3)],[0,2,4,5,6,7],308477952⟩

theorem verified0001_1820 : state0001_1820.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1820 (by kernel_check_true)

def state0001_1821 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,4),(1,1,8)],[0,2,4,5,6,7],276037632⟩

theorem verified0001_1821 : state0001_1821.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1821 (by kernel_check_true)

def state0001_1822 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,4),(1,1,9)],[0,2,4,5,6,7],276037632⟩

theorem verified0001_1822 : state0001_1822.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1822 (by kernel_check_true)

def state0001_1823 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,4),(1,1,5)],[0,2,4,5,6,7],273088512⟩

theorem verified0001_1823 : state0001_1823.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1823 (by kernel_check_true)

def state0001_1824 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,4),(1,1,6)],[0,2,4,5,6,7],273088512⟩

theorem verified0001_1824 : state0001_1824.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1824 (by kernel_check_true)

def state0001_1825 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,4),(1,1,7)],[0,2,4,5,6,7],271122432⟩

theorem verified0001_1825 : state0001_1825.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1825 (by kernel_check_true)

def state0001_1826 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,4),(1,10,4)],[0,2,4,5,6,7],291274752⟩

theorem verified0001_1826 : state0001_1826.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1826 (by kernel_check_true)

def state0001_1827 : PriceSearch.SearchPosition := ⟨6,12,[(3,0,4),(1,10,11)],[0,2,4,5,6,7],286605312⟩

theorem verified0001_1827 : state0001_1827.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1827 (by kernel_check_true)

def state0001_1828 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,4),(1,10,7)],[0,2,4,5,6,7],289308672⟩

theorem verified0001_1828 : state0001_1828.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1828 (by kernel_check_true)

def state0001_1829 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,4),(1,10,5)],[0,2,4,5,6,7],288325632⟩

theorem verified0001_1829 : state0001_1829.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1829 (by kernel_check_true)

def state0001_1830 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,4),(1,10,6)],[0,2,4,5,6,7],288325632⟩

theorem verified0001_1830 : state0001_1830.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1830 (by kernel_check_true)

def state0001_1831 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,4),(1,10,8)],[0,2,4,5,6,7],287342592⟩

theorem verified0001_1831 : state0001_1831.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1831 (by kernel_check_true)

def state0001_1832 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,4),(1,10,9)],[0,2,4,5,6,7],287342592⟩

theorem verified0001_1832 : state0001_1832.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1832 (by kernel_check_true)

def state0001_1833 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,4),(1,8,4)],[0,2,4,5,6,7],288817152⟩

theorem verified0001_1833 : state0001_1833.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1833 (by kernel_check_true)

def state0001_1834 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,4),(1,9,4)],[0,2,4,5,6,7],288817152⟩

theorem verified0001_1834 : state0001_1834.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1834 (by kernel_check_true)

def state0001_1835 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,4),(1,8,10)],[0,2,4,5,6,7],285868032⟩

theorem verified0001_1835 : state0001_1835.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1835 (by kernel_check_true)

def state0001_1836 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,4),(1,9,10)],[0,2,4,5,6,7],285868032⟩

theorem verified0001_1836 : state0001_1836.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1836 (by kernel_check_true)

def state0001_1837 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,4),(1,5,10)],[0,2,4,5,6,7],284884992⟩

theorem verified0001_1837 : state0001_1837.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1837 (by kernel_check_true)

def state0001_1838 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,4),(1,6,10)],[0,2,4,5,6,7],284884992⟩

theorem verified0001_1838 : state0001_1838.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1838 (by kernel_check_true)

def state0001_1839 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,4),(1,7,10)],[0,2,4,5,6,7],283901952⟩

theorem verified0001_1839 : state0001_1839.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1839 (by kernel_check_true)

def state0001_1840 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,4),(1,3,4)],[0,2,4,5,6,7],270139392⟩

theorem verified0001_1840 : state0001_1840.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1840 (by kernel_check_true)

def state0001_1841 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,4),(1,8,7)],[0,2,4,5,6,7],288325632⟩

theorem verified0001_1841 : state0001_1841.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1841 (by kernel_check_true)

def state0001_1842 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,4),(1,9,7)],[0,2,4,5,6,7],288325632⟩

theorem verified0001_1842 : state0001_1842.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1842 (by kernel_check_true)

def state0001_1843 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,4),(1,8,5)],[0,2,4,5,6,7],284393472⟩

theorem verified0001_1843 : state0001_1843.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1843 (by kernel_check_true)

def state0001_1844 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,4),(1,8,6)],[0,2,4,5,6,7],284393472⟩

theorem verified0001_1844 : state0001_1844.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1844 (by kernel_check_true)

def state0001_1845 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,4),(1,8,9)],[0,2,4,5,6,7],279969792⟩

theorem verified0001_1845 : state0001_1845.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1845 (by kernel_check_true)

def state0001_1846 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,4),(1,9,5)],[0,2,4,5,6,7],284393472⟩

theorem verified0001_1846 : state0001_1846.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1846 (by kernel_check_true)

def state0001_1847 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,4),(1,9,6)],[0,2,4,5,6,7],284393472⟩

theorem verified0001_1847 : state0001_1847.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1847 (by kernel_check_true)

def state0001_1848 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,4),(1,9,8)],[0,2,4,5,6,7],279969792⟩

theorem verified0001_1848 : state0001_1848.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1848 (by kernel_check_true)

def state0001_1849 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,4),(1,4,10)],[0,2,4,5,6,7],281935872⟩

theorem verified0001_1849 : state0001_1849.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1849 (by kernel_check_true)

def state0001_1850 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,4),(1,6,4)],[0,2,4,5,6,7],285868032⟩

theorem verified0001_1850 : state0001_1850.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1850 (by kernel_check_true)

def state0001_1851 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,4),(1,5,4)],[0,2,4,5,6,7],283901952⟩

theorem verified0001_1851 : state0001_1851.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1851 (by kernel_check_true)

def state0001_1852 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,4),(1,7,8)],[0,2,4,5,6,7],284393472⟩

theorem verified0001_1852 : state0001_1852.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1852 (by kernel_check_true)

def state0001_1853 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,4),(1,7,9)],[0,2,4,5,6,7],284393472⟩

theorem verified0001_1853 : state0001_1853.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1853 (by kernel_check_true)

def state0001_1854 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,4),(1,5,8)],[0,2,4,5,6,7],282427392⟩

theorem verified0001_1854 : state0001_1854.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1854 (by kernel_check_true)

def state0001_1855 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,4),(1,5,9)],[0,2,4,5,6,7],282427392⟩

theorem verified0001_1855 : state0001_1855.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1855 (by kernel_check_true)

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state0001_1856 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,4),(1,6,8)],[0,2,4,5,6,7],282427392⟩

theorem verified0001_1856 : state0001_1856.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1856 (by kernel_check_true)

def state0001_1857 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,4),(1,6,9)],[0,2,4,5,6,7],282427392⟩

theorem verified0001_1857 : state0001_1857.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1857 (by kernel_check_true)

def state0001_1858 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,4),(1,7,4)],[0,2,4,5,6,7],281935872⟩

theorem verified0001_1858 : state0001_1858.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1858 (by kernel_check_true)

def state0001_1859 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,4),(1,5,7)],[0,2,4,5,6,7],278986752⟩

theorem verified0001_1859 : state0001_1859.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1859 (by kernel_check_true)

def state0001_1860 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,4),(1,6,7)],[0,2,4,5,6,7],282918912⟩

theorem verified0001_1860 : state0001_1860.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1860 (by kernel_check_true)

def state0001_1861 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,4),(1,10,1)],[0,2,4,5,6,7],294223872⟩

theorem verified0001_1861 : state0001_1861.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1861 (by kernel_check_true)

def state0001_1862 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,4),(1,4,6)],[0,2,4,5,6,7],279969792⟩

theorem verified0001_1862 : state0001_1862.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1862 (by kernel_check_true)

def state0001_1863 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,4),(1,4,5)],[0,2,4,5,6,7],278003712⟩

theorem verified0001_1863 : state0001_1863.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1863 (by kernel_check_true)

def state0001_1864 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,4),(1,4,7)],[0,2,4,5,6,7],278003712⟩

theorem verified0001_1864 : state0001_1864.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1864 (by kernel_check_true)

def state0001_1865 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,4),(1,4,8)],[0,2,4,5,6,7],280952832⟩

theorem verified0001_1865 : state0001_1865.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1865 (by kernel_check_true)

def state0001_1866 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,4),(1,4,9)],[0,2,4,5,6,7],280952832⟩

theorem verified0001_1866 : state0001_1866.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1866 (by kernel_check_true)

def state0001_1867 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,4),(1,3,10)],[0,2,4,5,6,7],262766592⟩

theorem verified0001_1867 : state0001_1867.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1867 (by kernel_check_true)

def state0001_1868 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,4),(1,5,6)],[0,2,4,5,6,7],283901952⟩

theorem verified0001_1868 : state0001_1868.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1868 (by kernel_check_true)

def state0001_1869 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,4),(1,6,5)],[0,2,4,5,6,7],283901952⟩

theorem verified0001_1869 : state0001_1869.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1869 (by kernel_check_true)

def state0001_1870 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,4),(1,7,5)],[0,2,4,5,6,7],277020672⟩

theorem verified0001_1870 : state0001_1870.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1870 (by kernel_check_true)

def state0001_1871 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,4),(1,7,6)],[0,2,4,5,6,7],280952832⟩

theorem verified0001_1871 : state0001_1871.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1871 (by kernel_check_true)

def state0001_1872 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,10),(1,0,2),(2,1,2),(4,1,3),(5,0,4)],[0,6,7],1065910272⟩

theorem verified0001_1872 : state0001_1872.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1872 (by kernel_check_true)

def state0001_1873 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,10),(1,0,2),(2,1,2),(4,1,3)],[0,5,6,7],870776832⟩

private def saved0001_1873 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_1872 verified0001_1872 (
    PriceSearch.Saved.empty ledger0001 ranks0001)

theorem verified0001_1873 : state0001_1873.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_1873 state0001_1873 (by kernel_check_true)

def state0001_1874 : PriceSearch.SearchPosition := ⟨4,12,[(3,0,10),(1,0,2),(2,1,2),(4,1,11)],[0,5,6,7],824819712⟩

theorem verified0001_1874 : state0001_1874.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1874 (by kernel_check_true)

def state0001_1875 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,10),(1,0,2),(2,1,2),(4,1,0)],[0,5,6,7],824082432⟩

theorem verified0001_1875 : state0001_1875.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1875 (by kernel_check_true)

def state0001_1876 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,10),(1,0,2),(2,1,2),(4,1,8)],[0,5,6,7],822607872⟩

theorem verified0001_1876 : state0001_1876.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1876 (by kernel_check_true)

def state0001_1877 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,10),(1,0,2),(2,1,2),(4,1,9)],[0,5,6,7],822607872⟩

theorem verified0001_1877 : state0001_1877.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1877 (by kernel_check_true)

def state0001_1878 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,10),(1,0,2),(2,1,2),(4,1,10)],[0,5,6,7],817201152⟩

theorem verified0001_1878 : state0001_1878.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1878 (by kernel_check_true)

def state0001_1879 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,10),(1,0,2),(2,1,2),(4,1,2)],[0,5,6,7],820150272⟩

theorem verified0001_1879 : state0001_1879.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1879 (by kernel_check_true)

def state0001_1880 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,10),(1,0,2),(2,1,2),(4,1,5)],[0,5,6,7],820150272⟩

theorem verified0001_1880 : state0001_1880.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1880 (by kernel_check_true)

def state0001_1881 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,10),(1,0,2),(2,1,2),(4,1,7)],[0,5,6,7],820150272⟩

theorem verified0001_1881 : state0001_1881.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1881 (by kernel_check_true)

def state0001_1882 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,10),(1,0,2),(2,1,2)],[0,4,5,6,7],658931712⟩

private def saved0001_1882 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_1873 verified0001_1873 (
    PriceSearch.Saved.insert state0001_1874 verified0001_1874 (
    PriceSearch.Saved.insert state0001_1875 verified0001_1875 (
    PriceSearch.Saved.insert state0001_1876 verified0001_1876 (
    PriceSearch.Saved.insert state0001_1877 verified0001_1877 (
    PriceSearch.Saved.insert state0001_1878 verified0001_1878 (
    PriceSearch.Saved.insert state0001_1879 verified0001_1879 (
    PriceSearch.Saved.insert state0001_1880 verified0001_1880 (
    PriceSearch.Saved.insert state0001_1881 verified0001_1881 (
    PriceSearch.Saved.empty ledger0001 ranks0001)))))))))

theorem verified0001_1882 : state0001_1882.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_1882 state0001_1882 (by kernel_check_true)

def state0001_1883 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,10),(1,0,2),(2,1,3)],[0,4,5,6,7],598966272⟩

theorem verified0001_1883 : state0001_1883.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1883 (by kernel_check_true)

def state0001_1884 : PriceSearch.SearchPosition := ⟨5,12,[(3,0,10),(1,0,2),(2,1,11)],[0,4,5,6,7],595034112⟩

theorem verified0001_1884 : state0001_1884.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1884 (by kernel_check_true)

def state0001_1885 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,10),(1,0,2),(2,1,10)],[0,4,5,6,7],601915392⟩

theorem verified0001_1885 : state0001_1885.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1885 (by kernel_check_true)

def state0001_1886 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,10),(1,0,2),(2,1,8)],[0,4,5,6,7],592084992⟩

theorem verified0001_1886 : state0001_1886.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1886 (by kernel_check_true)

def state0001_1887 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,10),(1,0,2),(2,1,9)],[0,4,5,6,7],592084992⟩

theorem verified0001_1887 : state0001_1887.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1887 (by kernel_check_true)

def state0001_1888 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,10),(1,0,2),(2,1,6)],[0,4,5,6,7],589627392⟩

theorem verified0001_1888 : state0001_1888.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1888 (by kernel_check_true)

def state0001_1889 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,10),(1,0,2),(2,1,5)],[0,4,5,6,7],589627392⟩

theorem verified0001_1889 : state0001_1889.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1889 (by kernel_check_true)

def state0001_1890 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,10),(1,0,2),(2,1,7)],[0,4,5,6,7],588644352⟩

theorem verified0001_1890 : state0001_1890.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1890 (by kernel_check_true)

def state0001_1891 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,10),(1,0,2),(2,1,4)],[0,4,5,6,7],598966272⟩

theorem verified0001_1891 : state0001_1891.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1891 (by kernel_check_true)

def state0001_1892 : PriceSearch.SearchPosition := ⟨5,12,[(3,0,10),(1,0,2),(2,11,2)],[0,4,5,6,7],550551552⟩

theorem verified0001_1892 : state0001_1892.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1892 (by kernel_check_true)

def state0001_1893 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,10),(1,0,2),(2,1,0)],[0,4,5,6,7],554729472⟩

theorem verified0001_1893 : state0001_1893.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1893 (by kernel_check_true)

def state0001_1894 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,10),(1,0,2),(2,10,2)],[0,4,5,6,7],548831232⟩

theorem verified0001_1894 : state0001_1894.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1894 (by kernel_check_true)

def state0001_1895 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,10),(1,0,2),(2,3,2)],[0,4,5,6,7],539492352⟩

theorem verified0001_1895 : state0001_1895.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1895 (by kernel_check_true)

def state0001_1896 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,10),(1,0,2),(2,4,2)],[0,4,5,6,7],539492352⟩

theorem verified0001_1896 : state0001_1896.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1896 (by kernel_check_true)

def state0001_1897 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,10),(1,0,2),(2,8,2)],[0,4,5,6,7],546373632⟩

theorem verified0001_1897 : state0001_1897.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1897 (by kernel_check_true)

def state0001_1898 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,10),(1,0,2),(2,9,2)],[0,4,5,6,7],546373632⟩

theorem verified0001_1898 : state0001_1898.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1898 (by kernel_check_true)

def state0001_1899 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,10),(1,0,3),(2,1,3)],[0,4,5,6,7],606830592⟩

theorem verified0001_1899 : state0001_1899.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1899 (by kernel_check_true)

def state0001_1900 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,10),(1,0,3),(2,1,2)],[0,4,5,6,7],598966272⟩

theorem verified0001_1900 : state0001_1900.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1900 (by kernel_check_true)

def state0001_1901 : PriceSearch.SearchPosition := ⟨5,12,[(3,0,10),(1,0,3),(2,1,11)],[0,4,5,6,7],568983552⟩

theorem verified0001_1901 : state0001_1901.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1901 (by kernel_check_true)

def state0001_1902 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,10),(1,0,3),(2,1,8)],[0,4,5,6,7],566525952⟩

theorem verified0001_1902 : state0001_1902.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1902 (by kernel_check_true)

def state0001_1903 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,10),(1,0,3),(2,1,9)],[0,4,5,6,7],566525952⟩

theorem verified0001_1903 : state0001_1903.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1903 (by kernel_check_true)

def state0001_1904 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,10),(1,0,4),(2,1,2)],[0,4,5,6,7],598966272⟩

theorem verified0001_1904 : state0001_1904.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1904 (by kernel_check_true)

def state0001_1905 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,10),(1,0,4),(2,1,4)],[0,4,5,6,7],606830592⟩

theorem verified0001_1905 : state0001_1905.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1905 (by kernel_check_true)

def state0001_1906 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,10),(1,0,10),(2,1,2)],[0,4,5,6,7],601915392⟩

theorem verified0001_1906 : state0001_1906.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1906 (by kernel_check_true)

def state0001_1907 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,10),(1,0,10),(2,1,10)],[0,4,5,6,7],597000192⟩

theorem verified0001_1907 : state0001_1907.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1907 (by kernel_check_true)

def state0001_1908 : PriceSearch.SearchPosition := ⟨5,12,[(3,0,10),(1,0,10),(2,1,11)],[0,4,5,6,7],564068352⟩

theorem verified0001_1908 : state0001_1908.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1908 (by kernel_check_true)

def state0001_1909 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,10),(1,0,10),(2,1,8)],[0,4,5,6,7],561610752⟩

theorem verified0001_1909 : state0001_1909.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1909 (by kernel_check_true)

def state0001_1910 : PriceSearch.SearchPosition := ⟨5,12,[(3,0,10),(1,0,11),(2,1,11)],[0,4,5,6,7],597245952⟩

theorem verified0001_1910 : state0001_1910.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1910 (by kernel_check_true)

def state0001_1911 : PriceSearch.SearchPosition := ⟨5,12,[(3,0,10),(1,0,11),(2,1,2)],[0,4,5,6,7],595034112⟩

theorem verified0001_1911 : state0001_1911.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1911 (by kernel_check_true)

def state0001_1912 : PriceSearch.SearchPosition := ⟨5,12,[(3,0,10),(1,0,11),(2,1,3)],[0,4,5,6,7],568983552⟩

theorem verified0001_1912 : state0001_1912.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1912 (by kernel_check_true)

def state0001_1913 : PriceSearch.SearchPosition := ⟨5,13,[(3,0,10),(1,0,11),(2,1,12)],[0,4,5,6,7],564191232⟩

theorem verified0001_1913 : state0001_1913.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1913 (by kernel_check_true)

def state0001_1914 : PriceSearch.SearchPosition := ⟨5,12,[(3,0,10),(1,0,11),(2,1,10)],[0,4,5,6,7],564068352⟩

theorem verified0001_1914 : state0001_1914.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1914 (by kernel_check_true)

def state0001_1915 : PriceSearch.SearchPosition := ⟨5,12,[(3,0,10),(1,0,11),(2,1,8)],[0,4,5,6,7],561610752⟩

theorem verified0001_1915 : state0001_1915.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1915 (by kernel_check_true)

def state0001_1916 : PriceSearch.SearchPosition := ⟨5,12,[(3,0,10),(1,0,11),(2,1,9)],[0,4,5,6,7],561610752⟩

theorem verified0001_1916 : state0001_1916.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1916 (by kernel_check_true)

def state0001_1917 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,10),(1,0,8),(2,1,8)],[0,4,5,6,7],592084992⟩

theorem verified0001_1917 : state0001_1917.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1917 (by kernel_check_true)

def state0001_1918 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,10),(1,0,8),(2,1,2)],[0,4,5,6,7],592084992⟩

theorem verified0001_1918 : state0001_1918.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1918 (by kernel_check_true)

def state0001_1919 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,10),(1,0,8),(2,1,3)],[0,4,5,6,7],566525952⟩

theorem verified0001_1919 : state0001_1919.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1919 (by kernel_check_true)

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state0001_1920 : PriceSearch.SearchPosition := ⟨5,12,[(3,0,10),(1,0,8),(2,1,11)],[0,4,5,6,7],561610752⟩

theorem verified0001_1920 : state0001_1920.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1920 (by kernel_check_true)

def state0001_1921 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,10),(1,0,9),(2,1,9)],[0,4,5,6,7],592084992⟩

theorem verified0001_1921 : state0001_1921.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1921 (by kernel_check_true)

def state0001_1922 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,10),(1,0,9),(2,1,2)],[0,4,5,6,7],592084992⟩

theorem verified0001_1922 : state0001_1922.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1922 (by kernel_check_true)

def state0001_1923 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,10),(1,0,9),(2,1,3)],[0,4,5,6,7],566525952⟩

theorem verified0001_1923 : state0001_1923.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1923 (by kernel_check_true)

def state0001_1924 : PriceSearch.SearchPosition := ⟨5,12,[(3,0,10),(1,0,9),(2,1,11)],[0,4,5,6,7],561610752⟩

theorem verified0001_1924 : state0001_1924.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1924 (by kernel_check_true)

def state0001_1925 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,10),(1,0,5),(2,1,2)],[0,4,5,6,7],589627392⟩

theorem verified0001_1925 : state0001_1925.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1925 (by kernel_check_true)

def state0001_1926 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,10),(1,0,5),(2,1,5)],[0,4,5,6,7],587661312⟩

theorem verified0001_1926 : state0001_1926.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1926 (by kernel_check_true)

def state0001_1927 : PriceSearch.SearchPosition := ⟨5,12,[(3,0,10),(1,0,5),(2,1,11)],[0,4,5,6,7],559398912⟩

theorem verified0001_1927 : state0001_1927.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1927 (by kernel_check_true)

def state0001_1928 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,10),(1,0,5),(2,1,10)],[0,4,5,6,7],559153152⟩

theorem verified0001_1928 : state0001_1928.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1928 (by kernel_check_true)

def state0001_1929 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,10),(1,0,6),(2,1,2)],[0,4,5,6,7],589627392⟩

theorem verified0001_1929 : state0001_1929.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1929 (by kernel_check_true)

def state0001_1930 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,10),(1,0,6),(2,1,6)],[0,4,5,6,7],587661312⟩

theorem verified0001_1930 : state0001_1930.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1930 (by kernel_check_true)

def state0001_1931 : PriceSearch.SearchPosition := ⟨5,12,[(3,0,10),(1,0,6),(2,1,11)],[0,4,5,6,7],559398912⟩

theorem verified0001_1931 : state0001_1931.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1931 (by kernel_check_true)

def state0001_1932 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,10),(1,0,6),(2,1,10)],[0,4,5,6,7],559153152⟩

theorem verified0001_1932 : state0001_1932.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1932 (by kernel_check_true)

def state0001_1933 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,10),(1,0,7),(2,1,2)],[0,4,5,6,7],588644352⟩

theorem verified0001_1933 : state0001_1933.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1933 (by kernel_check_true)

def state0001_1934 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,10),(1,0,7),(2,1,7)],[0,4,5,6,7],587661312⟩

theorem verified0001_1934 : state0001_1934.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1934 (by kernel_check_true)

def state0001_1935 : PriceSearch.SearchPosition := ⟨5,12,[(3,0,10),(1,0,7),(2,1,11)],[0,4,5,6,7],559398912⟩

theorem verified0001_1935 : state0001_1935.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1935 (by kernel_check_true)

def state0001_1936 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,10),(1,0,4)],[0,2,4,5,6,7],396951552⟩

private def saved0001_1936 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_1904 verified0001_1904 (
    PriceSearch.Saved.insert state0001_1905 verified0001_1905 (
    PriceSearch.Saved.empty ledger0001 ranks0001))

theorem verified0001_1936 : state0001_1936.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_1936 state0001_1936 (by kernel_check_true)

def state0001_1937 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,10),(1,0,7)],[0,2,4,5,6,7],384663552⟩

private def saved0001_1937 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_1933 verified0001_1933 (
    PriceSearch.Saved.insert state0001_1934 verified0001_1934 (
    PriceSearch.Saved.insert state0001_1935 verified0001_1935 (
    PriceSearch.Saved.empty ledger0001 ranks0001)))

theorem verified0001_1937 : state0001_1937.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_1937 state0001_1937 (by kernel_check_true)

def state0001_1938 : PriceSearch.SearchPosition := ⟨6,12,[(3,0,10),(1,0,11)],[0,2,4,5,6,7],391299072⟩

private def saved0001_1938 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_1910 verified0001_1910 (
    PriceSearch.Saved.insert state0001_1911 verified0001_1911 (
    PriceSearch.Saved.insert state0001_1912 verified0001_1912 (
    PriceSearch.Saved.insert state0001_1913 verified0001_1913 (
    PriceSearch.Saved.insert state0001_1914 verified0001_1914 (
    PriceSearch.Saved.insert state0001_1915 verified0001_1915 (
    PriceSearch.Saved.insert state0001_1916 verified0001_1916 (
    PriceSearch.Saved.empty ledger0001 ranks0001)))))))

theorem verified0001_1938 : state0001_1938.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_1938 state0001_1938 (by kernel_check_true)

def state0001_1939 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,10),(1,0,10)],[0,2,4,5,6,7],380731392⟩

private def saved0001_1939 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_1906 verified0001_1906 (
    PriceSearch.Saved.insert state0001_1907 verified0001_1907 (
    PriceSearch.Saved.insert state0001_1908 verified0001_1908 (
    PriceSearch.Saved.insert state0001_1909 verified0001_1909 (
    PriceSearch.Saved.empty ledger0001 ranks0001))))

theorem verified0001_1939 : state0001_1939.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_1939 state0001_1939 (by kernel_check_true)

def state0001_1940 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,10),(1,0,3)],[0,2,4,5,6,7],396951552⟩

private def saved0001_1940 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_1899 verified0001_1899 (
    PriceSearch.Saved.insert state0001_1900 verified0001_1900 (
    PriceSearch.Saved.insert state0001_1901 verified0001_1901 (
    PriceSearch.Saved.insert state0001_1902 verified0001_1902 (
    PriceSearch.Saved.insert state0001_1903 verified0001_1903 (
    PriceSearch.Saved.empty ledger0001 ranks0001)))))

theorem verified0001_1940 : state0001_1940.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_1940 state0001_1940 (by kernel_check_true)

def state0001_1941 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,10),(1,0,8)],[0,2,4,5,6,7],388595712⟩

private def saved0001_1941 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_1917 verified0001_1917 (
    PriceSearch.Saved.insert state0001_1918 verified0001_1918 (
    PriceSearch.Saved.insert state0001_1919 verified0001_1919 (
    PriceSearch.Saved.insert state0001_1920 verified0001_1920 (
    PriceSearch.Saved.empty ledger0001 ranks0001))))

theorem verified0001_1941 : state0001_1941.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_1941 state0001_1941 (by kernel_check_true)

def state0001_1942 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,10),(1,0,9)],[0,2,4,5,6,7],388595712⟩

private def saved0001_1942 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_1921 verified0001_1921 (
    PriceSearch.Saved.insert state0001_1922 verified0001_1922 (
    PriceSearch.Saved.insert state0001_1923 verified0001_1923 (
    PriceSearch.Saved.insert state0001_1924 verified0001_1924 (
    PriceSearch.Saved.empty ledger0001 ranks0001))))

theorem verified0001_1942 : state0001_1942.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_1942 state0001_1942 (by kernel_check_true)

def state0001_1943 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,10),(1,0,2)],[0,2,4,5,6,7],421036032⟩

private def saved0001_1943 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_1882 verified0001_1882 (
    PriceSearch.Saved.insert state0001_1883 verified0001_1883 (
    PriceSearch.Saved.insert state0001_1884 verified0001_1884 (
    PriceSearch.Saved.insert state0001_1885 verified0001_1885 (
    PriceSearch.Saved.insert state0001_1886 verified0001_1886 (
    PriceSearch.Saved.insert state0001_1887 verified0001_1887 (
    PriceSearch.Saved.insert state0001_1888 verified0001_1888 (
    PriceSearch.Saved.insert state0001_1889 verified0001_1889 (
    PriceSearch.Saved.insert state0001_1890 verified0001_1890 (
    PriceSearch.Saved.insert state0001_1891 verified0001_1891 (
    PriceSearch.Saved.insert state0001_1892 verified0001_1892 (
    PriceSearch.Saved.insert state0001_1893 verified0001_1893 (
    PriceSearch.Saved.insert state0001_1894 verified0001_1894 (
    PriceSearch.Saved.insert state0001_1895 verified0001_1895 (
    PriceSearch.Saved.insert state0001_1896 verified0001_1896 (
    PriceSearch.Saved.insert state0001_1897 verified0001_1897 (
    PriceSearch.Saved.insert state0001_1898 verified0001_1898 (
    PriceSearch.Saved.empty ledger0001 ranks0001)))))))))))))))))

theorem verified0001_1943 : state0001_1943.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_1943 state0001_1943 (by kernel_check_true)

def state0001_1944 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,10),(1,0,5)],[0,2,4,5,6,7],385646592⟩

private def saved0001_1944 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_1925 verified0001_1925 (
    PriceSearch.Saved.insert state0001_1926 verified0001_1926 (
    PriceSearch.Saved.insert state0001_1927 verified0001_1927 (
    PriceSearch.Saved.insert state0001_1928 verified0001_1928 (
    PriceSearch.Saved.empty ledger0001 ranks0001))))

theorem verified0001_1944 : state0001_1944.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_1944 state0001_1944 (by kernel_check_true)

def state0001_1945 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,10),(1,0,6)],[0,2,4,5,6,7],385646592⟩

private def saved0001_1945 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_1929 verified0001_1929 (
    PriceSearch.Saved.insert state0001_1930 verified0001_1930 (
    PriceSearch.Saved.insert state0001_1931 verified0001_1931 (
    PriceSearch.Saved.insert state0001_1932 verified0001_1932 (
    PriceSearch.Saved.empty ledger0001 ranks0001))))

theorem verified0001_1945 : state0001_1945.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_1945 state0001_1945 (by kernel_check_true)

def state0001_1946 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,10),(1,0,1)],[0,2,4,5,6,7],385155072⟩

theorem verified0001_1946 : state0001_1946.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1946 (by kernel_check_true)

def state0001_1947 : PriceSearch.SearchPosition := ⟨6,12,[(3,0,10),(1,11,2)],[0,2,4,5,6,7],322240512⟩

theorem verified0001_1947 : state0001_1947.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1947 (by kernel_check_true)

def state0001_1948 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,10),(1,10,2)],[0,2,4,5,6,7],327155712⟩

theorem verified0001_1948 : state0001_1948.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1948 (by kernel_check_true)

def state0001_1949 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,10),(1,8,2)],[0,2,4,5,6,7],317816832⟩

theorem verified0001_1949 : state0001_1949.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1949 (by kernel_check_true)

def state0001_1950 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,10),(1,9,2)],[0,2,4,5,6,7],317816832⟩

theorem verified0001_1950 : state0001_1950.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1950 (by kernel_check_true)

def state0001_1951 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,10),(1,1,2)],[0,2,4,5,6,7],299139072⟩

theorem verified0001_1951 : state0001_1951.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1951 (by kernel_check_true)

def state0001_1952 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,10),(1,5,2)],[0,2,4,5,6,7],314867712⟩

theorem verified0001_1952 : state0001_1952.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1952 (by kernel_check_true)

def state0001_1953 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,10),(1,6,2)],[0,2,4,5,6,7],314867712⟩

theorem verified0001_1953 : state0001_1953.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1953 (by kernel_check_true)

def state0001_1954 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,10),(1,3,2)],[0,2,4,5,6,7],309460992⟩

theorem verified0001_1954 : state0001_1954.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1954 (by kernel_check_true)

def state0001_1955 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,10),(1,4,2)],[0,2,4,5,6,7],309460992⟩

theorem verified0001_1955 : state0001_1955.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1955 (by kernel_check_true)

def state0001_1956 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,10),(1,7,2)],[0,2,4,5,6,7],310935552⟩

theorem verified0001_1956 : state0001_1956.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1956 (by kernel_check_true)

def state0001_1957 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,10),(1,1,10)],[0,2,4,5,6,7],272596992⟩

theorem verified0001_1957 : state0001_1957.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1957 (by kernel_check_true)

def state0001_1958 : PriceSearch.SearchPosition := ⟨6,12,[(3,0,10),(1,1,11)],[0,2,4,5,6,7],267436032⟩

theorem verified0001_1958 : state0001_1958.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1958 (by kernel_check_true)

def state0001_1959 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,10),(1,1,3)],[0,2,4,5,6,7],273088512⟩

theorem verified0001_1959 : state0001_1959.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1959 (by kernel_check_true)

def state0001_1960 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,10),(1,1,4)],[0,2,4,5,6,7],273088512⟩

theorem verified0001_1960 : state0001_1960.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1960 (by kernel_check_true)

def state0001_1961 : PriceSearch.SearchPosition := ⟨6,12,[(3,0,10),(1,11,3)],[0,2,4,5,6,7],288817152⟩

theorem verified0001_1961 : state0001_1961.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1961 (by kernel_check_true)

def state0001_1962 : PriceSearch.SearchPosition := ⟨6,12,[(3,0,10),(1,11,4)],[0,2,4,5,6,7],288817152⟩

theorem verified0001_1962 : state0001_1962.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1962 (by kernel_check_true)

def state0001_1963 : PriceSearch.SearchPosition := ⟨6,12,[(3,0,10),(1,11,10)],[0,2,4,5,6,7],277757952⟩

theorem verified0001_1963 : state0001_1963.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1963 (by kernel_check_true)

def state0001_1964 : PriceSearch.SearchPosition := ⟨6,13,[(3,0,10),(1,11,12)],[0,2,4,5,6,7],280952832⟩

theorem verified0001_1964 : state0001_1964.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1964 (by kernel_check_true)

def state0001_1965 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,10),(1,1,8)],[0,2,4,5,6,7],264732672⟩

theorem verified0001_1965 : state0001_1965.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1965 (by kernel_check_true)

def state0001_1966 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,10),(1,1,9)],[0,2,4,5,6,7],264732672⟩

theorem verified0001_1966 : state0001_1966.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1966 (by kernel_check_true)

def state0001_1967 : PriceSearch.SearchPosition := ⟨6,12,[(3,0,10),(1,11,7)],[0,2,4,5,6,7],284884992⟩

theorem verified0001_1967 : state0001_1967.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1967 (by kernel_check_true)

def state0001_1968 : PriceSearch.SearchPosition := ⟨6,12,[(3,0,10),(1,11,5)],[0,2,4,5,6,7],283410432⟩

theorem verified0001_1968 : state0001_1968.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1968 (by kernel_check_true)

def state0001_1969 : PriceSearch.SearchPosition := ⟨6,12,[(3,0,10),(1,11,6)],[0,2,4,5,6,7],283410432⟩

theorem verified0001_1969 : state0001_1969.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1969 (by kernel_check_true)

def state0001_1970 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,10),(1,10,3)],[0,2,4,5,6,7],292257792⟩

theorem verified0001_1970 : state0001_1970.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1970 (by kernel_check_true)

def state0001_1971 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,10),(1,10,4)],[0,2,4,5,6,7],292257792⟩

theorem verified0001_1971 : state0001_1971.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1971 (by kernel_check_true)

def state0001_1972 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,10),(1,8,7)],[0,2,4,5,6,7],283901952⟩

theorem verified0001_1972 : state0001_1972.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1972 (by kernel_check_true)

def state0001_1973 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,10),(1,9,7)],[0,2,4,5,6,7],283901952⟩

theorem verified0001_1973 : state0001_1973.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1973 (by kernel_check_true)

def state0001_1974 : PriceSearch.SearchPosition := ⟨6,12,[(3,0,10),(1,11,8)],[0,2,4,5,6,7],282181632⟩

theorem verified0001_1974 : state0001_1974.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1974 (by kernel_check_true)

def state0001_1975 : PriceSearch.SearchPosition := ⟨6,12,[(3,0,10),(1,11,9)],[0,2,4,5,6,7],282181632⟩

theorem verified0001_1975 : state0001_1975.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1975 (by kernel_check_true)

def state0001_1976 : PriceSearch.SearchPosition := ⟨6,12,[(3,0,10),(1,10,11)],[0,2,4,5,6,7],284147712⟩

theorem verified0001_1976 : state0001_1976.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1976 (by kernel_check_true)

def state0001_1977 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,10),(1,8,3)],[0,2,4,5,6,7],286359552⟩

theorem verified0001_1977 : state0001_1977.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1977 (by kernel_check_true)

def state0001_1978 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,10),(1,8,4)],[0,2,4,5,6,7],286359552⟩

theorem verified0001_1978 : state0001_1978.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1978 (by kernel_check_true)

def state0001_1979 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,10),(1,9,3)],[0,2,4,5,6,7],286359552⟩

theorem verified0001_1979 : state0001_1979.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1979 (by kernel_check_true)

def state0001_1980 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,10),(1,9,4)],[0,2,4,5,6,7],286359552⟩

theorem verified0001_1980 : state0001_1980.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1980 (by kernel_check_true)

def state0001_1981 : PriceSearch.SearchPosition := ⟨6,12,[(3,0,10),(1,8,11)],[0,2,4,5,6,7],279724032⟩

theorem verified0001_1981 : state0001_1981.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1981 (by kernel_check_true)

def state0001_1982 : PriceSearch.SearchPosition := ⟨6,12,[(3,0,10),(1,9,11)],[0,2,4,5,6,7],279724032⟩

theorem verified0001_1982 : state0001_1982.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1982 (by kernel_check_true)

def state0001_1983 : PriceSearch.SearchPosition := ⟨6,12,[(3,0,10),(1,3,11)],[0,2,4,5,6,7],273088512⟩

theorem verified0001_1983 : state0001_1983.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1983 (by kernel_check_true)

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state0001_1984 : PriceSearch.SearchPosition := ⟨6,12,[(3,0,10),(1,4,11)],[0,2,4,5,6,7],273088512⟩

theorem verified0001_1984 : state0001_1984.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1984 (by kernel_check_true)

def state0001_1985 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,10),(1,5,3)],[0,2,4,5,6,7],284884992⟩

theorem verified0001_1985 : state0001_1985.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1985 (by kernel_check_true)

def state0001_1986 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,10),(1,6,4)],[0,2,4,5,6,7],284884992⟩

theorem verified0001_1986 : state0001_1986.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1986 (by kernel_check_true)

def state0001_1987 : PriceSearch.SearchPosition := ⟨6,12,[(3,0,10),(1,5,11)],[0,2,4,5,6,7],278495232⟩

theorem verified0001_1987 : state0001_1987.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1987 (by kernel_check_true)

def state0001_1988 : PriceSearch.SearchPosition := ⟨6,12,[(3,0,10),(1,6,11)],[0,2,4,5,6,7],278495232⟩

theorem verified0001_1988 : state0001_1988.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1988 (by kernel_check_true)

def state0001_1989 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,10),(1,5,4)],[0,2,4,5,6,7],282918912⟩

theorem verified0001_1989 : state0001_1989.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1989 (by kernel_check_true)

def state0001_1990 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,10),(1,6,3)],[0,2,4,5,6,7],282918912⟩

theorem verified0001_1990 : state0001_1990.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1990 (by kernel_check_true)

def state0001_1991 : PriceSearch.SearchPosition := ⟨6,12,[(3,0,10),(1,7,11)],[0,2,4,5,6,7],277020672⟩

theorem verified0001_1991 : state0001_1991.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1991 (by kernel_check_true)

def state0001_1992 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,10),(1,1,5)],[0,2,4,5,6,7],261783552⟩

theorem verified0001_1992 : state0001_1992.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1992 (by kernel_check_true)

def state0001_1993 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,10),(1,1,6)],[0,2,4,5,6,7],261783552⟩

theorem verified0001_1993 : state0001_1993.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1993 (by kernel_check_true)

def state0001_1994 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,10),(1,1,7)],[0,2,4,5,6,7],260800512⟩

theorem verified0001_1994 : state0001_1994.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1994 (by kernel_check_true)

def state0001_1995 : PriceSearch.SearchPosition := ⟨6,12,[(3,0,10),(1,11,1)],[0,2,4,5,6,7],294469632⟩

theorem verified0001_1995 : state0001_1995.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1995 (by kernel_check_true)

def state0001_1996 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,10),(1,10,7)],[0,2,4,5,6,7],285376512⟩

theorem verified0001_1996 : state0001_1996.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1996 (by kernel_check_true)

def state0001_1997 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,10),(1,10,5)],[0,2,4,5,6,7],284393472⟩

theorem verified0001_1997 : state0001_1997.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1997 (by kernel_check_true)

def state0001_1998 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,10),(1,10,6)],[0,2,4,5,6,7],284393472⟩

theorem verified0001_1998 : state0001_1998.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1998 (by kernel_check_true)

def state0001_1999 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,10),(1,3,4)],[0,2,4,5,6,7],283410432⟩

theorem verified0001_1999 : state0001_1999.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1999 (by kernel_check_true)

def state0001_2000 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,10),(1,4,3)],[0,2,4,5,6,7],283410432⟩

theorem verified0001_2000 : state0001_2000.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2000 (by kernel_check_true)

def state0001_2001 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,10),(1,10,8)],[0,2,4,5,6,7],284884992⟩

theorem verified0001_2001 : state0001_2001.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2001 (by kernel_check_true)

def state0001_2002 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,10),(1,10,9)],[0,2,4,5,6,7],284884992⟩

theorem verified0001_2002 : state0001_2002.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2002 (by kernel_check_true)

def state0001_2003 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,10),(1,3,8)],[0,2,4,5,6,7],273088512⟩

theorem verified0001_2003 : state0001_2003.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2003 (by kernel_check_true)

def state0001_2004 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,10),(1,3,9)],[0,2,4,5,6,7],273088512⟩

theorem verified0001_2004 : state0001_2004.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2004 (by kernel_check_true)

def state0001_2005 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,10),(1,4,8)],[0,2,4,5,6,7],273088512⟩

theorem verified0001_2005 : state0001_2005.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2005 (by kernel_check_true)

def state0001_2006 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,10),(1,4,9)],[0,2,4,5,6,7],273088512⟩

theorem verified0001_2006 : state0001_2006.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2006 (by kernel_check_true)

def state0001_2007 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,10),(1,8,5)],[0,2,4,5,6,7],279478272⟩

theorem verified0001_2007 : state0001_2007.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2007 (by kernel_check_true)

def state0001_2008 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,10),(1,8,6)],[0,2,4,5,6,7],279478272⟩

theorem verified0001_2008 : state0001_2008.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2008 (by kernel_check_true)

def state0001_2009 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,10),(1,8,9)],[0,2,4,5,6,7],274563072⟩

theorem verified0001_2009 : state0001_2009.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2009 (by kernel_check_true)

def state0001_2010 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,10),(1,8,10)],[0,2,4,5,6,7],276037632⟩

theorem verified0001_2010 : state0001_2010.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2010 (by kernel_check_true)

def state0001_2011 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,10),(1,9,5)],[0,2,4,5,6,7],279478272⟩

theorem verified0001_2011 : state0001_2011.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2011 (by kernel_check_true)

def state0001_2012 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,10),(1,9,6)],[0,2,4,5,6,7],279478272⟩

theorem verified0001_2012 : state0001_2012.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2012 (by kernel_check_true)

def state0001_2013 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,10),(1,9,8)],[0,2,4,5,6,7],274563072⟩

theorem verified0001_2013 : state0001_2013.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2013 (by kernel_check_true)

def state0001_2014 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,10),(1,9,10)],[0,2,4,5,6,7],276037632⟩

theorem verified0001_2014 : state0001_2014.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2014 (by kernel_check_true)

def state0001_2015 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,10),(1,3,10)],[0,2,4,5,6,7],270139392⟩

theorem verified0001_2015 : state0001_2015.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2015 (by kernel_check_true)

def state0001_2016 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,10),(1,4,10)],[0,2,4,5,6,7],270139392⟩

theorem verified0001_2016 : state0001_2016.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2016 (by kernel_check_true)

def state0001_2017 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,10),(1,5,10)],[0,2,4,5,6,7],273088512⟩

theorem verified0001_2017 : state0001_2017.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2017 (by kernel_check_true)

def state0001_2018 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,10),(1,6,10)],[0,2,4,5,6,7],273088512⟩

theorem verified0001_2018 : state0001_2018.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2018 (by kernel_check_true)

def state0001_2019 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,10),(1,7,8)],[0,2,4,5,6,7],278495232⟩

theorem verified0001_2019 : state0001_2019.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2019 (by kernel_check_true)

def state0001_2020 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,10),(1,7,9)],[0,2,4,5,6,7],278495232⟩

theorem verified0001_2020 : state0001_2020.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2020 (by kernel_check_true)

def state0001_2021 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,10),(1,7,10)],[0,2,4,5,6,7],271122432⟩

theorem verified0001_2021 : state0001_2021.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2021 (by kernel_check_true)

def state0001_2022 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,10),(1,5,8)],[0,2,4,5,6,7],277020672⟩

theorem verified0001_2022 : state0001_2022.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2022 (by kernel_check_true)

def state0001_2023 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,10),(1,5,9)],[0,2,4,5,6,7],277020672⟩

theorem verified0001_2023 : state0001_2023.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2023 (by kernel_check_true)

def state0001_2024 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,10),(1,6,8)],[0,2,4,5,6,7],277020672⟩

theorem verified0001_2024 : state0001_2024.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2024 (by kernel_check_true)

def state0001_2025 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,10),(1,6,9)],[0,2,4,5,6,7],277020672⟩

theorem verified0001_2025 : state0001_2025.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2025 (by kernel_check_true)

def state0001_2026 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,10),(1,7,3)],[0,2,4,5,6,7],280952832⟩

theorem verified0001_2026 : state0001_2026.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2026 (by kernel_check_true)

def state0001_2027 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,10),(1,7,4)],[0,2,4,5,6,7],280952832⟩

theorem verified0001_2027 : state0001_2027.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2027 (by kernel_check_true)

def state0001_2028 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,10),(1,5,7)],[0,2,4,5,6,7],276037632⟩

theorem verified0001_2028 : state0001_2028.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2028 (by kernel_check_true)

def state0001_2029 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,10),(1,6,7)],[0,2,4,5,6,7],276037632⟩

theorem verified0001_2029 : state0001_2029.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2029 (by kernel_check_true)

def state0001_2030 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,10),(1,10,1)],[0,2,4,5,6,7],306020352⟩

theorem verified0001_2030 : state0001_2030.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2030 (by kernel_check_true)

def state0001_2031 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,10),(1,3,1)],[0,2,4,5,6,7],284393472⟩

theorem verified0001_2031 : state0001_2031.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2031 (by kernel_check_true)

def state0001_2032 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,10),(1,4,1)],[0,2,4,5,6,7],284393472⟩

theorem verified0001_2032 : state0001_2032.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2032 (by kernel_check_true)

def state0001_2033 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,10),(1,8,1)],[0,2,4,5,6,7],289308672⟩

theorem verified0001_2033 : state0001_2033.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2033 (by kernel_check_true)

def state0001_2034 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,10),(1,9,1)],[0,2,4,5,6,7],289308672⟩

theorem verified0001_2034 : state0001_2034.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2034 (by kernel_check_true)

def state0001_2035 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,10),(1,3,5)],[0,2,4,5,6,7],274071552⟩

theorem verified0001_2035 : state0001_2035.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2035 (by kernel_check_true)

def state0001_2036 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,8),(1,0,2),(2,1,2),(4,1,3)],[0,5,6,7],869793792⟩

theorem verified0001_2036 : state0001_2036.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2036 (by kernel_check_true)

def state0001_2037 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,8),(1,0,2),(2,1,2),(4,1,10)],[0,5,6,7],823590912⟩

theorem verified0001_2037 : state0001_2037.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2037 (by kernel_check_true)

def state0001_2038 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,8),(1,0,2),(2,1,2),(4,1,0)],[0,5,6,7],822607872⟩

theorem verified0001_2038 : state0001_2038.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2038 (by kernel_check_true)

def state0001_2039 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,8),(1,0,2),(2,1,2),(4,1,9)],[0,5,6,7],822607872⟩

theorem verified0001_2039 : state0001_2039.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2039 (by kernel_check_true)

def state0001_2040 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,8),(1,0,2),(2,1,2),(4,1,5)],[0,5,6,7],818675712⟩

theorem verified0001_2040 : state0001_2040.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2040 (by kernel_check_true)

def state0001_2041 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,8),(1,0,2),(2,1,2),(4,1,7)],[0,5,6,7],818675712⟩

theorem verified0001_2041 : state0001_2041.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2041 (by kernel_check_true)

def state0001_2042 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,8),(1,0,2),(2,1,2)],[0,4,5,6,7],657457152⟩

private def saved0001_2042 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_2036 verified0001_2036 (
    PriceSearch.Saved.insert state0001_2037 verified0001_2037 (
    PriceSearch.Saved.insert state0001_2038 verified0001_2038 (
    PriceSearch.Saved.insert state0001_2039 verified0001_2039 (
    PriceSearch.Saved.insert state0001_2040 verified0001_2040 (
    PriceSearch.Saved.insert state0001_2041 verified0001_2041 (
    PriceSearch.Saved.empty ledger0001 ranks0001))))))

theorem verified0001_2042 : state0001_2042.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_2042 state0001_2042 (by kernel_check_true)

def state0001_2043 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,8),(1,0,2),(2,1,3)],[0,4,5,6,7],597491712⟩

theorem verified0001_2043 : state0001_2043.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2043 (by kernel_check_true)

def state0001_2044 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,8),(1,0,2),(2,1,10)],[0,4,5,6,7],593559552⟩

theorem verified0001_2044 : state0001_2044.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2044 (by kernel_check_true)

def state0001_2045 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,8),(1,0,2),(2,1,8)],[0,4,5,6,7],597491712⟩

theorem verified0001_2045 : state0001_2045.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2045 (by kernel_check_true)

def state0001_2046 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,8),(1,0,2),(2,1,6)],[0,4,5,6,7],587661312⟩

theorem verified0001_2046 : state0001_2046.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2046 (by kernel_check_true)

def state0001_2047 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,8),(1,0,2),(2,1,5)],[0,4,5,6,7],587661312⟩

theorem verified0001_2047 : state0001_2047.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2047 (by kernel_check_true)

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state0001_2048 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,8),(1,0,2),(2,1,9)],[0,4,5,6,7],588644352⟩

theorem verified0001_2048 : state0001_2048.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2048 (by kernel_check_true)

def state0001_2049 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,8),(1,0,2),(2,1,7)],[0,4,5,6,7],587661312⟩

theorem verified0001_2049 : state0001_2049.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2049 (by kernel_check_true)

def state0001_2050 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,8),(1,0,2),(2,1,4)],[0,4,5,6,7],597491712⟩

theorem verified0001_2050 : state0001_2050.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2050 (by kernel_check_true)

def state0001_2051 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,8),(1,0,2),(2,10,2)],[0,4,5,6,7],549322752⟩

theorem verified0001_2051 : state0001_2051.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2051 (by kernel_check_true)

def state0001_2052 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,8),(1,0,2),(2,1,0)],[0,4,5,6,7],553254912⟩

theorem verified0001_2052 : state0001_2052.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2052 (by kernel_check_true)

def state0001_2053 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,8),(1,0,2),(2,3,2)],[0,4,5,6,7],538509312⟩

theorem verified0001_2053 : state0001_2053.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2053 (by kernel_check_true)

def state0001_2054 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,8),(1,0,3),(2,1,3)],[0,4,5,6,7],605356032⟩

theorem verified0001_2054 : state0001_2054.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2054 (by kernel_check_true)

def state0001_2055 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,8),(1,0,3),(2,1,2)],[0,4,5,6,7],597491712⟩

theorem verified0001_2055 : state0001_2055.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2055 (by kernel_check_true)

def state0001_2056 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,8),(1,0,4),(2,1,2)],[0,4,5,6,7],597491712⟩

theorem verified0001_2056 : state0001_2056.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2056 (by kernel_check_true)

def state0001_2057 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,8),(1,0,10),(2,1,10)],[0,4,5,6,7],596017152⟩

theorem verified0001_2057 : state0001_2057.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2057 (by kernel_check_true)

def state0001_2058 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,8),(1,0,10),(2,1,2)],[0,4,5,6,7],593559552⟩

theorem verified0001_2058 : state0001_2058.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2058 (by kernel_check_true)

def state0001_2059 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,8),(1,0,10),(2,1,3)],[0,4,5,6,7],567508992⟩

theorem verified0001_2059 : state0001_2059.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2059 (by kernel_check_true)

def state0001_2060 : PriceSearch.SearchPosition := ⟨5,12,[(3,0,8),(1,0,10),(2,1,11)],[0,4,5,6,7],562839552⟩

theorem verified0001_2060 : state0001_2060.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2060 (by kernel_check_true)

def state0001_2061 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,8),(1,0,8),(2,1,2)],[0,4,5,6,7],597491712⟩

theorem verified0001_2061 : state0001_2061.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2061 (by kernel_check_true)

def state0001_2062 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,8),(1,0,8),(2,1,8)],[0,4,5,6,7],590610432⟩

theorem verified0001_2062 : state0001_2062.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2062 (by kernel_check_true)

def state0001_2063 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,8),(1,0,9),(2,1,9)],[0,4,5,6,7],593559552⟩

theorem verified0001_2063 : state0001_2063.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2063 (by kernel_check_true)

def state0001_2064 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,8),(1,0,9),(2,1,2)],[0,4,5,6,7],588644352⟩

theorem verified0001_2064 : state0001_2064.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2064 (by kernel_check_true)

def state0001_2065 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,8),(1,0,5),(2,1,2)],[0,4,5,6,7],587661312⟩

theorem verified0001_2065 : state0001_2065.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2065 (by kernel_check_true)

def state0001_2066 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,8),(1,0,5),(2,1,5)],[0,4,5,6,7],584712192⟩

theorem verified0001_2066 : state0001_2066.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2066 (by kernel_check_true)

def state0001_2067 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,8),(1,0,6),(2,1,2)],[0,4,5,6,7],587661312⟩

theorem verified0001_2067 : state0001_2067.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2067 (by kernel_check_true)

def state0001_2068 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,8),(1,0,6),(2,1,6)],[0,4,5,6,7],584712192⟩

theorem verified0001_2068 : state0001_2068.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2068 (by kernel_check_true)

def state0001_2069 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,8),(1,0,7),(2,1,7)],[0,4,5,6,7],589627392⟩

theorem verified0001_2069 : state0001_2069.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2069 (by kernel_check_true)

def state0001_2070 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,8),(1,0,7),(2,1,2)],[0,4,5,6,7],587661312⟩

theorem verified0001_2070 : state0001_2070.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2070 (by kernel_check_true)

def state0001_2071 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,8),(1,0,2)],[0,2,4,5,6,7],419561472⟩

private def saved0001_2071 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_2042 verified0001_2042 (
    PriceSearch.Saved.insert state0001_2043 verified0001_2043 (
    PriceSearch.Saved.insert state0001_2044 verified0001_2044 (
    PriceSearch.Saved.insert state0001_2045 verified0001_2045 (
    PriceSearch.Saved.insert state0001_2046 verified0001_2046 (
    PriceSearch.Saved.insert state0001_2047 verified0001_2047 (
    PriceSearch.Saved.insert state0001_2048 verified0001_2048 (
    PriceSearch.Saved.insert state0001_2049 verified0001_2049 (
    PriceSearch.Saved.insert state0001_2050 verified0001_2050 (
    PriceSearch.Saved.insert state0001_2051 verified0001_2051 (
    PriceSearch.Saved.insert state0001_2052 verified0001_2052 (
    PriceSearch.Saved.insert state0001_2053 verified0001_2053 (
    PriceSearch.Saved.empty ledger0001 ranks0001))))))))))))

theorem verified0001_2071 : state0001_2071.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_2071 state0001_2071 (by kernel_check_true)

def state0001_2072 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,8),(1,0,10)],[0,2,4,5,6,7],389578752⟩

private def saved0001_2072 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_2057 verified0001_2057 (
    PriceSearch.Saved.insert state0001_2058 verified0001_2058 (
    PriceSearch.Saved.insert state0001_2059 verified0001_2059 (
    PriceSearch.Saved.insert state0001_2060 verified0001_2060 (
    PriceSearch.Saved.empty ledger0001 ranks0001))))

theorem verified0001_2072 : state0001_2072.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_2072 state0001_2072 (by kernel_check_true)

def state0001_2073 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,8),(1,0,3)],[0,2,4,5,6,7],394985472⟩

private def saved0001_2073 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_2054 verified0001_2054 (
    PriceSearch.Saved.insert state0001_2055 verified0001_2055 (
    PriceSearch.Saved.empty ledger0001 ranks0001))

theorem verified0001_2073 : state0001_2073.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_2073 state0001_2073 (by kernel_check_true)

def state0001_2074 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,8),(1,0,9)],[0,2,4,5,6,7],392036352⟩

private def saved0001_2074 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_2063 verified0001_2063 (
    PriceSearch.Saved.insert state0001_2064 verified0001_2064 (
    PriceSearch.Saved.empty ledger0001 ranks0001))

theorem verified0001_2074 : state0001_2074.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_2074 state0001_2074 (by kernel_check_true)

def state0001_2075 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,8),(1,0,4)],[0,2,4,5,6,7],394985472⟩

private def saved0001_2075 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_2056 verified0001_2056 (
    PriceSearch.Saved.empty ledger0001 ranks0001)

theorem verified0001_2075 : state0001_2075.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_2075 state0001_2075 (by kernel_check_true)

def state0001_2076 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,8),(1,0,6)],[0,2,4,5,6,7],384172032⟩

private def saved0001_2076 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_2067 verified0001_2067 (
    PriceSearch.Saved.insert state0001_2068 verified0001_2068 (
    PriceSearch.Saved.empty ledger0001 ranks0001))

theorem verified0001_2076 : state0001_2076.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_2076 state0001_2076 (by kernel_check_true)

def state0001_2077 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,8),(1,0,8)],[0,2,4,5,6,7],376307712⟩

private def saved0001_2077 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_2061 verified0001_2061 (
    PriceSearch.Saved.insert state0001_2062 verified0001_2062 (
    PriceSearch.Saved.empty ledger0001 ranks0001))

theorem verified0001_2077 : state0001_2077.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_2077 state0001_2077 (by kernel_check_true)

def state0001_2078 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,8),(1,0,7)],[0,2,4,5,6,7],382205952⟩

private def saved0001_2078 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_2069 verified0001_2069 (
    PriceSearch.Saved.insert state0001_2070 verified0001_2070 (
    PriceSearch.Saved.empty ledger0001 ranks0001))

theorem verified0001_2078 : state0001_2078.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_2078 state0001_2078 (by kernel_check_true)

def state0001_2079 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,8),(1,0,5)],[0,2,4,5,6,7],384172032⟩

private def saved0001_2079 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_2065 verified0001_2065 (
    PriceSearch.Saved.insert state0001_2066 verified0001_2066 (
    PriceSearch.Saved.empty ledger0001 ranks0001))

theorem verified0001_2079 : state0001_2079.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_2079 state0001_2079 (by kernel_check_true)

def state0001_2080 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,8),(1,0,1)],[0,2,4,5,6,7],383188992⟩

theorem verified0001_2080 : state0001_2080.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2080 (by kernel_check_true)

def state0001_2081 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,8),(1,10,2)],[0,2,4,5,6,7],320765952⟩

theorem verified0001_2081 : state0001_2081.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2081 (by kernel_check_true)

def state0001_2082 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,8),(1,8,2)],[0,2,4,5,6,7],321257472⟩

theorem verified0001_2082 : state0001_2082.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2082 (by kernel_check_true)

def state0001_2083 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,8),(1,1,2)],[0,2,4,5,6,7],297664512⟩

theorem verified0001_2083 : state0001_2083.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2083 (by kernel_check_true)

def state0001_2084 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,8),(1,9,2)],[0,2,4,5,6,7],313393152⟩

theorem verified0001_2084 : state0001_2084.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2084 (by kernel_check_true)

def state0001_2085 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,8),(1,5,2)],[0,2,4,5,6,7],312410112⟩

theorem verified0001_2085 : state0001_2085.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2085 (by kernel_check_true)

def state0001_2086 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,8),(1,6,2)],[0,2,4,5,6,7],312410112⟩

theorem verified0001_2086 : state0001_2086.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2086 (by kernel_check_true)

def state0001_2087 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,8),(1,3,2)],[0,2,4,5,6,7],308477952⟩

theorem verified0001_2087 : state0001_2087.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2087 (by kernel_check_true)

def state0001_2088 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,8),(1,4,2)],[0,2,4,5,6,7],308477952⟩

theorem verified0001_2088 : state0001_2088.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2088 (by kernel_check_true)

def state0001_2089 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,8),(1,7,2)],[0,2,4,5,6,7],310444032⟩

theorem verified0001_2089 : state0001_2089.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2089 (by kernel_check_true)

def state0001_2090 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,8),(1,1,8)],[0,2,4,5,6,7],268173312⟩

theorem verified0001_2090 : state0001_2090.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2090 (by kernel_check_true)

def state0001_2091 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,8),(1,1,3)],[0,2,4,5,6,7],271122432⟩

theorem verified0001_2091 : state0001_2091.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2091 (by kernel_check_true)

def state0001_2092 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,8),(1,1,4)],[0,2,4,5,6,7],271122432⟩

theorem verified0001_2092 : state0001_2092.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2092 (by kernel_check_true)

def state0001_2093 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,8),(1,10,3)],[0,2,4,5,6,7],286851072⟩

theorem verified0001_2093 : state0001_2093.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2093 (by kernel_check_true)

def state0001_2094 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,8),(1,10,4)],[0,2,4,5,6,7],286851072⟩

theorem verified0001_2094 : state0001_2094.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2094 (by kernel_check_true)

def state0001_2095 : PriceSearch.SearchPosition := ⟨6,12,[(3,0,8),(1,10,11)],[0,2,4,5,6,7],279478272⟩

theorem verified0001_2095 : state0001_2095.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2095 (by kernel_check_true)

def state0001_2096 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,8),(1,1,10)],[0,2,4,5,6,7],265715712⟩

theorem verified0001_2096 : state0001_2096.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2096 (by kernel_check_true)

def state0001_2097 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,8),(1,10,7)],[0,2,4,5,6,7],284393472⟩

theorem verified0001_2097 : state0001_2097.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2097 (by kernel_check_true)

def state0001_2098 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,8),(1,10,5)],[0,2,4,5,6,7],282918912⟩

theorem verified0001_2098 : state0001_2098.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2098 (by kernel_check_true)

def state0001_2099 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,8),(1,10,6)],[0,2,4,5,6,7],282918912⟩

theorem verified0001_2099 : state0001_2099.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2099 (by kernel_check_true)

def state0001_2100 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,8),(1,9,7)],[0,2,4,5,6,7],284884992⟩

theorem verified0001_2100 : state0001_2100.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2100 (by kernel_check_true)

def state0001_2101 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,8),(1,10,8)],[0,2,4,5,6,7],277512192⟩

theorem verified0001_2101 : state0001_2101.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2101 (by kernel_check_true)

def state0001_2102 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,8),(1,10,9)],[0,2,4,5,6,7],280952832⟩

theorem verified0001_2102 : state0001_2102.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2102 (by kernel_check_true)

def state0001_2103 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,8),(1,8,10)],[0,2,4,5,6,7],281444352⟩

theorem verified0001_2103 : state0001_2103.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2103 (by kernel_check_true)

def state0001_2104 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,8),(1,9,8)],[0,2,4,5,6,7],269156352⟩

theorem verified0001_2104 : state0001_2104.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2104 (by kernel_check_true)

def state0001_2105 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,8),(1,9,10)],[0,2,4,5,6,7],278003712⟩

theorem verified0001_2105 : state0001_2105.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2105 (by kernel_check_true)

def state0001_2106 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,8),(1,3,10)],[0,2,4,5,6,7],272105472⟩

theorem verified0001_2106 : state0001_2106.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2106 (by kernel_check_true)

def state0001_2107 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,8),(1,4,10)],[0,2,4,5,6,7],272105472⟩

theorem verified0001_2107 : state0001_2107.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2107 (by kernel_check_true)

def state0001_2108 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,8),(1,5,3)],[0,2,4,5,6,7],281444352⟩

theorem verified0001_2108 : state0001_2108.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2108 (by kernel_check_true)

def state0001_2109 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,8),(1,6,4)],[0,2,4,5,6,7],281444352⟩

theorem verified0001_2109 : state0001_2109.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2109 (by kernel_check_true)

def state0001_2110 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,8),(1,5,10)],[0,2,4,5,6,7],276037632⟩

theorem verified0001_2110 : state0001_2110.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2110 (by kernel_check_true)

def state0001_2111 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,8),(1,6,10)],[0,2,4,5,6,7],276037632⟩

theorem verified0001_2111 : state0001_2111.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2111 (by kernel_check_true)

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state0001_2112 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,8),(1,7,10)],[0,2,4,5,6,7],274563072⟩

theorem verified0001_2112 : state0001_2112.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2112 (by kernel_check_true)

def state0001_2113 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,8),(1,1,9)],[0,2,4,5,6,7],258342912⟩

theorem verified0001_2113 : state0001_2113.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2113 (by kernel_check_true)

def state0001_2114 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,8),(1,1,5)],[0,2,4,5,6,7],260308992⟩

theorem verified0001_2114 : state0001_2114.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2114 (by kernel_check_true)

def state0001_2115 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,8),(1,1,6)],[0,2,4,5,6,7],260308992⟩

theorem verified0001_2115 : state0001_2115.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2115 (by kernel_check_true)

def state0001_2116 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,8),(1,1,7)],[0,2,4,5,6,7],259325952⟩

theorem verified0001_2116 : state0001_2116.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2116 (by kernel_check_true)

def state0001_2117 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,8),(1,10,1)],[0,2,4,5,6,7],293240832⟩

theorem verified0001_2117 : state0001_2117.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2117 (by kernel_check_true)

def state0001_2118 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,8),(1,3,4)],[0,2,4,5,6,7],281935872⟩

theorem verified0001_2118 : state0001_2118.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2118 (by kernel_check_true)

def state0001_2119 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,8),(1,4,3)],[0,2,4,5,6,7],281935872⟩

theorem verified0001_2119 : state0001_2119.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2119 (by kernel_check_true)

def state0001_2120 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,8),(1,8,7)],[0,2,4,5,6,7],283901952⟩

theorem verified0001_2120 : state0001_2120.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2120 (by kernel_check_true)

def state0001_2121 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,8),(1,8,3)],[0,2,4,5,6,7],287834112⟩

theorem verified0001_2121 : state0001_2121.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2121 (by kernel_check_true)

def state0001_2122 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,8),(1,8,4)],[0,2,4,5,6,7],287834112⟩

theorem verified0001_2122 : state0001_2122.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2122 (by kernel_check_true)

def state0001_2123 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,8),(1,9,3)],[0,2,4,5,6,7],283901952⟩

theorem verified0001_2123 : state0001_2123.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2123 (by kernel_check_true)

def state0001_2124 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,8),(1,9,4)],[0,2,4,5,6,7],283901952⟩

theorem verified0001_2124 : state0001_2124.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2124 (by kernel_check_true)

def state0001_2125 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,8),(1,3,7)],[0,2,4,5,6,7],272596992⟩

theorem verified0001_2125 : state0001_2125.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2125 (by kernel_check_true)

def state0001_2126 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,8),(1,3,8)],[0,2,4,5,6,7],269156352⟩

theorem verified0001_2126 : state0001_2126.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2126 (by kernel_check_true)

def state0001_2127 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,8),(1,4,7)],[0,2,4,5,6,7],272596992⟩

theorem verified0001_2127 : state0001_2127.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2127 (by kernel_check_true)

def state0001_2128 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,8),(1,4,8)],[0,2,4,5,6,7],269156352⟩

theorem verified0001_2128 : state0001_2128.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2128 (by kernel_check_true)

def state0001_2129 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,8),(1,8,5)],[0,2,4,5,6,7],279969792⟩

theorem verified0001_2129 : state0001_2129.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2129 (by kernel_check_true)

def state0001_2130 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,8),(1,8,6)],[0,2,4,5,6,7],279969792⟩

theorem verified0001_2130 : state0001_2130.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2130 (by kernel_check_true)

def state0001_2131 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,8),(1,8,9)],[0,2,4,5,6,7],276037632⟩

theorem verified0001_2131 : state0001_2131.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2131 (by kernel_check_true)

def state0001_2132 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,8),(1,5,4)],[0,2,4,5,6,7],279478272⟩

theorem verified0001_2132 : state0001_2132.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2132 (by kernel_check_true)

def state0001_2133 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,8),(1,6,3)],[0,2,4,5,6,7],279478272⟩

theorem verified0001_2133 : state0001_2133.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2133 (by kernel_check_true)

def state0001_2134 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,8),(1,5,8)],[0,2,4,5,6,7],269156352⟩

theorem verified0001_2134 : state0001_2134.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2134 (by kernel_check_true)

def state0001_2135 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,8),(1,5,9)],[0,2,4,5,6,7],276037632⟩

theorem verified0001_2135 : state0001_2135.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2135 (by kernel_check_true)

def state0001_2136 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,8),(1,6,8)],[0,2,4,5,6,7],269156352⟩

theorem verified0001_2136 : state0001_2136.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2136 (by kernel_check_true)

def state0001_2137 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,8),(1,6,9)],[0,2,4,5,6,7],276037632⟩

theorem verified0001_2137 : state0001_2137.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2137 (by kernel_check_true)

def state0001_2138 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,8),(1,7,3)],[0,2,4,5,6,7],277512192⟩

theorem verified0001_2138 : state0001_2138.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2138 (by kernel_check_true)

def state0001_2139 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,8),(1,7,4)],[0,2,4,5,6,7],277512192⟩

theorem verified0001_2139 : state0001_2139.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2139 (by kernel_check_true)

def state0001_2140 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,8),(1,5,7)],[0,2,4,5,6,7],273580032⟩

theorem verified0001_2140 : state0001_2140.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2140 (by kernel_check_true)

def state0001_2141 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,8),(1,6,7)],[0,2,4,5,6,7],273580032⟩

theorem verified0001_2141 : state0001_2141.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2141 (by kernel_check_true)

def state0001_2142 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,8),(1,3,1)],[0,2,4,5,6,7],283901952⟩

theorem verified0001_2142 : state0001_2142.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2142 (by kernel_check_true)

def state0001_2143 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,8),(1,4,1)],[0,2,4,5,6,7],283901952⟩

theorem verified0001_2143 : state0001_2143.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2143 (by kernel_check_true)

def state0001_2144 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,8),(1,8,1)],[0,2,4,5,6,7],299630592⟩

theorem verified0001_2144 : state0001_2144.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2144 (by kernel_check_true)

def state0001_2145 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,8),(1,9,1)],[0,2,4,5,6,7],282918912⟩

theorem verified0001_2145 : state0001_2145.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2145 (by kernel_check_true)

def state0001_2146 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,8),(1,3,5)],[0,2,4,5,6,7],273580032⟩

theorem verified0001_2146 : state0001_2146.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2146 (by kernel_check_true)

def state0001_2147 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,8),(1,4,6)],[0,2,4,5,6,7],273580032⟩

theorem verified0001_2147 : state0001_2147.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2147 (by kernel_check_true)

def state0001_2148 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,9),(1,0,2),(2,1,2),(4,1,3)],[0,5,6,7],869793792⟩

theorem verified0001_2148 : state0001_2148.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2148 (by kernel_check_true)

def state0001_2149 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,9),(1,0,2),(2,1,2),(4,1,10)],[0,5,6,7],823590912⟩

theorem verified0001_2149 : state0001_2149.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2149 (by kernel_check_true)

def state0001_2150 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,9),(1,0,2),(2,1,2),(4,1,0)],[0,5,6,7],822607872⟩

theorem verified0001_2150 : state0001_2150.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2150 (by kernel_check_true)

def state0001_2151 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,9),(1,0,2),(2,1,2),(4,1,8)],[0,5,6,7],822607872⟩

theorem verified0001_2151 : state0001_2151.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2151 (by kernel_check_true)

def state0001_2152 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,9),(1,0,2),(2,1,2),(4,1,5)],[0,5,6,7],818675712⟩

theorem verified0001_2152 : state0001_2152.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2152 (by kernel_check_true)

def state0001_2153 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,9),(1,0,2),(2,1,2),(4,1,7)],[0,5,6,7],818675712⟩

theorem verified0001_2153 : state0001_2153.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2153 (by kernel_check_true)

def state0001_2154 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,9),(1,0,2),(2,1,2)],[0,4,5,6,7],657457152⟩

private def saved0001_2154 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_2148 verified0001_2148 (
    PriceSearch.Saved.insert state0001_2149 verified0001_2149 (
    PriceSearch.Saved.insert state0001_2150 verified0001_2150 (
    PriceSearch.Saved.insert state0001_2151 verified0001_2151 (
    PriceSearch.Saved.insert state0001_2152 verified0001_2152 (
    PriceSearch.Saved.insert state0001_2153 verified0001_2153 (
    PriceSearch.Saved.empty ledger0001 ranks0001))))))

theorem verified0001_2154 : state0001_2154.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_2154 state0001_2154 (by kernel_check_true)

def state0001_2155 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,9),(1,0,2),(2,1,3)],[0,4,5,6,7],597491712⟩

theorem verified0001_2155 : state0001_2155.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2155 (by kernel_check_true)

def state0001_2156 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,9),(1,0,2),(2,1,10)],[0,4,5,6,7],593559552⟩

theorem verified0001_2156 : state0001_2156.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2156 (by kernel_check_true)

def state0001_2157 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,9),(1,0,2),(2,1,9)],[0,4,5,6,7],597491712⟩

theorem verified0001_2157 : state0001_2157.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2157 (by kernel_check_true)

def state0001_2158 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,9),(1,0,2),(2,1,6)],[0,4,5,6,7],587661312⟩

theorem verified0001_2158 : state0001_2158.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2158 (by kernel_check_true)

def state0001_2159 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,9),(1,0,2),(2,1,5)],[0,4,5,6,7],587661312⟩

theorem verified0001_2159 : state0001_2159.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2159 (by kernel_check_true)

def state0001_2160 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,9),(1,0,2),(2,1,8)],[0,4,5,6,7],588644352⟩

theorem verified0001_2160 : state0001_2160.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2160 (by kernel_check_true)

def state0001_2161 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,9),(1,0,2),(2,1,7)],[0,4,5,6,7],587661312⟩

theorem verified0001_2161 : state0001_2161.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2161 (by kernel_check_true)

def state0001_2162 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,9),(1,0,2),(2,1,4)],[0,4,5,6,7],597491712⟩

theorem verified0001_2162 : state0001_2162.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2162 (by kernel_check_true)

def state0001_2163 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,9),(1,0,2),(2,10,2)],[0,4,5,6,7],549322752⟩

theorem verified0001_2163 : state0001_2163.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2163 (by kernel_check_true)

def state0001_2164 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,9),(1,0,2),(2,1,0)],[0,4,5,6,7],553254912⟩

theorem verified0001_2164 : state0001_2164.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2164 (by kernel_check_true)

def state0001_2165 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,9),(1,0,2),(2,3,2)],[0,4,5,6,7],538509312⟩

theorem verified0001_2165 : state0001_2165.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2165 (by kernel_check_true)

def state0001_2166 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,9),(1,0,3),(2,1,3)],[0,4,5,6,7],605356032⟩

theorem verified0001_2166 : state0001_2166.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2166 (by kernel_check_true)

def state0001_2167 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,9),(1,0,3),(2,1,2)],[0,4,5,6,7],597491712⟩

theorem verified0001_2167 : state0001_2167.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2167 (by kernel_check_true)

def state0001_2168 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,9),(1,0,4),(2,1,2)],[0,4,5,6,7],597491712⟩

theorem verified0001_2168 : state0001_2168.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2168 (by kernel_check_true)

def state0001_2169 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,9),(1,0,10),(2,1,10)],[0,4,5,6,7],596017152⟩

theorem verified0001_2169 : state0001_2169.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2169 (by kernel_check_true)

def state0001_2170 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,9),(1,0,10),(2,1,2)],[0,4,5,6,7],593559552⟩

theorem verified0001_2170 : state0001_2170.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2170 (by kernel_check_true)

def state0001_2171 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,9),(1,0,10),(2,1,3)],[0,4,5,6,7],567508992⟩

theorem verified0001_2171 : state0001_2171.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2171 (by kernel_check_true)

def state0001_2172 : PriceSearch.SearchPosition := ⟨5,12,[(3,0,9),(1,0,10),(2,1,11)],[0,4,5,6,7],562839552⟩

theorem verified0001_2172 : state0001_2172.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2172 (by kernel_check_true)

def state0001_2173 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,9),(1,0,8),(2,1,8)],[0,4,5,6,7],593559552⟩

theorem verified0001_2173 : state0001_2173.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2173 (by kernel_check_true)

def state0001_2174 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,9),(1,0,8),(2,1,2)],[0,4,5,6,7],588644352⟩

theorem verified0001_2174 : state0001_2174.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2174 (by kernel_check_true)

def state0001_2175 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,9),(1,0,9),(2,1,2)],[0,4,5,6,7],597491712⟩

theorem verified0001_2175 : state0001_2175.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2175 (by kernel_check_true)

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state0001_2176 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,9),(1,0,9),(2,1,9)],[0,4,5,6,7],590610432⟩

theorem verified0001_2176 : state0001_2176.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2176 (by kernel_check_true)

def state0001_2177 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,9),(1,0,5),(2,1,2)],[0,4,5,6,7],587661312⟩

theorem verified0001_2177 : state0001_2177.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2177 (by kernel_check_true)

def state0001_2178 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,9),(1,0,5),(2,1,5)],[0,4,5,6,7],584712192⟩

theorem verified0001_2178 : state0001_2178.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2178 (by kernel_check_true)

def state0001_2179 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,9),(1,0,6),(2,1,2)],[0,4,5,6,7],587661312⟩

theorem verified0001_2179 : state0001_2179.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2179 (by kernel_check_true)

def state0001_2180 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,9),(1,0,6),(2,1,6)],[0,4,5,6,7],584712192⟩

theorem verified0001_2180 : state0001_2180.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2180 (by kernel_check_true)

def state0001_2181 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,9),(1,0,7),(2,1,7)],[0,4,5,6,7],589627392⟩

theorem verified0001_2181 : state0001_2181.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2181 (by kernel_check_true)

def state0001_2182 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,9),(1,0,7),(2,1,2)],[0,4,5,6,7],587661312⟩

theorem verified0001_2182 : state0001_2182.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2182 (by kernel_check_true)

def state0001_2183 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,9),(1,0,2)],[0,2,4,5,6,7],419561472⟩

private def saved0001_2183 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_2154 verified0001_2154 (
    PriceSearch.Saved.insert state0001_2155 verified0001_2155 (
    PriceSearch.Saved.insert state0001_2156 verified0001_2156 (
    PriceSearch.Saved.insert state0001_2157 verified0001_2157 (
    PriceSearch.Saved.insert state0001_2158 verified0001_2158 (
    PriceSearch.Saved.insert state0001_2159 verified0001_2159 (
    PriceSearch.Saved.insert state0001_2160 verified0001_2160 (
    PriceSearch.Saved.insert state0001_2161 verified0001_2161 (
    PriceSearch.Saved.insert state0001_2162 verified0001_2162 (
    PriceSearch.Saved.insert state0001_2163 verified0001_2163 (
    PriceSearch.Saved.insert state0001_2164 verified0001_2164 (
    PriceSearch.Saved.insert state0001_2165 verified0001_2165 (
    PriceSearch.Saved.empty ledger0001 ranks0001))))))))))))

theorem verified0001_2183 : state0001_2183.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_2183 state0001_2183 (by kernel_check_true)

def state0001_2184 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,9),(1,0,10)],[0,2,4,5,6,7],389578752⟩

private def saved0001_2184 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_2169 verified0001_2169 (
    PriceSearch.Saved.insert state0001_2170 verified0001_2170 (
    PriceSearch.Saved.insert state0001_2171 verified0001_2171 (
    PriceSearch.Saved.insert state0001_2172 verified0001_2172 (
    PriceSearch.Saved.empty ledger0001 ranks0001))))

theorem verified0001_2184 : state0001_2184.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_2184 state0001_2184 (by kernel_check_true)

def state0001_2185 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,9),(1,0,3)],[0,2,4,5,6,7],394985472⟩

private def saved0001_2185 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_2166 verified0001_2166 (
    PriceSearch.Saved.insert state0001_2167 verified0001_2167 (
    PriceSearch.Saved.empty ledger0001 ranks0001))

theorem verified0001_2185 : state0001_2185.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_2185 state0001_2185 (by kernel_check_true)

def state0001_2186 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,9),(1,0,8)],[0,2,4,5,6,7],392036352⟩

private def saved0001_2186 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_2173 verified0001_2173 (
    PriceSearch.Saved.insert state0001_2174 verified0001_2174 (
    PriceSearch.Saved.empty ledger0001 ranks0001))

theorem verified0001_2186 : state0001_2186.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_2186 state0001_2186 (by kernel_check_true)

def state0001_2187 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,9),(1,0,4)],[0,2,4,5,6,7],394985472⟩

private def saved0001_2187 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_2168 verified0001_2168 (
    PriceSearch.Saved.empty ledger0001 ranks0001)

theorem verified0001_2187 : state0001_2187.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_2187 state0001_2187 (by kernel_check_true)

def state0001_2188 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,9),(1,0,6)],[0,2,4,5,6,7],384172032⟩

private def saved0001_2188 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_2179 verified0001_2179 (
    PriceSearch.Saved.insert state0001_2180 verified0001_2180 (
    PriceSearch.Saved.empty ledger0001 ranks0001))

theorem verified0001_2188 : state0001_2188.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_2188 state0001_2188 (by kernel_check_true)

def state0001_2189 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,9),(1,0,9)],[0,2,4,5,6,7],376307712⟩

private def saved0001_2189 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_2175 verified0001_2175 (
    PriceSearch.Saved.insert state0001_2176 verified0001_2176 (
    PriceSearch.Saved.empty ledger0001 ranks0001))

theorem verified0001_2189 : state0001_2189.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_2189 state0001_2189 (by kernel_check_true)

def state0001_2190 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,9),(1,0,7)],[0,2,4,5,6,7],382205952⟩

private def saved0001_2190 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_2181 verified0001_2181 (
    PriceSearch.Saved.insert state0001_2182 verified0001_2182 (
    PriceSearch.Saved.empty ledger0001 ranks0001))

theorem verified0001_2190 : state0001_2190.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_2190 state0001_2190 (by kernel_check_true)

def state0001_2191 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,9),(1,0,5)],[0,2,4,5,6,7],384172032⟩

private def saved0001_2191 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_2177 verified0001_2177 (
    PriceSearch.Saved.insert state0001_2178 verified0001_2178 (
    PriceSearch.Saved.empty ledger0001 ranks0001))

theorem verified0001_2191 : state0001_2191.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_2191 state0001_2191 (by kernel_check_true)

def state0001_2192 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,9),(1,0,1)],[0,2,4,5,6,7],383188992⟩

theorem verified0001_2192 : state0001_2192.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2192 (by kernel_check_true)

def state0001_2193 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,9),(1,10,2)],[0,2,4,5,6,7],320765952⟩

theorem verified0001_2193 : state0001_2193.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2193 (by kernel_check_true)

def state0001_2194 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,9),(1,9,2)],[0,2,4,5,6,7],321257472⟩

theorem verified0001_2194 : state0001_2194.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2194 (by kernel_check_true)

def state0001_2195 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,9),(1,1,2)],[0,2,4,5,6,7],297664512⟩

theorem verified0001_2195 : state0001_2195.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2195 (by kernel_check_true)

def state0001_2196 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,9),(1,8,2)],[0,2,4,5,6,7],313393152⟩

theorem verified0001_2196 : state0001_2196.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2196 (by kernel_check_true)

def state0001_2197 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,9),(1,5,2)],[0,2,4,5,6,7],312410112⟩

theorem verified0001_2197 : state0001_2197.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2197 (by kernel_check_true)

def state0001_2198 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,9),(1,6,2)],[0,2,4,5,6,7],312410112⟩

theorem verified0001_2198 : state0001_2198.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2198 (by kernel_check_true)

def state0001_2199 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,9),(1,3,2)],[0,2,4,5,6,7],308477952⟩

theorem verified0001_2199 : state0001_2199.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2199 (by kernel_check_true)

def state0001_2200 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,9),(1,4,2)],[0,2,4,5,6,7],308477952⟩

theorem verified0001_2200 : state0001_2200.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2200 (by kernel_check_true)

def state0001_2201 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,9),(1,7,2)],[0,2,4,5,6,7],310444032⟩

theorem verified0001_2201 : state0001_2201.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2201 (by kernel_check_true)

def state0001_2202 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,9),(1,1,9)],[0,2,4,5,6,7],268173312⟩

theorem verified0001_2202 : state0001_2202.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2202 (by kernel_check_true)

def state0001_2203 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,9),(1,1,3)],[0,2,4,5,6,7],271122432⟩

theorem verified0001_2203 : state0001_2203.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2203 (by kernel_check_true)

def state0001_2204 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,9),(1,1,4)],[0,2,4,5,6,7],271122432⟩

theorem verified0001_2204 : state0001_2204.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2204 (by kernel_check_true)

def state0001_2205 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,9),(1,10,3)],[0,2,4,5,6,7],286851072⟩

theorem verified0001_2205 : state0001_2205.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2205 (by kernel_check_true)

def state0001_2206 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,9),(1,10,4)],[0,2,4,5,6,7],286851072⟩

theorem verified0001_2206 : state0001_2206.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2206 (by kernel_check_true)

def state0001_2207 : PriceSearch.SearchPosition := ⟨6,12,[(3,0,9),(1,10,11)],[0,2,4,5,6,7],279478272⟩

theorem verified0001_2207 : state0001_2207.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2207 (by kernel_check_true)

def state0001_2208 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,9),(1,1,10)],[0,2,4,5,6,7],265715712⟩

theorem verified0001_2208 : state0001_2208.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2208 (by kernel_check_true)

def state0001_2209 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,9),(1,10,7)],[0,2,4,5,6,7],284393472⟩

theorem verified0001_2209 : state0001_2209.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2209 (by kernel_check_true)

def state0001_2210 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,9),(1,10,5)],[0,2,4,5,6,7],282918912⟩

theorem verified0001_2210 : state0001_2210.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2210 (by kernel_check_true)

def state0001_2211 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,9),(1,10,6)],[0,2,4,5,6,7],282918912⟩

theorem verified0001_2211 : state0001_2211.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2211 (by kernel_check_true)

def state0001_2212 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,9),(1,8,7)],[0,2,4,5,6,7],284884992⟩

theorem verified0001_2212 : state0001_2212.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2212 (by kernel_check_true)

def state0001_2213 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,9),(1,10,8)],[0,2,4,5,6,7],280952832⟩

theorem verified0001_2213 : state0001_2213.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2213 (by kernel_check_true)

def state0001_2214 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,9),(1,10,9)],[0,2,4,5,6,7],277512192⟩

theorem verified0001_2214 : state0001_2214.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2214 (by kernel_check_true)

def state0001_2215 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,9),(1,8,9)],[0,2,4,5,6,7],269156352⟩

theorem verified0001_2215 : state0001_2215.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2215 (by kernel_check_true)

def state0001_2216 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,9),(1,8,10)],[0,2,4,5,6,7],278003712⟩

theorem verified0001_2216 : state0001_2216.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2216 (by kernel_check_true)

def state0001_2217 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,9),(1,9,10)],[0,2,4,5,6,7],281444352⟩

theorem verified0001_2217 : state0001_2217.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2217 (by kernel_check_true)

def state0001_2218 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,9),(1,3,10)],[0,2,4,5,6,7],272105472⟩

theorem verified0001_2218 : state0001_2218.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2218 (by kernel_check_true)

def state0001_2219 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,9),(1,4,10)],[0,2,4,5,6,7],272105472⟩

theorem verified0001_2219 : state0001_2219.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2219 (by kernel_check_true)

def state0001_2220 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,9),(1,5,3)],[0,2,4,5,6,7],281444352⟩

theorem verified0001_2220 : state0001_2220.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2220 (by kernel_check_true)

def state0001_2221 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,9),(1,6,4)],[0,2,4,5,6,7],281444352⟩

theorem verified0001_2221 : state0001_2221.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2221 (by kernel_check_true)

def state0001_2222 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,9),(1,5,10)],[0,2,4,5,6,7],276037632⟩

theorem verified0001_2222 : state0001_2222.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2222 (by kernel_check_true)

def state0001_2223 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,9),(1,6,10)],[0,2,4,5,6,7],276037632⟩

theorem verified0001_2223 : state0001_2223.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2223 (by kernel_check_true)

def state0001_2224 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,9),(1,7,10)],[0,2,4,5,6,7],274563072⟩

theorem verified0001_2224 : state0001_2224.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2224 (by kernel_check_true)

def state0001_2225 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,9),(1,1,8)],[0,2,4,5,6,7],258342912⟩

theorem verified0001_2225 : state0001_2225.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2225 (by kernel_check_true)

def state0001_2226 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,9),(1,1,5)],[0,2,4,5,6,7],260308992⟩

theorem verified0001_2226 : state0001_2226.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2226 (by kernel_check_true)

def state0001_2227 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,9),(1,1,6)],[0,2,4,5,6,7],260308992⟩

theorem verified0001_2227 : state0001_2227.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2227 (by kernel_check_true)

def state0001_2228 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,9),(1,1,7)],[0,2,4,5,6,7],259325952⟩

theorem verified0001_2228 : state0001_2228.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2228 (by kernel_check_true)

def state0001_2229 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,9),(1,10,1)],[0,2,4,5,6,7],293240832⟩

theorem verified0001_2229 : state0001_2229.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2229 (by kernel_check_true)

def state0001_2230 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,9),(1,3,4)],[0,2,4,5,6,7],281935872⟩

theorem verified0001_2230 : state0001_2230.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2230 (by kernel_check_true)

def state0001_2231 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,9),(1,4,3)],[0,2,4,5,6,7],281935872⟩

theorem verified0001_2231 : state0001_2231.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2231 (by kernel_check_true)

def state0001_2232 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,9),(1,9,7)],[0,2,4,5,6,7],283901952⟩

theorem verified0001_2232 : state0001_2232.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2232 (by kernel_check_true)

def state0001_2233 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,9),(1,8,3)],[0,2,4,5,6,7],283901952⟩

theorem verified0001_2233 : state0001_2233.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2233 (by kernel_check_true)

def state0001_2234 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,9),(1,8,4)],[0,2,4,5,6,7],283901952⟩

theorem verified0001_2234 : state0001_2234.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2234 (by kernel_check_true)

def state0001_2235 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,9),(1,9,3)],[0,2,4,5,6,7],287834112⟩

theorem verified0001_2235 : state0001_2235.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2235 (by kernel_check_true)

def state0001_2236 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,9),(1,9,4)],[0,2,4,5,6,7],287834112⟩

theorem verified0001_2236 : state0001_2236.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2236 (by kernel_check_true)

def state0001_2237 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,9),(1,3,7)],[0,2,4,5,6,7],272596992⟩

theorem verified0001_2237 : state0001_2237.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2237 (by kernel_check_true)

def state0001_2238 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,9),(1,3,9)],[0,2,4,5,6,7],269156352⟩

theorem verified0001_2238 : state0001_2238.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2238 (by kernel_check_true)

def state0001_2239 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,9),(1,4,7)],[0,2,4,5,6,7],272596992⟩

theorem verified0001_2239 : state0001_2239.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2239 (by kernel_check_true)

end Levine.BookPair.PriceChecks.Subtrees
