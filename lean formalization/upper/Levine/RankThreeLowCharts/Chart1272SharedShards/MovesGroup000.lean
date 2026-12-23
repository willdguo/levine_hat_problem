import Levine.RankThreeLowCharts.Chart1272SharedShards.Input
import Levine.RankThreeLowCharts.Chart1272SharedShards.PricesGroup001
import Levine.RankThreeLowCharts.Chart1272SharedShards.PricesGroup002
import Levine.RankThreeLowCharts.Chart1272SharedShards.PricesGroup004
import Levine.RankThreeLowCharts.Chart1272SharedShards.PricesGroup005
import Levine.RankThreeLowCharts.Chart1272SharedShards.PricesGroup000
import Levine.RankThreeLowCharts.Chart1272SharedShards.PricesGroup003
import Levine.RankThreeLowCharts.Chart1272SharedShards.PricesGroup007
import Levine.RankThreeLowCharts.Chart1272SharedShards.PricesGroup006

namespace Levine.RankThreeLowCharts.Chart1272
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move111761 : moveTest 111761 = true := by kernel_check_true
private theorem target111761 : target (flat 111761) = 47890 := of_decide_eq_true (by kernel_check_true)

private theorem move111762 : moveTest 111762 = true := by kernel_check_true
private theorem target111762 : target (flat 111762) = 47865 := of_decide_eq_true (by kernel_check_true)

private theorem move111763 : moveTest 111763 = true := by kernel_check_true
private theorem target111763 : target (flat 111763) = 47863 := of_decide_eq_true (by kernel_check_true)

private theorem move111764 : moveTest 111764 = true := by kernel_check_true
private theorem target111764 : target (flat 111764) = 47933 := of_decide_eq_true (by kernel_check_true)

private theorem move111765 : moveTest 111765 = true := by kernel_check_true
private theorem target111765 : target (flat 111765) = 47931 := of_decide_eq_true (by kernel_check_true)

private theorem move111766 : moveTest 111766 = true := by kernel_check_true
private theorem target111766 : target (flat 111766) = 47889 := of_decide_eq_true (by kernel_check_true)

private theorem move111767 : moveTest 111767 = true := by kernel_check_true
private theorem target111767 : target (flat 111767) = 47888 := of_decide_eq_true (by kernel_check_true)

private theorem move111768 : moveTest 111768 = true := by kernel_check_true
private theorem target111768 : target (flat 111768) = 47880 := of_decide_eq_true (by kernel_check_true)

private theorem move111769 : moveTest 111769 = true := by kernel_check_true
private theorem target111769 : target (flat 111769) = 47876 := of_decide_eq_true (by kernel_check_true)

private theorem move111770 : moveTest 111770 = true := by kernel_check_true
private theorem target111770 : target (flat 111770) = 47947 := of_decide_eq_true (by kernel_check_true)

private theorem move111771 : moveTest 111771 = true := by kernel_check_true
private theorem target111771 : target (flat 111771) = 47943 := of_decide_eq_true (by kernel_check_true)

private theorem move111772 : moveTest 111772 = true := by kernel_check_true
private theorem target111772 : target (flat 111772) = 47877 := of_decide_eq_true (by kernel_check_true)

private theorem move111773 : moveTest 111773 = true := by kernel_check_true
private theorem target111773 : target (flat 111773) = 47873 := of_decide_eq_true (by kernel_check_true)

private theorem move111774 : moveTest 111774 = true := by kernel_check_true
private theorem target111774 : target (flat 111774) = 47944 := of_decide_eq_true (by kernel_check_true)

private theorem move111775 : moveTest 111775 = true := by kernel_check_true
private theorem target111775 : target (flat 111775) = 47923 := of_decide_eq_true (by kernel_check_true)

private theorem move111776 : moveTest 111776 = true := by kernel_check_true
private theorem target111776 : target (flat 111776) = 47940 := of_decide_eq_true (by kernel_check_true)

theorem moves0 (a : ℕ) (lo : 111761 ≤ a) (hi : a < 111777) :
    CheckedAddress a := by
  have choice : a = 111761 ∨ a = 111762 ∨ a = 111763 ∨ a = 111764 ∨ a = 111765 ∨ a = 111766 ∨ a = 111767 ∨ a = 111768 ∨ a = 111769 ∨ a = 111770 ∨ a = 111771 ∨ a = 111772 ∨ a = 111773 ∨ a = 111774 ∨ a = 111775 ∨ a = 111776 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target111761]
    exact ⟨move111761, price47890⟩
  · unfold CheckedAddress
    rw [target111762]
    exact ⟨move111762, price47865⟩
  · unfold CheckedAddress
    rw [target111763]
    exact ⟨move111763, price47863⟩
  · unfold CheckedAddress
    rw [target111764]
    exact ⟨move111764, price47933⟩
  · unfold CheckedAddress
    rw [target111765]
    exact ⟨move111765, price47931⟩
  · unfold CheckedAddress
    rw [target111766]
    exact ⟨move111766, price47889⟩
  · unfold CheckedAddress
    rw [target111767]
    exact ⟨move111767, price47888⟩
  · unfold CheckedAddress
    rw [target111768]
    exact ⟨move111768, price47880⟩
  · unfold CheckedAddress
    rw [target111769]
    exact ⟨move111769, price47876⟩
  · unfold CheckedAddress
    rw [target111770]
    exact ⟨move111770, price47947⟩
  · unfold CheckedAddress
    rw [target111771]
    exact ⟨move111771, price47943⟩
  · unfold CheckedAddress
    rw [target111772]
    exact ⟨move111772, price47877⟩
  · unfold CheckedAddress
    rw [target111773]
    exact ⟨move111773, price47873⟩
  · unfold CheckedAddress
    rw [target111774]
    exact ⟨move111774, price47944⟩
  · unfold CheckedAddress
    rw [target111775]
    exact ⟨move111775, price47923⟩
  · unfold CheckedAddress
    rw [target111776]
    exact ⟨move111776, price47940⟩

private theorem move111777 : moveTest 111777 = true := by kernel_check_true
private theorem target111777 : target (flat 111777) = 47918 := of_decide_eq_true (by kernel_check_true)

private theorem move111778 : moveTest 111778 = true := by kernel_check_true
private theorem target111778 : target (flat 111778) = 47924 := of_decide_eq_true (by kernel_check_true)

private theorem move111779 : moveTest 111779 = true := by kernel_check_true
private theorem target111779 : target (flat 111779) = 47921 := of_decide_eq_true (by kernel_check_true)

private theorem move111780 : moveTest 111780 = true := by kernel_check_true
private theorem target111780 : target (flat 111780) = 47919 := of_decide_eq_true (by kernel_check_true)

private theorem move111781 : moveTest 111781 = true := by kernel_check_true
private theorem target111781 : target (flat 111781) = 47879 := of_decide_eq_true (by kernel_check_true)

private theorem move111782 : moveTest 111782 = true := by kernel_check_true
private theorem target111782 : target (flat 111782) = 47875 := of_decide_eq_true (by kernel_check_true)

private theorem move111783 : moveTest 111783 = true := by kernel_check_true
private theorem target111783 : target (flat 111783) = 47946 := of_decide_eq_true (by kernel_check_true)

private theorem move111784 : moveTest 111784 = true := by kernel_check_true
private theorem target111784 : target (flat 111784) = 47920 := of_decide_eq_true (by kernel_check_true)

private theorem move111785 : moveTest 111785 = true := by kernel_check_true
private theorem target111785 : target (flat 111785) = 47942 := of_decide_eq_true (by kernel_check_true)

private theorem move111786 : moveTest 111786 = true := by kernel_check_true
private theorem target111786 : target (flat 111786) = 47878 := of_decide_eq_true (by kernel_check_true)

private theorem move111787 : moveTest 111787 = true := by kernel_check_true
private theorem target111787 : target (flat 111787) = 47874 := of_decide_eq_true (by kernel_check_true)

private theorem move111788 : moveTest 111788 = true := by kernel_check_true
private theorem target111788 : target (flat 111788) = 47945 := of_decide_eq_true (by kernel_check_true)

private theorem move111789 : moveTest 111789 = true := by kernel_check_true
private theorem target111789 : target (flat 111789) = 47941 := of_decide_eq_true (by kernel_check_true)

private theorem move111790 : moveTest 111790 = true := by kernel_check_true
private theorem target111790 : target (flat 111790) = 47850 := of_decide_eq_true (by kernel_check_true)

private theorem move111791 : moveTest 111791 = true := by kernel_check_true
private theorem target111791 : target (flat 111791) = 47864 := of_decide_eq_true (by kernel_check_true)

private theorem move111792 : moveTest 111792 = true := by kernel_check_true
private theorem target111792 : target (flat 111792) = 47862 := of_decide_eq_true (by kernel_check_true)

theorem moves1 (a : ℕ) (lo : 111777 ≤ a) (hi : a < 111793) :
    CheckedAddress a := by
  have choice : a = 111777 ∨ a = 111778 ∨ a = 111779 ∨ a = 111780 ∨ a = 111781 ∨ a = 111782 ∨ a = 111783 ∨ a = 111784 ∨ a = 111785 ∨ a = 111786 ∨ a = 111787 ∨ a = 111788 ∨ a = 111789 ∨ a = 111790 ∨ a = 111791 ∨ a = 111792 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target111777]
    exact ⟨move111777, price47918⟩
  · unfold CheckedAddress
    rw [target111778]
    exact ⟨move111778, price47924⟩
  · unfold CheckedAddress
    rw [target111779]
    exact ⟨move111779, price47921⟩
  · unfold CheckedAddress
    rw [target111780]
    exact ⟨move111780, price47919⟩
  · unfold CheckedAddress
    rw [target111781]
    exact ⟨move111781, price47879⟩
  · unfold CheckedAddress
    rw [target111782]
    exact ⟨move111782, price47875⟩
  · unfold CheckedAddress
    rw [target111783]
    exact ⟨move111783, price47946⟩
  · unfold CheckedAddress
    rw [target111784]
    exact ⟨move111784, price47920⟩
  · unfold CheckedAddress
    rw [target111785]
    exact ⟨move111785, price47942⟩
  · unfold CheckedAddress
    rw [target111786]
    exact ⟨move111786, price47878⟩
  · unfold CheckedAddress
    rw [target111787]
    exact ⟨move111787, price47874⟩
  · unfold CheckedAddress
    rw [target111788]
    exact ⟨move111788, price47945⟩
  · unfold CheckedAddress
    rw [target111789]
    exact ⟨move111789, price47941⟩
  · unfold CheckedAddress
    rw [target111790]
    exact ⟨move111790, price47850⟩
  · unfold CheckedAddress
    rw [target111791]
    exact ⟨move111791, price47864⟩
  · unfold CheckedAddress
    rw [target111792]
    exact ⟨move111792, price47862⟩

private theorem move111793 : moveTest 111793 = true := by kernel_check_true
private theorem target111793 : target (flat 111793) = 47932 := of_decide_eq_true (by kernel_check_true)

private theorem move111794 : moveTest 111794 = true := by kernel_check_true
private theorem target111794 : target (flat 111794) = 47922 := of_decide_eq_true (by kernel_check_true)

private theorem move111795 : moveTest 111795 = true := by kernel_check_true
private theorem target111795 : target (flat 111795) = 47925 := of_decide_eq_true (by kernel_check_true)

private theorem move111796 : moveTest 111796 = true := by kernel_check_true
private theorem target111796 : target (flat 111796) = 47851 := of_decide_eq_true (by kernel_check_true)

private theorem move111797 : moveTest 111797 = true := by kernel_check_true
private theorem target111797 : target (flat 111797) = 47872 := of_decide_eq_true (by kernel_check_true)

private theorem move111798 : moveTest 111798 = true := by kernel_check_true
private theorem target111798 : target (flat 111798) = 47903 := of_decide_eq_true (by kernel_check_true)

private theorem move111799 : moveTest 111799 = true := by kernel_check_true
private theorem target111799 : target (flat 111799) = 47904 := of_decide_eq_true (by kernel_check_true)

private theorem move111800 : moveTest 111800 = true := by kernel_check_true
private theorem target111800 : target (flat 111800) = 47867 := of_decide_eq_true (by kernel_check_true)

private theorem move111801 : moveTest 111801 = true := by kernel_check_true
private theorem target111801 : target (flat 111801) = 47936 := of_decide_eq_true (by kernel_check_true)

private theorem move111802 : moveTest 111802 = true := by kernel_check_true
private theorem target111802 : target (flat 111802) = 47905 := of_decide_eq_true (by kernel_check_true)

private theorem move111803 : moveTest 111803 = true := by kernel_check_true
private theorem target111803 : target (flat 111803) = 47907 := of_decide_eq_true (by kernel_check_true)

private theorem move111804 : moveTest 111804 = true := by kernel_check_true
private theorem target111804 : target (flat 111804) = 47868 := of_decide_eq_true (by kernel_check_true)

private theorem move111805 : moveTest 111805 = true := by kernel_check_true
private theorem target111805 : target (flat 111805) = 47906 := of_decide_eq_true (by kernel_check_true)

private theorem move111806 : moveTest 111806 = true := by kernel_check_true
private theorem target111806 : target (flat 111806) = 47856 := of_decide_eq_true (by kernel_check_true)

private theorem move111807 : moveTest 111807 = true := by kernel_check_true
private theorem target111807 : target (flat 111807) = 47976 := of_decide_eq_true (by kernel_check_true)

private theorem move111808 : moveTest 111808 = true := by kernel_check_true
private theorem target111808 : target (flat 111808) = 47977 := of_decide_eq_true (by kernel_check_true)

theorem moves2 (a : ℕ) (lo : 111793 ≤ a) (hi : a < 111809) :
    CheckedAddress a := by
  have choice : a = 111793 ∨ a = 111794 ∨ a = 111795 ∨ a = 111796 ∨ a = 111797 ∨ a = 111798 ∨ a = 111799 ∨ a = 111800 ∨ a = 111801 ∨ a = 111802 ∨ a = 111803 ∨ a = 111804 ∨ a = 111805 ∨ a = 111806 ∨ a = 111807 ∨ a = 111808 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target111793]
    exact ⟨move111793, price47932⟩
  · unfold CheckedAddress
    rw [target111794]
    exact ⟨move111794, price47922⟩
  · unfold CheckedAddress
    rw [target111795]
    exact ⟨move111795, price47925⟩
  · unfold CheckedAddress
    rw [target111796]
    exact ⟨move111796, price47851⟩
  · unfold CheckedAddress
    rw [target111797]
    exact ⟨move111797, price47872⟩
  · unfold CheckedAddress
    rw [target111798]
    exact ⟨move111798, price47903⟩
  · unfold CheckedAddress
    rw [target111799]
    exact ⟨move111799, price47904⟩
  · unfold CheckedAddress
    rw [target111800]
    exact ⟨move111800, price47867⟩
  · unfold CheckedAddress
    rw [target111801]
    exact ⟨move111801, price47936⟩
  · unfold CheckedAddress
    rw [target111802]
    exact ⟨move111802, price47905⟩
  · unfold CheckedAddress
    rw [target111803]
    exact ⟨move111803, price47907⟩
  · unfold CheckedAddress
    rw [target111804]
    exact ⟨move111804, price47868⟩
  · unfold CheckedAddress
    rw [target111805]
    exact ⟨move111805, price47906⟩
  · unfold CheckedAddress
    rw [target111806]
    exact ⟨move111806, price47856⟩
  · unfold CheckedAddress
    rw [target111807]
    exact ⟨move111807, price47976⟩
  · unfold CheckedAddress
    rw [target111808]
    exact ⟨move111808, price47977⟩

private theorem move111809 : moveTest 111809 = true := by kernel_check_true
private theorem target111809 : target (flat 111809) = 47955 := of_decide_eq_true (by kernel_check_true)

private theorem move111810 : moveTest 111810 = true := by kernel_check_true
private theorem target111810 : target (flat 111810) = 47956 := of_decide_eq_true (by kernel_check_true)

private theorem move111811 : moveTest 111811 = true := by kernel_check_true
private theorem target111811 : target (flat 111811) = 47866 := of_decide_eq_true (by kernel_check_true)

private theorem move111812 : moveTest 111812 = true := by kernel_check_true
private theorem target111812 : target (flat 111812) = 47841 := of_decide_eq_true (by kernel_check_true)

private theorem move111813 : moveTest 111813 = true := by kernel_check_true
private theorem target111813 : target (flat 111813) = 47885 := of_decide_eq_true (by kernel_check_true)

private theorem move111814 : moveTest 111814 = true := by kernel_check_true
private theorem target111814 : target (flat 111814) = 47891 := of_decide_eq_true (by kernel_check_true)

private theorem move111815 : moveTest 111815 = true := by kernel_check_true
private theorem target111815 : target (flat 111815) = 47902 := of_decide_eq_true (by kernel_check_true)

private theorem move111816 : moveTest 111816 = true := by kernel_check_true
private theorem target111816 : target (flat 111816) = 47900 := of_decide_eq_true (by kernel_check_true)

private theorem move111817 : moveTest 111817 = true := by kernel_check_true
private theorem target111817 : target (flat 111817) = 47899 := of_decide_eq_true (by kernel_check_true)

private theorem move111818 : moveTest 111818 = true := by kernel_check_true
private theorem target111818 : target (flat 111818) = 47930 := of_decide_eq_true (by kernel_check_true)

private theorem move111819 : moveTest 111819 = true := by kernel_check_true
private theorem target111819 : target (flat 111819) = 47886 := of_decide_eq_true (by kernel_check_true)

private theorem move111820 : moveTest 111820 = true := by kernel_check_true
private theorem target111820 : target (flat 111820) = 47901 := of_decide_eq_true (by kernel_check_true)

private theorem move111821 : moveTest 111821 = true := by kernel_check_true
private theorem target111821 : target (flat 111821) = 47967 := of_decide_eq_true (by kernel_check_true)

private theorem move111822 : moveTest 111822 = true := by kernel_check_true
private theorem target111822 : target (flat 111822) = 47883 := of_decide_eq_true (by kernel_check_true)

private theorem move111823 : moveTest 111823 = true := by kernel_check_true
private theorem target111823 : target (flat 111823) = 47854 := of_decide_eq_true (by kernel_check_true)

private theorem move111824 : moveTest 111824 = true := by kernel_check_true
private theorem target111824 : target (flat 111824) = 47951 := of_decide_eq_true (by kernel_check_true)

theorem moves3 (a : ℕ) (lo : 111809 ≤ a) (hi : a < 111825) :
    CheckedAddress a := by
  have choice : a = 111809 ∨ a = 111810 ∨ a = 111811 ∨ a = 111812 ∨ a = 111813 ∨ a = 111814 ∨ a = 111815 ∨ a = 111816 ∨ a = 111817 ∨ a = 111818 ∨ a = 111819 ∨ a = 111820 ∨ a = 111821 ∨ a = 111822 ∨ a = 111823 ∨ a = 111824 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target111809]
    exact ⟨move111809, price47955⟩
  · unfold CheckedAddress
    rw [target111810]
    exact ⟨move111810, price47956⟩
  · unfold CheckedAddress
    rw [target111811]
    exact ⟨move111811, price47866⟩
  · unfold CheckedAddress
    rw [target111812]
    exact ⟨move111812, price47841⟩
  · unfold CheckedAddress
    rw [target111813]
    exact ⟨move111813, price47885⟩
  · unfold CheckedAddress
    rw [target111814]
    exact ⟨move111814, price47891⟩
  · unfold CheckedAddress
    rw [target111815]
    exact ⟨move111815, price47902⟩
  · unfold CheckedAddress
    rw [target111816]
    exact ⟨move111816, price47900⟩
  · unfold CheckedAddress
    rw [target111817]
    exact ⟨move111817, price47899⟩
  · unfold CheckedAddress
    rw [target111818]
    exact ⟨move111818, price47930⟩
  · unfold CheckedAddress
    rw [target111819]
    exact ⟨move111819, price47886⟩
  · unfold CheckedAddress
    rw [target111820]
    exact ⟨move111820, price47901⟩
  · unfold CheckedAddress
    rw [target111821]
    exact ⟨move111821, price47967⟩
  · unfold CheckedAddress
    rw [target111822]
    exact ⟨move111822, price47883⟩
  · unfold CheckedAddress
    rw [target111823]
    exact ⟨move111823, price47854⟩
  · unfold CheckedAddress
    rw [target111824]
    exact ⟨move111824, price47951⟩

end Levine.RankThreeLowCharts.Chart1272
