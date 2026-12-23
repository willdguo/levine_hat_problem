import Levine.RankThreeLowCharts.Chart1051SharedShards.Input
import Levine.RankThreeLowCharts.Chart1051SharedShards.PricesGroup000
import Levine.RankThreeLowCharts.Chart1051SharedShards.PricesGroup002
import Levine.RankThreeLowCharts.Chart1051SharedShards.PricesGroup003

namespace Levine.RankThreeLowCharts.Chart1051
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move107807 : moveTest 107807 = true := by kernel_check_true
private theorem target107807 : target (flat 107807) = 45493 := of_decide_eq_true (by kernel_check_true)

private theorem move107808 : moveTest 107808 = true := by kernel_check_true
private theorem target107808 : target (flat 107808) = 45449 := of_decide_eq_true (by kernel_check_true)

private theorem move107809 : moveTest 107809 = true := by kernel_check_true
private theorem target107809 : target (flat 107809) = 45490 := of_decide_eq_true (by kernel_check_true)

private theorem move107810 : moveTest 107810 = true := by kernel_check_true
private theorem target107810 : target (flat 107810) = 45479 := of_decide_eq_true (by kernel_check_true)

private theorem move107811 : moveTest 107811 = true := by kernel_check_true
private theorem target107811 : target (flat 107811) = 45460 := of_decide_eq_true (by kernel_check_true)

private theorem move107812 : moveTest 107812 = true := by kernel_check_true
private theorem target107812 : target (flat 107812) = 45485 := of_decide_eq_true (by kernel_check_true)

private theorem move107813 : moveTest 107813 = true := by kernel_check_true
private theorem target107813 : target (flat 107813) = 45506 := of_decide_eq_true (by kernel_check_true)

private theorem move107814 : moveTest 107814 = true := by kernel_check_true
private theorem target107814 : target (flat 107814) = 45459 := of_decide_eq_true (by kernel_check_true)

private theorem move107815 : moveTest 107815 = true := by kernel_check_true
private theorem target107815 : target (flat 107815) = 45495 := of_decide_eq_true (by kernel_check_true)

private theorem move107816 : moveTest 107816 = true := by kernel_check_true
private theorem target107816 : target (flat 107816) = 45493 := of_decide_eq_true (by kernel_check_true)

private theorem move107817 : moveTest 107817 = true := by kernel_check_true
private theorem target107817 : target (flat 107817) = 45449 := of_decide_eq_true (by kernel_check_true)

private theorem move107818 : moveTest 107818 = true := by kernel_check_true
private theorem target107818 : target (flat 107818) = 45460 := of_decide_eq_true (by kernel_check_true)

private theorem move107819 : moveTest 107819 = true := by kernel_check_true
private theorem target107819 : target (flat 107819) = 45485 := of_decide_eq_true (by kernel_check_true)

private theorem move107820 : moveTest 107820 = true := by kernel_check_true
private theorem target107820 : target (flat 107820) = 45479 := of_decide_eq_true (by kernel_check_true)

private theorem move107821 : moveTest 107821 = true := by kernel_check_true
private theorem target107821 : target (flat 107821) = 45459 := of_decide_eq_true (by kernel_check_true)

private theorem move107822 : moveTest 107822 = true := by kernel_check_true
private theorem target107822 : target (flat 107822) = 45490 := of_decide_eq_true (by kernel_check_true)

theorem moves0 (a : ℕ) (lo : 107807 ≤ a) (hi : a < 107823) :
    CheckedAddress a := by
  have choice : a = 107807 ∨ a = 107808 ∨ a = 107809 ∨ a = 107810 ∨ a = 107811 ∨ a = 107812 ∨ a = 107813 ∨ a = 107814 ∨ a = 107815 ∨ a = 107816 ∨ a = 107817 ∨ a = 107818 ∨ a = 107819 ∨ a = 107820 ∨ a = 107821 ∨ a = 107822 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target107807]
    exact ⟨move107807, price45493⟩
  · unfold CheckedAddress
    rw [target107808]
    exact ⟨move107808, price45449⟩
  · unfold CheckedAddress
    rw [target107809]
    exact ⟨move107809, price45490⟩
  · unfold CheckedAddress
    rw [target107810]
    exact ⟨move107810, price45479⟩
  · unfold CheckedAddress
    rw [target107811]
    exact ⟨move107811, price45460⟩
  · unfold CheckedAddress
    rw [target107812]
    exact ⟨move107812, price45485⟩
  · unfold CheckedAddress
    rw [target107813]
    exact ⟨move107813, price45506⟩
  · unfold CheckedAddress
    rw [target107814]
    exact ⟨move107814, price45459⟩
  · unfold CheckedAddress
    rw [target107815]
    exact ⟨move107815, price45495⟩
  · unfold CheckedAddress
    rw [target107816]
    exact ⟨move107816, price45493⟩
  · unfold CheckedAddress
    rw [target107817]
    exact ⟨move107817, price45449⟩
  · unfold CheckedAddress
    rw [target107818]
    exact ⟨move107818, price45460⟩
  · unfold CheckedAddress
    rw [target107819]
    exact ⟨move107819, price45485⟩
  · unfold CheckedAddress
    rw [target107820]
    exact ⟨move107820, price45479⟩
  · unfold CheckedAddress
    rw [target107821]
    exact ⟨move107821, price45459⟩
  · unfold CheckedAddress
    rw [target107822]
    exact ⟨move107822, price45490⟩

private theorem move107823 : moveTest 107823 = true := by kernel_check_true
private theorem target107823 : target (flat 107823) = 45506 := of_decide_eq_true (by kernel_check_true)

private theorem move107824 : moveTest 107824 = true := by kernel_check_true
private theorem target107824 : target (flat 107824) = 45495 := of_decide_eq_true (by kernel_check_true)

private theorem move107825 : moveTest 107825 = true := by kernel_check_true
private theorem target107825 : target (flat 107825) = 45492 := of_decide_eq_true (by kernel_check_true)

private theorem move107826 : moveTest 107826 = true := by kernel_check_true
private theorem target107826 : target (flat 107826) = 45492 := of_decide_eq_true (by kernel_check_true)

private theorem move107827 : moveTest 107827 = true := by kernel_check_true
private theorem target107827 : target (flat 107827) = 45492 := of_decide_eq_true (by kernel_check_true)

private theorem move107828 : moveTest 107828 = true := by kernel_check_true
private theorem target107828 : target (flat 107828) = 45492 := of_decide_eq_true (by kernel_check_true)

private theorem move107829 : moveTest 107829 = true := by kernel_check_true
private theorem target107829 : target (flat 107829) = 45494 := of_decide_eq_true (by kernel_check_true)

private theorem move107830 : moveTest 107830 = true := by kernel_check_true
private theorem target107830 : target (flat 107830) = 45504 := of_decide_eq_true (by kernel_check_true)

private theorem move107831 : moveTest 107831 = true := by kernel_check_true
private theorem target107831 : target (flat 107831) = 45492 := of_decide_eq_true (by kernel_check_true)

private theorem move107832 : moveTest 107832 = true := by kernel_check_true
private theorem target107832 : target (flat 107832) = 45450 := of_decide_eq_true (by kernel_check_true)

private theorem move107833 : moveTest 107833 = true := by kernel_check_true
private theorem target107833 : target (flat 107833) = 45491 := of_decide_eq_true (by kernel_check_true)

private theorem move107834 : moveTest 107834 = true := by kernel_check_true
private theorem target107834 : target (flat 107834) = 45458 := of_decide_eq_true (by kernel_check_true)

private theorem move107835 : moveTest 107835 = true := by kernel_check_true
private theorem target107835 : target (flat 107835) = 45483 := of_decide_eq_true (by kernel_check_true)

private theorem move107836 : moveTest 107836 = true := by kernel_check_true
private theorem target107836 : target (flat 107836) = 45505 := of_decide_eq_true (by kernel_check_true)

private theorem move107837 : moveTest 107837 = true := by kernel_check_true
private theorem target107837 : target (flat 107837) = 45503 := of_decide_eq_true (by kernel_check_true)

private theorem move107838 : moveTest 107838 = true := by kernel_check_true
private theorem target107838 : target (flat 107838) = 45484 := of_decide_eq_true (by kernel_check_true)

theorem moves1 (a : ℕ) (lo : 107823 ≤ a) (hi : a < 107839) :
    CheckedAddress a := by
  have choice : a = 107823 ∨ a = 107824 ∨ a = 107825 ∨ a = 107826 ∨ a = 107827 ∨ a = 107828 ∨ a = 107829 ∨ a = 107830 ∨ a = 107831 ∨ a = 107832 ∨ a = 107833 ∨ a = 107834 ∨ a = 107835 ∨ a = 107836 ∨ a = 107837 ∨ a = 107838 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target107823]
    exact ⟨move107823, price45506⟩
  · unfold CheckedAddress
    rw [target107824]
    exact ⟨move107824, price45495⟩
  · unfold CheckedAddress
    rw [target107825]
    exact ⟨move107825, price45492⟩
  · unfold CheckedAddress
    rw [target107826]
    exact ⟨move107826, price45492⟩
  · unfold CheckedAddress
    rw [target107827]
    exact ⟨move107827, price45492⟩
  · unfold CheckedAddress
    rw [target107828]
    exact ⟨move107828, price45492⟩
  · unfold CheckedAddress
    rw [target107829]
    exact ⟨move107829, price45494⟩
  · unfold CheckedAddress
    rw [target107830]
    exact ⟨move107830, price45504⟩
  · unfold CheckedAddress
    rw [target107831]
    exact ⟨move107831, price45492⟩
  · unfold CheckedAddress
    rw [target107832]
    exact ⟨move107832, price45450⟩
  · unfold CheckedAddress
    rw [target107833]
    exact ⟨move107833, price45491⟩
  · unfold CheckedAddress
    rw [target107834]
    exact ⟨move107834, price45458⟩
  · unfold CheckedAddress
    rw [target107835]
    exact ⟨move107835, price45483⟩
  · unfold CheckedAddress
    rw [target107836]
    exact ⟨move107836, price45505⟩
  · unfold CheckedAddress
    rw [target107837]
    exact ⟨move107837, price45503⟩
  · unfold CheckedAddress
    rw [target107838]
    exact ⟨move107838, price45484⟩

private theorem move107839 : moveTest 107839 = true := by kernel_check_true
private theorem target107839 : target (flat 107839) = 45480 := of_decide_eq_true (by kernel_check_true)

private theorem move107840 : moveTest 107840 = true := by kernel_check_true
private theorem target107840 : target (flat 107840) = 45457 := of_decide_eq_true (by kernel_check_true)

private theorem move107841 : moveTest 107841 = true := by kernel_check_true
private theorem target107841 : target (flat 107841) = 45498 := of_decide_eq_true (by kernel_check_true)

private theorem move107842 : moveTest 107842 = true := by kernel_check_true
private theorem target107842 : target (flat 107842) = 45496 := of_decide_eq_true (by kernel_check_true)

private theorem move107843 : moveTest 107843 = true := by kernel_check_true
private theorem target107843 : target (flat 107843) = 45497 := of_decide_eq_true (by kernel_check_true)

private theorem move107844 : moveTest 107844 = true := by kernel_check_true
private theorem target107844 : target (flat 107844) = 45494 := of_decide_eq_true (by kernel_check_true)

private theorem move107845 : moveTest 107845 = true := by kernel_check_true
private theorem target107845 : target (flat 107845) = 45504 := of_decide_eq_true (by kernel_check_true)

private theorem move107846 : moveTest 107846 = true := by kernel_check_true
private theorem target107846 : target (flat 107846) = 45492 := of_decide_eq_true (by kernel_check_true)

private theorem move107847 : moveTest 107847 = true := by kernel_check_true
private theorem target107847 : target (flat 107847) = 45450 := of_decide_eq_true (by kernel_check_true)

private theorem move107848 : moveTest 107848 = true := by kernel_check_true
private theorem target107848 : target (flat 107848) = 45480 := of_decide_eq_true (by kernel_check_true)

private theorem move107849 : moveTest 107849 = true := by kernel_check_true
private theorem target107849 : target (flat 107849) = 45458 := of_decide_eq_true (by kernel_check_true)

private theorem move107850 : moveTest 107850 = true := by kernel_check_true
private theorem target107850 : target (flat 107850) = 45484 := of_decide_eq_true (by kernel_check_true)

private theorem move107851 : moveTest 107851 = true := by kernel_check_true
private theorem target107851 : target (flat 107851) = 45503 := of_decide_eq_true (by kernel_check_true)

private theorem move107852 : moveTest 107852 = true := by kernel_check_true
private theorem target107852 : target (flat 107852) = 45483 := of_decide_eq_true (by kernel_check_true)

private theorem move107853 : moveTest 107853 = true := by kernel_check_true
private theorem target107853 : target (flat 107853) = 45457 := of_decide_eq_true (by kernel_check_true)

private theorem move107854 : moveTest 107854 = true := by kernel_check_true
private theorem target107854 : target (flat 107854) = 45491 := of_decide_eq_true (by kernel_check_true)

theorem moves2 (a : ℕ) (lo : 107839 ≤ a) (hi : a < 107855) :
    CheckedAddress a := by
  have choice : a = 107839 ∨ a = 107840 ∨ a = 107841 ∨ a = 107842 ∨ a = 107843 ∨ a = 107844 ∨ a = 107845 ∨ a = 107846 ∨ a = 107847 ∨ a = 107848 ∨ a = 107849 ∨ a = 107850 ∨ a = 107851 ∨ a = 107852 ∨ a = 107853 ∨ a = 107854 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target107839]
    exact ⟨move107839, price45480⟩
  · unfold CheckedAddress
    rw [target107840]
    exact ⟨move107840, price45457⟩
  · unfold CheckedAddress
    rw [target107841]
    exact ⟨move107841, price45498⟩
  · unfold CheckedAddress
    rw [target107842]
    exact ⟨move107842, price45496⟩
  · unfold CheckedAddress
    rw [target107843]
    exact ⟨move107843, price45497⟩
  · unfold CheckedAddress
    rw [target107844]
    exact ⟨move107844, price45494⟩
  · unfold CheckedAddress
    rw [target107845]
    exact ⟨move107845, price45504⟩
  · unfold CheckedAddress
    rw [target107846]
    exact ⟨move107846, price45492⟩
  · unfold CheckedAddress
    rw [target107847]
    exact ⟨move107847, price45450⟩
  · unfold CheckedAddress
    rw [target107848]
    exact ⟨move107848, price45480⟩
  · unfold CheckedAddress
    rw [target107849]
    exact ⟨move107849, price45458⟩
  · unfold CheckedAddress
    rw [target107850]
    exact ⟨move107850, price45484⟩
  · unfold CheckedAddress
    rw [target107851]
    exact ⟨move107851, price45503⟩
  · unfold CheckedAddress
    rw [target107852]
    exact ⟨move107852, price45483⟩
  · unfold CheckedAddress
    rw [target107853]
    exact ⟨move107853, price45457⟩
  · unfold CheckedAddress
    rw [target107854]
    exact ⟨move107854, price45491⟩

private theorem move107855 : moveTest 107855 = true := by kernel_check_true
private theorem target107855 : target (flat 107855) = 45505 := of_decide_eq_true (by kernel_check_true)

private theorem move107856 : moveTest 107856 = true := by kernel_check_true
private theorem target107856 : target (flat 107856) = 45497 := of_decide_eq_true (by kernel_check_true)

private theorem move107857 : moveTest 107857 = true := by kernel_check_true
private theorem target107857 : target (flat 107857) = 45496 := of_decide_eq_true (by kernel_check_true)

private theorem move107858 : moveTest 107858 = true := by kernel_check_true
private theorem target107858 : target (flat 107858) = 45498 := of_decide_eq_true (by kernel_check_true)

private theorem move107859 : moveTest 107859 = true := by kernel_check_true
private theorem target107859 : target (flat 107859) = 45449 := of_decide_eq_true (by kernel_check_true)

private theorem move107860 : moveTest 107860 = true := by kernel_check_true
private theorem target107860 : target (flat 107860) = 45490 := of_decide_eq_true (by kernel_check_true)

private theorem move107861 : moveTest 107861 = true := by kernel_check_true
private theorem target107861 : target (flat 107861) = 45493 := of_decide_eq_true (by kernel_check_true)

private theorem move107862 : moveTest 107862 = true := by kernel_check_true
private theorem target107862 : target (flat 107862) = 45449 := of_decide_eq_true (by kernel_check_true)

private theorem move107863 : moveTest 107863 = true := by kernel_check_true
private theorem target107863 : target (flat 107863) = 45493 := of_decide_eq_true (by kernel_check_true)

private theorem move107864 : moveTest 107864 = true := by kernel_check_true
private theorem target107864 : target (flat 107864) = 45490 := of_decide_eq_true (by kernel_check_true)

private theorem move107865 : moveTest 107865 = true := by kernel_check_true
private theorem target107865 : target (flat 107865) = 45450 := of_decide_eq_true (by kernel_check_true)

private theorem move107866 : moveTest 107866 = true := by kernel_check_true
private theorem target107866 : target (flat 107866) = 45491 := of_decide_eq_true (by kernel_check_true)

private theorem move107867 : moveTest 107867 = true := by kernel_check_true
private theorem target107867 : target (flat 107867) = 45494 := of_decide_eq_true (by kernel_check_true)

private theorem move107868 : moveTest 107868 = true := by kernel_check_true
private theorem target107868 : target (flat 107868) = 45450 := of_decide_eq_true (by kernel_check_true)

private theorem move107869 : moveTest 107869 = true := by kernel_check_true
private theorem target107869 : target (flat 107869) = 45494 := of_decide_eq_true (by kernel_check_true)

private theorem move107870 : moveTest 107870 = true := by kernel_check_true
private theorem target107870 : target (flat 107870) = 45491 := of_decide_eq_true (by kernel_check_true)

theorem moves3 (a : ℕ) (lo : 107855 ≤ a) (hi : a < 107871) :
    CheckedAddress a := by
  have choice : a = 107855 ∨ a = 107856 ∨ a = 107857 ∨ a = 107858 ∨ a = 107859 ∨ a = 107860 ∨ a = 107861 ∨ a = 107862 ∨ a = 107863 ∨ a = 107864 ∨ a = 107865 ∨ a = 107866 ∨ a = 107867 ∨ a = 107868 ∨ a = 107869 ∨ a = 107870 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target107855]
    exact ⟨move107855, price45505⟩
  · unfold CheckedAddress
    rw [target107856]
    exact ⟨move107856, price45497⟩
  · unfold CheckedAddress
    rw [target107857]
    exact ⟨move107857, price45496⟩
  · unfold CheckedAddress
    rw [target107858]
    exact ⟨move107858, price45498⟩
  · unfold CheckedAddress
    rw [target107859]
    exact ⟨move107859, price45449⟩
  · unfold CheckedAddress
    rw [target107860]
    exact ⟨move107860, price45490⟩
  · unfold CheckedAddress
    rw [target107861]
    exact ⟨move107861, price45493⟩
  · unfold CheckedAddress
    rw [target107862]
    exact ⟨move107862, price45449⟩
  · unfold CheckedAddress
    rw [target107863]
    exact ⟨move107863, price45493⟩
  · unfold CheckedAddress
    rw [target107864]
    exact ⟨move107864, price45490⟩
  · unfold CheckedAddress
    rw [target107865]
    exact ⟨move107865, price45450⟩
  · unfold CheckedAddress
    rw [target107866]
    exact ⟨move107866, price45491⟩
  · unfold CheckedAddress
    rw [target107867]
    exact ⟨move107867, price45494⟩
  · unfold CheckedAddress
    rw [target107868]
    exact ⟨move107868, price45450⟩
  · unfold CheckedAddress
    rw [target107869]
    exact ⟨move107869, price45494⟩
  · unfold CheckedAddress
    rw [target107870]
    exact ⟨move107870, price45491⟩

end Levine.RankThreeLowCharts.Chart1051
