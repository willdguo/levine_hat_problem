import Levine.RankThreeLowCharts.Chart1405SharedShards.Input
import Levine.RankThreeLowCharts.Chart1405SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart1405SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart1405SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart1405SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart1405SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart1405SharedShards.Prices016

namespace Levine.RankThreeLowCharts.Chart1405
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move114115 : moveTest 114115 = true := by kernel_check_true
private theorem target114115 : target (flat 114115) = 49763 := of_decide_eq_true (by kernel_check_true)

private theorem move114116 : moveTest 114116 = true := by kernel_check_true
private theorem target114116 : target (flat 114116) = 49760 := of_decide_eq_true (by kernel_check_true)

private theorem move114117 : moveTest 114117 = true := by kernel_check_true
private theorem target114117 : target (flat 114117) = 49758 := of_decide_eq_true (by kernel_check_true)

private theorem move114118 : moveTest 114118 = true := by kernel_check_true
private theorem target114118 : target (flat 114118) = 49768 := of_decide_eq_true (by kernel_check_true)

private theorem move114119 : moveTest 114119 = true := by kernel_check_true
private theorem target114119 : target (flat 114119) = 49753 := of_decide_eq_true (by kernel_check_true)

private theorem move114120 : moveTest 114120 = true := by kernel_check_true
private theorem target114120 : target (flat 114120) = 49759 := of_decide_eq_true (by kernel_check_true)

private theorem move114121 : moveTest 114121 = true := by kernel_check_true
private theorem target114121 : target (flat 114121) = 49785 := of_decide_eq_true (by kernel_check_true)

private theorem move114122 : moveTest 114122 = true := by kernel_check_true
private theorem target114122 : target (flat 114122) = 49767 := of_decide_eq_true (by kernel_check_true)

theorem moves0 (a : ℕ) (lo : 114115 ≤ a) (hi : a < 114123) :
    CheckedAddress a := by
  have choice : a = 114115 ∨ a = 114116 ∨ a = 114117 ∨ a = 114118 ∨ a = 114119 ∨ a = 114120 ∨ a = 114121 ∨ a = 114122 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target114115]
    exact ⟨move114115, price49763⟩
  · unfold CheckedAddress
    rw [target114116]
    exact ⟨move114116, price49760⟩
  · unfold CheckedAddress
    rw [target114117]
    exact ⟨move114117, price49758⟩
  · unfold CheckedAddress
    rw [target114118]
    exact ⟨move114118, price49768⟩
  · unfold CheckedAddress
    rw [target114119]
    exact ⟨move114119, price49753⟩
  · unfold CheckedAddress
    rw [target114120]
    exact ⟨move114120, price49759⟩
  · unfold CheckedAddress
    rw [target114121]
    exact ⟨move114121, price49785⟩
  · unfold CheckedAddress
    rw [target114122]
    exact ⟨move114122, price49767⟩

end Levine.RankThreeLowCharts.Chart1405
