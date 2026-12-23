import Levine.RankThreeLowCharts.Chart286SharedShards.Input
import Levine.RankThreeLowCharts.Chart286SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart286SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart286SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart286SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart286SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart286SharedShards.Prices006

namespace Levine.RankThreeLowCharts.Chart286
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move57745 : moveTest 57745 = true := by kernel_check_true
private theorem target57745 : target (flat 57745) = 19040 := of_decide_eq_true (by kernel_check_true)

private theorem move57746 : moveTest 57746 = true := by kernel_check_true
private theorem target57746 : target (flat 57746) = 19040 := of_decide_eq_true (by kernel_check_true)

private theorem move57747 : moveTest 57747 = true := by kernel_check_true
private theorem target57747 : target (flat 57747) = 19047 := of_decide_eq_true (by kernel_check_true)

private theorem move57748 : moveTest 57748 = true := by kernel_check_true
private theorem target57748 : target (flat 57748) = 19032 := of_decide_eq_true (by kernel_check_true)

private theorem move57749 : moveTest 57749 = true := by kernel_check_true
private theorem target57749 : target (flat 57749) = 19066 := of_decide_eq_true (by kernel_check_true)

private theorem move57750 : moveTest 57750 = true := by kernel_check_true
private theorem target57750 : target (flat 57750) = 19047 := of_decide_eq_true (by kernel_check_true)

private theorem move57751 : moveTest 57751 = true := by kernel_check_true
private theorem target57751 : target (flat 57751) = 19032 := of_decide_eq_true (by kernel_check_true)

private theorem move57752 : moveTest 57752 = true := by kernel_check_true
private theorem target57752 : target (flat 57752) = 19066 := of_decide_eq_true (by kernel_check_true)

private theorem move57753 : moveTest 57753 = true := by kernel_check_true
private theorem target57753 : target (flat 57753) = 19059 := of_decide_eq_true (by kernel_check_true)

private theorem move57754 : moveTest 57754 = true := by kernel_check_true
private theorem target57754 : target (flat 57754) = 19059 := of_decide_eq_true (by kernel_check_true)

private theorem move57755 : moveTest 57755 = true := by kernel_check_true
private theorem target57755 : target (flat 57755) = 19046 := of_decide_eq_true (by kernel_check_true)

private theorem move57756 : moveTest 57756 = true := by kernel_check_true
private theorem target57756 : target (flat 57756) = 19046 := of_decide_eq_true (by kernel_check_true)

private theorem move57757 : moveTest 57757 = true := by kernel_check_true
private theorem target57757 : target (flat 57757) = 19039 := of_decide_eq_true (by kernel_check_true)

private theorem move57758 : moveTest 57758 = true := by kernel_check_true
private theorem target57758 : target (flat 57758) = 19034 := of_decide_eq_true (by kernel_check_true)

private theorem move57759 : moveTest 57759 = true := by kernel_check_true
private theorem target57759 : target (flat 57759) = 19039 := of_decide_eq_true (by kernel_check_true)

private theorem move57760 : moveTest 57760 = true := by kernel_check_true
private theorem target57760 : target (flat 57760) = 19034 := of_decide_eq_true (by kernel_check_true)

theorem moves17 (a : ℕ) (lo : 57745 ≤ a) (hi : a < 57761) :
    CheckedAddress a := by
  have choice : a = 57745 ∨ a = 57746 ∨ a = 57747 ∨ a = 57748 ∨ a = 57749 ∨ a = 57750 ∨ a = 57751 ∨ a = 57752 ∨ a = 57753 ∨ a = 57754 ∨ a = 57755 ∨ a = 57756 ∨ a = 57757 ∨ a = 57758 ∨ a = 57759 ∨ a = 57760 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target57745]
    exact ⟨move57745, price19040⟩
  · unfold CheckedAddress
    rw [target57746]
    exact ⟨move57746, price19040⟩
  · unfold CheckedAddress
    rw [target57747]
    exact ⟨move57747, price19047⟩
  · unfold CheckedAddress
    rw [target57748]
    exact ⟨move57748, price19032⟩
  · unfold CheckedAddress
    rw [target57749]
    exact ⟨move57749, price19066⟩
  · unfold CheckedAddress
    rw [target57750]
    exact ⟨move57750, price19047⟩
  · unfold CheckedAddress
    rw [target57751]
    exact ⟨move57751, price19032⟩
  · unfold CheckedAddress
    rw [target57752]
    exact ⟨move57752, price19066⟩
  · unfold CheckedAddress
    rw [target57753]
    exact ⟨move57753, price19059⟩
  · unfold CheckedAddress
    rw [target57754]
    exact ⟨move57754, price19059⟩
  · unfold CheckedAddress
    rw [target57755]
    exact ⟨move57755, price19046⟩
  · unfold CheckedAddress
    rw [target57756]
    exact ⟨move57756, price19046⟩
  · unfold CheckedAddress
    rw [target57757]
    exact ⟨move57757, price19039⟩
  · unfold CheckedAddress
    rw [target57758]
    exact ⟨move57758, price19034⟩
  · unfold CheckedAddress
    rw [target57759]
    exact ⟨move57759, price19039⟩
  · unfold CheckedAddress
    rw [target57760]
    exact ⟨move57760, price19034⟩

end Levine.RankThreeLowCharts.Chart286
