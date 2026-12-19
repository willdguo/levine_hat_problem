import Levine.RankThreePriceMachine
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowModel
open RankThreePriceMachine (test)
open GraphCutSpan.Kernel renaming Segment → Holds, segment → tile, combine → join

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile1536 : Holds test 1536 1540 :=
  @tile test 1536 4 (by kernel_check_true)

private theorem tile1540 : Holds test 1540 1544 :=
  @tile test 1540 4 (by kernel_check_true)

private theorem tile1544 : Holds test 1544 1548 :=
  @tile test 1544 4 (by kernel_check_true)

private theorem tile1548 : Holds test 1548 1552 :=
  @tile test 1548 4 (by kernel_check_true)

private theorem tile1552 : Holds test 1552 1556 :=
  @tile test 1552 4 (by kernel_check_true)

private theorem tile1556 : Holds test 1556 1560 :=
  @tile test 1556 4 (by kernel_check_true)

private theorem tile1560 : Holds test 1560 1564 :=
  @tile test 1560 4 (by kernel_check_true)

private theorem tile1564 : Holds test 1564 1568 :=
  @tile test 1564 4 (by kernel_check_true)

private theorem tile1568 : Holds test 1568 1572 :=
  @tile test 1568 4 (by kernel_check_true)

private theorem tile1572 : Holds test 1572 1576 :=
  @tile test 1572 4 (by kernel_check_true)

private theorem tile1576 : Holds test 1576 1580 :=
  @tile test 1576 4 (by kernel_check_true)

private theorem tile1580 : Holds test 1580 1584 :=
  @tile test 1580 4 (by kernel_check_true)

private theorem tile1584 : Holds test 1584 1588 :=
  @tile test 1584 4 (by kernel_check_true)

private theorem tile1588 : Holds test 1588 1592 :=
  @tile test 1588 4 (by kernel_check_true)

private theorem tile1592 : Holds test 1592 1596 :=
  @tile test 1592 4 (by kernel_check_true)

private theorem tile1596 : Holds test 1596 1600 :=
  @tile test 1596 4 (by kernel_check_true)

private theorem tile1600 : Holds test 1600 1604 :=
  @tile test 1600 4 (by kernel_check_true)

private theorem tile1604 : Holds test 1604 1608 :=
  @tile test 1604 4 (by kernel_check_true)

private theorem tile1608 : Holds test 1608 1612 :=
  @tile test 1608 4 (by kernel_check_true)

private theorem tile1612 : Holds test 1612 1616 :=
  @tile test 1612 4 (by kernel_check_true)

private theorem tile1616 : Holds test 1616 1620 :=
  @tile test 1616 4 (by kernel_check_true)

private theorem tile1620 : Holds test 1620 1624 :=
  @tile test 1620 4 (by kernel_check_true)

private theorem tile1624 : Holds test 1624 1628 :=
  @tile test 1624 4 (by kernel_check_true)

private theorem tile1628 : Holds test 1628 1632 :=
  @tile test 1628 4 (by kernel_check_true)

private theorem tile1632 : Holds test 1632 1636 :=
  @tile test 1632 4 (by kernel_check_true)

private theorem tile1636 : Holds test 1636 1637 :=
  @tile test 1636 1 (by kernel_check_true)

private theorem tile1637 : Holds test 1637 1638 :=
  @tile test 1637 1 (by kernel_check_true)

private theorem tile1638 : Holds test 1638 1639 :=
  @tile test 1638 1 (by kernel_check_true)

private theorem tile1639 : Holds test 1639 1640 :=
  @tile test 1639 1 (by kernel_check_true)

private theorem tile1640 : Holds test 1640 1641 :=
  @tile test 1640 1 (by kernel_check_true)

private theorem tile1641 : Holds test 1641 1642 :=
  @tile test 1641 1 (by kernel_check_true)

private theorem tile1642 : Holds test 1642 1643 :=
  @tile test 1642 1 (by kernel_check_true)

private theorem tile1643 : Holds test 1643 1644 :=
  @tile test 1643 1 (by kernel_check_true)

private theorem tile1644 : Holds test 1644 1648 :=
  @tile test 1644 4 (by kernel_check_true)

private theorem tile1648 : Holds test 1648 1652 :=
  @tile test 1648 4 (by kernel_check_true)

private theorem tile1652 : Holds test 1652 1656 :=
  @tile test 1652 4 (by kernel_check_true)

private theorem tile1656 : Holds test 1656 1660 :=
  @tile test 1656 4 (by kernel_check_true)

private theorem tile1660 : Holds test 1660 1664 :=
  @tile test 1660 4 (by kernel_check_true)

private theorem tile1664 : Holds test 1664 1668 :=
  @tile test 1664 4 (by kernel_check_true)

private theorem tile1668 : Holds test 1668 1669 :=
  @tile test 1668 1 (by kernel_check_true)

private theorem tile1669 : Holds test 1669 1670 :=
  @tile test 1669 1 (by kernel_check_true)

private theorem tile1670 : Holds test 1670 1671 :=
  @tile test 1670 1 (by kernel_check_true)

private theorem tile1671 : Holds test 1671 1672 :=
  @tile test 1671 1 (by kernel_check_true)

private theorem tile1672 : Holds test 1672 1676 :=
  @tile test 1672 4 (by kernel_check_true)

private theorem tile1676 : Holds test 1676 1680 :=
  @tile test 1676 4 (by kernel_check_true)

private theorem tile1680 : Holds test 1680 1684 :=
  @tile test 1680 4 (by kernel_check_true)

private theorem tile1684 : Holds test 1684 1688 :=
  @tile test 1684 4 (by kernel_check_true)

private theorem tile1688 : Holds test 1688 1692 :=
  @tile test 1688 4 (by kernel_check_true)

private theorem tile1692 : Holds test 1692 1696 :=
  @tile test 1692 4 (by kernel_check_true)

private theorem tile1696 : Holds test 1696 1700 :=
  @tile test 1696 4 (by kernel_check_true)

private theorem tile1700 : Holds test 1700 1704 :=
  @tile test 1700 4 (by kernel_check_true)

private theorem tile1704 : Holds test 1704 1708 :=
  @tile test 1704 4 (by kernel_check_true)

private theorem tile1708 : Holds test 1708 1712 :=
  @tile test 1708 4 (by kernel_check_true)

private theorem tile1712 : Holds test 1712 1716 :=
  @tile test 1712 4 (by kernel_check_true)

private theorem tile1716 : Holds test 1716 1720 :=
  @tile test 1716 4 (by kernel_check_true)

private theorem tile1720 : Holds test 1720 1724 :=
  @tile test 1720 4 (by kernel_check_true)

private theorem tile1724 : Holds test 1724 1728 :=
  @tile test 1724 4 (by kernel_check_true)

private theorem tile1728 : Holds test 1728 1732 :=
  @tile test 1728 4 (by kernel_check_true)

private theorem tile1732 : Holds test 1732 1736 :=
  @tile test 1732 4 (by kernel_check_true)

private theorem tile1736 : Holds test 1736 1740 :=
  @tile test 1736 4 (by kernel_check_true)

private theorem tile1740 : Holds test 1740 1744 :=
  @tile test 1740 4 (by kernel_check_true)

private theorem tile1744 : Holds test 1744 1748 :=
  @tile test 1744 4 (by kernel_check_true)

private theorem tile1748 : Holds test 1748 1752 :=
  @tile test 1748 4 (by kernel_check_true)

private theorem tile1752 : Holds test 1752 1756 :=
  @tile test 1752 4 (by kernel_check_true)

private theorem tile1756 : Holds test 1756 1760 :=
  @tile test 1756 4 (by kernel_check_true)

private theorem tile1760 : Holds test 1760 1764 :=
  @tile test 1760 4 (by kernel_check_true)

private theorem tile1764 : Holds test 1764 1768 :=
  @tile test 1764 4 (by kernel_check_true)

private theorem tile1768 : Holds test 1768 1772 :=
  @tile test 1768 4 (by kernel_check_true)

private theorem tile1772 : Holds test 1772 1776 :=
  @tile test 1772 4 (by kernel_check_true)

private theorem tile1776 : Holds test 1776 1780 :=
  @tile test 1776 4 (by kernel_check_true)

private theorem tile1780 : Holds test 1780 1784 :=
  @tile test 1780 4 (by kernel_check_true)

private theorem tile1784 : Holds test 1784 1788 :=
  @tile test 1784 4 (by kernel_check_true)

private theorem tile1788 : Holds test 1788 1792 :=
  @tile test 1788 4 (by kernel_check_true)

theorem rows1536 : Holds test 1536 1792 :=
  (join (join (join (join (join (join tile1536 tile1540) (join tile1544 tile1548)) (join (join tile1552 tile1556) (join tile1560 (join tile1564 tile1568)))) (join (join (join tile1572 tile1576) (join tile1580 tile1584)) (join (join tile1588 tile1592) (join tile1596 (join tile1600 tile1604))))) (join (join (join (join tile1608 tile1612) (join tile1616 tile1620)) (join (join tile1624 tile1628) (join tile1632 (join tile1636 tile1637)))) (join (join (join tile1638 tile1639) (join tile1640 tile1641)) (join (join tile1642 tile1643) (join tile1644 (join tile1648 tile1652)))))) (join (join (join (join (join tile1656 tile1660) (join tile1664 tile1668)) (join (join tile1669 tile1670) (join tile1671 (join tile1672 tile1676)))) (join (join (join tile1680 tile1684) (join tile1688 tile1692)) (join (join tile1696 tile1700) (join tile1704 (join tile1708 tile1712))))) (join (join (join (join tile1716 tile1720) (join tile1724 tile1728)) (join (join tile1732 tile1736) (join tile1740 (join tile1744 tile1748)))) (join (join (join tile1752 tile1756) (join tile1760 (join tile1764 tile1768))) (join (join tile1772 tile1776) (join tile1780 (join tile1784 tile1788)))))))

end Levine.RankThreeLowModel
