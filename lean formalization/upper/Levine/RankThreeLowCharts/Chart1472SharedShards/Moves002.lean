import Levine.RankThreeLowCharts.Chart1472SharedShards.Input
import Levine.RankThreeLowCharts.Chart1472SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart1472SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart1472SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart1472SharedShards.Prices014

namespace Levine.RankThreeLowCharts.Chart1472
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move114771 : moveTest 114771 = true := by kernel_check_true
private theorem target114771 : target (flat 114771) = 50212 := of_decide_eq_true (by kernel_check_true)

private theorem move114772 : moveTest 114772 = true := by kernel_check_true
private theorem target114772 : target (flat 114772) = 50213 := of_decide_eq_true (by kernel_check_true)

private theorem move114773 : moveTest 114773 = true := by kernel_check_true
private theorem target114773 : target (flat 114773) = 50210 := of_decide_eq_true (by kernel_check_true)

private theorem move114774 : moveTest 114774 = true := by kernel_check_true
private theorem target114774 : target (flat 114774) = 50211 := of_decide_eq_true (by kernel_check_true)

private theorem move114775 : moveTest 114775 = true := by kernel_check_true
private theorem target114775 : target (flat 114775) = 50208 := of_decide_eq_true (by kernel_check_true)

private theorem move114776 : moveTest 114776 = true := by kernel_check_true
private theorem target114776 : target (flat 114776) = 50209 := of_decide_eq_true (by kernel_check_true)

private theorem move114777 : moveTest 114777 = true := by kernel_check_true
private theorem target114777 : target (flat 114777) = 50130 := of_decide_eq_true (by kernel_check_true)

private theorem move114778 : moveTest 114778 = true := by kernel_check_true
private theorem target114778 : target (flat 114778) = 50129 := of_decide_eq_true (by kernel_check_true)

private theorem move114779 : moveTest 114779 = true := by kernel_check_true
private theorem target114779 : target (flat 114779) = 50129 := of_decide_eq_true (by kernel_check_true)

private theorem move114780 : moveTest 114780 = true := by kernel_check_true
private theorem target114780 : target (flat 114780) = 50130 := of_decide_eq_true (by kernel_check_true)

private theorem move114781 : moveTest 114781 = true := by kernel_check_true
private theorem target114781 : target (flat 114781) = 50215 := of_decide_eq_true (by kernel_check_true)

private theorem move114782 : moveTest 114782 = true := by kernel_check_true
private theorem target114782 : target (flat 114782) = 50215 := of_decide_eq_true (by kernel_check_true)

private theorem move114783 : moveTest 114783 = true := by kernel_check_true
private theorem target114783 : target (flat 114783) = 50214 := of_decide_eq_true (by kernel_check_true)

private theorem move114784 : moveTest 114784 = true := by kernel_check_true
private theorem target114784 : target (flat 114784) = 50214 := of_decide_eq_true (by kernel_check_true)

private theorem move114785 : moveTest 114785 = true := by kernel_check_true
private theorem target114785 : target (flat 114785) = 50197 := of_decide_eq_true (by kernel_check_true)

private theorem move114786 : moveTest 114786 = true := by kernel_check_true
private theorem target114786 : target (flat 114786) = 50197 := of_decide_eq_true (by kernel_check_true)

theorem moves2 (a : ℕ) (lo : 114771 ≤ a) (hi : a < 114787) :
    CheckedAddress a := by
  have choice : a = 114771 ∨ a = 114772 ∨ a = 114773 ∨ a = 114774 ∨ a = 114775 ∨ a = 114776 ∨ a = 114777 ∨ a = 114778 ∨ a = 114779 ∨ a = 114780 ∨ a = 114781 ∨ a = 114782 ∨ a = 114783 ∨ a = 114784 ∨ a = 114785 ∨ a = 114786 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target114771]
    exact ⟨move114771, price50212⟩
  · unfold CheckedAddress
    rw [target114772]
    exact ⟨move114772, price50213⟩
  · unfold CheckedAddress
    rw [target114773]
    exact ⟨move114773, price50210⟩
  · unfold CheckedAddress
    rw [target114774]
    exact ⟨move114774, price50211⟩
  · unfold CheckedAddress
    rw [target114775]
    exact ⟨move114775, price50208⟩
  · unfold CheckedAddress
    rw [target114776]
    exact ⟨move114776, price50209⟩
  · unfold CheckedAddress
    rw [target114777]
    exact ⟨move114777, price50130⟩
  · unfold CheckedAddress
    rw [target114778]
    exact ⟨move114778, price50129⟩
  · unfold CheckedAddress
    rw [target114779]
    exact ⟨move114779, price50129⟩
  · unfold CheckedAddress
    rw [target114780]
    exact ⟨move114780, price50130⟩
  · unfold CheckedAddress
    rw [target114781]
    exact ⟨move114781, price50215⟩
  · unfold CheckedAddress
    rw [target114782]
    exact ⟨move114782, price50215⟩
  · unfold CheckedAddress
    rw [target114783]
    exact ⟨move114783, price50214⟩
  · unfold CheckedAddress
    rw [target114784]
    exact ⟨move114784, price50214⟩
  · unfold CheckedAddress
    rw [target114785]
    exact ⟨move114785, price50197⟩
  · unfold CheckedAddress
    rw [target114786]
    exact ⟨move114786, price50197⟩

end Levine.RankThreeLowCharts.Chart1472
