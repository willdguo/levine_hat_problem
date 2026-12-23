import Levine.RankThreeLowCharts.Chart1472SharedShards.Input
import Levine.RankThreeLowCharts.Chart1472SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart1472SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart1472SharedShards.Prices007

namespace Levine.RankThreeLowCharts.Chart1472
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move114739 : moveTest 114739 = true := by kernel_check_true
private theorem target114739 : target (flat 114739) = 50134 := of_decide_eq_true (by kernel_check_true)

private theorem move114740 : moveTest 114740 = true := by kernel_check_true
private theorem target114740 : target (flat 114740) = 50133 := of_decide_eq_true (by kernel_check_true)

private theorem move114741 : moveTest 114741 = true := by kernel_check_true
private theorem target114741 : target (flat 114741) = 50133 := of_decide_eq_true (by kernel_check_true)

private theorem move114742 : moveTest 114742 = true := by kernel_check_true
private theorem target114742 : target (flat 114742) = 50134 := of_decide_eq_true (by kernel_check_true)

private theorem move114743 : moveTest 114743 = true := by kernel_check_true
private theorem target114743 : target (flat 114743) = 50132 := of_decide_eq_true (by kernel_check_true)

private theorem move114744 : moveTest 114744 = true := by kernel_check_true
private theorem target114744 : target (flat 114744) = 50131 := of_decide_eq_true (by kernel_check_true)

private theorem move114745 : moveTest 114745 = true := by kernel_check_true
private theorem target114745 : target (flat 114745) = 50131 := of_decide_eq_true (by kernel_check_true)

private theorem move114746 : moveTest 114746 = true := by kernel_check_true
private theorem target114746 : target (flat 114746) = 50132 := of_decide_eq_true (by kernel_check_true)

private theorem move114747 : moveTest 114747 = true := by kernel_check_true
private theorem target114747 : target (flat 114747) = 50174 := of_decide_eq_true (by kernel_check_true)

private theorem move114748 : moveTest 114748 = true := by kernel_check_true
private theorem target114748 : target (flat 114748) = 50174 := of_decide_eq_true (by kernel_check_true)

private theorem move114749 : moveTest 114749 = true := by kernel_check_true
private theorem target114749 : target (flat 114749) = 50132 := of_decide_eq_true (by kernel_check_true)

private theorem move114750 : moveTest 114750 = true := by kernel_check_true
private theorem target114750 : target (flat 114750) = 50131 := of_decide_eq_true (by kernel_check_true)

private theorem move114751 : moveTest 114751 = true := by kernel_check_true
private theorem target114751 : target (flat 114751) = 50131 := of_decide_eq_true (by kernel_check_true)

private theorem move114752 : moveTest 114752 = true := by kernel_check_true
private theorem target114752 : target (flat 114752) = 50132 := of_decide_eq_true (by kernel_check_true)

private theorem move114753 : moveTest 114753 = true := by kernel_check_true
private theorem target114753 : target (flat 114753) = 50134 := of_decide_eq_true (by kernel_check_true)

private theorem move114754 : moveTest 114754 = true := by kernel_check_true
private theorem target114754 : target (flat 114754) = 50133 := of_decide_eq_true (by kernel_check_true)

theorem moves0 (a : ℕ) (lo : 114739 ≤ a) (hi : a < 114755) :
    CheckedAddress a := by
  have choice : a = 114739 ∨ a = 114740 ∨ a = 114741 ∨ a = 114742 ∨ a = 114743 ∨ a = 114744 ∨ a = 114745 ∨ a = 114746 ∨ a = 114747 ∨ a = 114748 ∨ a = 114749 ∨ a = 114750 ∨ a = 114751 ∨ a = 114752 ∨ a = 114753 ∨ a = 114754 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target114739]
    exact ⟨move114739, price50134⟩
  · unfold CheckedAddress
    rw [target114740]
    exact ⟨move114740, price50133⟩
  · unfold CheckedAddress
    rw [target114741]
    exact ⟨move114741, price50133⟩
  · unfold CheckedAddress
    rw [target114742]
    exact ⟨move114742, price50134⟩
  · unfold CheckedAddress
    rw [target114743]
    exact ⟨move114743, price50132⟩
  · unfold CheckedAddress
    rw [target114744]
    exact ⟨move114744, price50131⟩
  · unfold CheckedAddress
    rw [target114745]
    exact ⟨move114745, price50131⟩
  · unfold CheckedAddress
    rw [target114746]
    exact ⟨move114746, price50132⟩
  · unfold CheckedAddress
    rw [target114747]
    exact ⟨move114747, price50174⟩
  · unfold CheckedAddress
    rw [target114748]
    exact ⟨move114748, price50174⟩
  · unfold CheckedAddress
    rw [target114749]
    exact ⟨move114749, price50132⟩
  · unfold CheckedAddress
    rw [target114750]
    exact ⟨move114750, price50131⟩
  · unfold CheckedAddress
    rw [target114751]
    exact ⟨move114751, price50131⟩
  · unfold CheckedAddress
    rw [target114752]
    exact ⟨move114752, price50132⟩
  · unfold CheckedAddress
    rw [target114753]
    exact ⟨move114753, price50134⟩
  · unfold CheckedAddress
    rw [target114754]
    exact ⟨move114754, price50133⟩

end Levine.RankThreeLowCharts.Chart1472
