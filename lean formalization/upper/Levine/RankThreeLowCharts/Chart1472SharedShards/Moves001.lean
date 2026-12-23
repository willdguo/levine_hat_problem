import Levine.RankThreeLowCharts.Chart1472SharedShards.Input
import Levine.RankThreeLowCharts.Chart1472SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart1472SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart1472SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart1472SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart1472SharedShards.Prices014

namespace Levine.RankThreeLowCharts.Chart1472
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move114755 : moveTest 114755 = true := by kernel_check_true
private theorem target114755 : target (flat 114755) = 50133 := of_decide_eq_true (by kernel_check_true)

private theorem move114756 : moveTest 114756 = true := by kernel_check_true
private theorem target114756 : target (flat 114756) = 50134 := of_decide_eq_true (by kernel_check_true)

private theorem move114757 : moveTest 114757 = true := by kernel_check_true
private theorem target114757 : target (flat 114757) = 50174 := of_decide_eq_true (by kernel_check_true)

private theorem move114758 : moveTest 114758 = true := by kernel_check_true
private theorem target114758 : target (flat 114758) = 50174 := of_decide_eq_true (by kernel_check_true)

private theorem move114759 : moveTest 114759 = true := by kernel_check_true
private theorem target114759 : target (flat 114759) = 50128 := of_decide_eq_true (by kernel_check_true)

private theorem move114760 : moveTest 114760 = true := by kernel_check_true
private theorem target114760 : target (flat 114760) = 50173 := of_decide_eq_true (by kernel_check_true)

private theorem move114761 : moveTest 114761 = true := by kernel_check_true
private theorem target114761 : target (flat 114761) = 50127 := of_decide_eq_true (by kernel_check_true)

private theorem move114762 : moveTest 114762 = true := by kernel_check_true
private theorem target114762 : target (flat 114762) = 50127 := of_decide_eq_true (by kernel_check_true)

private theorem move114763 : moveTest 114763 = true := by kernel_check_true
private theorem target114763 : target (flat 114763) = 50128 := of_decide_eq_true (by kernel_check_true)

private theorem move114764 : moveTest 114764 = true := by kernel_check_true
private theorem target114764 : target (flat 114764) = 50173 := of_decide_eq_true (by kernel_check_true)

private theorem move114765 : moveTest 114765 = true := by kernel_check_true
private theorem target114765 : target (flat 114765) = 50212 := of_decide_eq_true (by kernel_check_true)

private theorem move114766 : moveTest 114766 = true := by kernel_check_true
private theorem target114766 : target (flat 114766) = 50210 := of_decide_eq_true (by kernel_check_true)

private theorem move114767 : moveTest 114767 = true := by kernel_check_true
private theorem target114767 : target (flat 114767) = 50213 := of_decide_eq_true (by kernel_check_true)

private theorem move114768 : moveTest 114768 = true := by kernel_check_true
private theorem target114768 : target (flat 114768) = 50211 := of_decide_eq_true (by kernel_check_true)

private theorem move114769 : moveTest 114769 = true := by kernel_check_true
private theorem target114769 : target (flat 114769) = 50209 := of_decide_eq_true (by kernel_check_true)

private theorem move114770 : moveTest 114770 = true := by kernel_check_true
private theorem target114770 : target (flat 114770) = 50208 := of_decide_eq_true (by kernel_check_true)

theorem moves1 (a : ℕ) (lo : 114755 ≤ a) (hi : a < 114771) :
    CheckedAddress a := by
  have choice : a = 114755 ∨ a = 114756 ∨ a = 114757 ∨ a = 114758 ∨ a = 114759 ∨ a = 114760 ∨ a = 114761 ∨ a = 114762 ∨ a = 114763 ∨ a = 114764 ∨ a = 114765 ∨ a = 114766 ∨ a = 114767 ∨ a = 114768 ∨ a = 114769 ∨ a = 114770 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target114755]
    exact ⟨move114755, price50133⟩
  · unfold CheckedAddress
    rw [target114756]
    exact ⟨move114756, price50134⟩
  · unfold CheckedAddress
    rw [target114757]
    exact ⟨move114757, price50174⟩
  · unfold CheckedAddress
    rw [target114758]
    exact ⟨move114758, price50174⟩
  · unfold CheckedAddress
    rw [target114759]
    exact ⟨move114759, price50128⟩
  · unfold CheckedAddress
    rw [target114760]
    exact ⟨move114760, price50173⟩
  · unfold CheckedAddress
    rw [target114761]
    exact ⟨move114761, price50127⟩
  · unfold CheckedAddress
    rw [target114762]
    exact ⟨move114762, price50127⟩
  · unfold CheckedAddress
    rw [target114763]
    exact ⟨move114763, price50128⟩
  · unfold CheckedAddress
    rw [target114764]
    exact ⟨move114764, price50173⟩
  · unfold CheckedAddress
    rw [target114765]
    exact ⟨move114765, price50212⟩
  · unfold CheckedAddress
    rw [target114766]
    exact ⟨move114766, price50210⟩
  · unfold CheckedAddress
    rw [target114767]
    exact ⟨move114767, price50213⟩
  · unfold CheckedAddress
    rw [target114768]
    exact ⟨move114768, price50211⟩
  · unfold CheckedAddress
    rw [target114769]
    exact ⟨move114769, price50209⟩
  · unfold CheckedAddress
    rw [target114770]
    exact ⟨move114770, price50208⟩

end Levine.RankThreeLowCharts.Chart1472
