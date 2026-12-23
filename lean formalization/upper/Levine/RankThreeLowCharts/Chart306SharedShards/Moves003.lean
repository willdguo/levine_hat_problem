import Levine.RankThreeLowCharts.Chart306SharedShards.Input
import Levine.RankThreeLowCharts.Chart306SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart306SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart306SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart306SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart306SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart306SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart306SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart306SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart306SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart306SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart306SharedShards.Prices014

namespace Levine.RankThreeLowCharts.Chart306
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move59746 : moveTest 59746 = true := by kernel_check_true
private theorem target59746 : target (flat 59746) = 19897 := of_decide_eq_true (by kernel_check_true)

private theorem move59747 : moveTest 59747 = true := by kernel_check_true
private theorem target59747 : target (flat 59747) = 19870 := of_decide_eq_true (by kernel_check_true)

private theorem move59748 : moveTest 59748 = true := by kernel_check_true
private theorem target59748 : target (flat 59748) = 19855 := of_decide_eq_true (by kernel_check_true)

private theorem move59749 : moveTest 59749 = true := by kernel_check_true
private theorem target59749 : target (flat 59749) = 19811 := of_decide_eq_true (by kernel_check_true)

private theorem move59750 : moveTest 59750 = true := by kernel_check_true
private theorem target59750 : target (flat 59750) = 19830 := of_decide_eq_true (by kernel_check_true)

private theorem move59751 : moveTest 59751 = true := by kernel_check_true
private theorem target59751 : target (flat 59751) = 19818 := of_decide_eq_true (by kernel_check_true)

private theorem move59752 : moveTest 59752 = true := by kernel_check_true
private theorem target59752 : target (flat 59752) = 19849 := of_decide_eq_true (by kernel_check_true)

private theorem move59753 : moveTest 59753 = true := by kernel_check_true
private theorem target59753 : target (flat 59753) = 19876 := of_decide_eq_true (by kernel_check_true)

private theorem move59754 : moveTest 59754 = true := by kernel_check_true
private theorem target59754 : target (flat 59754) = 19839 := of_decide_eq_true (by kernel_check_true)

private theorem move59755 : moveTest 59755 = true := by kernel_check_true
private theorem target59755 : target (flat 59755) = 19888 := of_decide_eq_true (by kernel_check_true)

private theorem move59756 : moveTest 59756 = true := by kernel_check_true
private theorem target59756 : target (flat 59756) = 19861 := of_decide_eq_true (by kernel_check_true)

private theorem move59757 : moveTest 59757 = true := by kernel_check_true
private theorem target59757 : target (flat 59757) = 19855 := of_decide_eq_true (by kernel_check_true)

private theorem move59758 : moveTest 59758 = true := by kernel_check_true
private theorem target59758 : target (flat 59758) = 19811 := of_decide_eq_true (by kernel_check_true)

private theorem move59759 : moveTest 59759 = true := by kernel_check_true
private theorem target59759 : target (flat 59759) = 19830 := of_decide_eq_true (by kernel_check_true)

private theorem move59760 : moveTest 59760 = true := by kernel_check_true
private theorem target59760 : target (flat 59760) = 19818 := of_decide_eq_true (by kernel_check_true)

private theorem move59761 : moveTest 59761 = true := by kernel_check_true
private theorem target59761 : target (flat 59761) = 19854 := of_decide_eq_true (by kernel_check_true)

theorem moves3 (a : ℕ) (lo : 59746 ≤ a) (hi : a < 59762) :
    CheckedAddress a := by
  have choice : a = 59746 ∨ a = 59747 ∨ a = 59748 ∨ a = 59749 ∨ a = 59750 ∨ a = 59751 ∨ a = 59752 ∨ a = 59753 ∨ a = 59754 ∨ a = 59755 ∨ a = 59756 ∨ a = 59757 ∨ a = 59758 ∨ a = 59759 ∨ a = 59760 ∨ a = 59761 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target59746]
    exact ⟨move59746, price19897⟩
  · unfold CheckedAddress
    rw [target59747]
    exact ⟨move59747, price19870⟩
  · unfold CheckedAddress
    rw [target59748]
    exact ⟨move59748, price19855⟩
  · unfold CheckedAddress
    rw [target59749]
    exact ⟨move59749, price19811⟩
  · unfold CheckedAddress
    rw [target59750]
    exact ⟨move59750, price19830⟩
  · unfold CheckedAddress
    rw [target59751]
    exact ⟨move59751, price19818⟩
  · unfold CheckedAddress
    rw [target59752]
    exact ⟨move59752, price19849⟩
  · unfold CheckedAddress
    rw [target59753]
    exact ⟨move59753, price19876⟩
  · unfold CheckedAddress
    rw [target59754]
    exact ⟨move59754, price19839⟩
  · unfold CheckedAddress
    rw [target59755]
    exact ⟨move59755, price19888⟩
  · unfold CheckedAddress
    rw [target59756]
    exact ⟨move59756, price19861⟩
  · unfold CheckedAddress
    rw [target59757]
    exact ⟨move59757, price19855⟩
  · unfold CheckedAddress
    rw [target59758]
    exact ⟨move59758, price19811⟩
  · unfold CheckedAddress
    rw [target59759]
    exact ⟨move59759, price19830⟩
  · unfold CheckedAddress
    rw [target59760]
    exact ⟨move59760, price19818⟩
  · unfold CheckedAddress
    rw [target59761]
    exact ⟨move59761, price19854⟩

end Levine.RankThreeLowCharts.Chart306
