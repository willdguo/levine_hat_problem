import Levine.RankThreeLowCharts.Chart484SharedShards.Input
import Levine.RankThreeLowCharts.Chart484SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart484SharedShards.Prices012

namespace Levine.RankThreeLowCharts.Chart484
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move77631 : moveTest 77631 = true := by kernel_check_true
private theorem target77631 : target (flat 77631) = 29697 := of_decide_eq_true (by kernel_check_true)

private theorem move77632 : moveTest 77632 = true := by kernel_check_true
private theorem target77632 : target (flat 77632) = 29689 := of_decide_eq_true (by kernel_check_true)

private theorem move77633 : moveTest 77633 = true := by kernel_check_true
private theorem target77633 : target (flat 77633) = 29689 := of_decide_eq_true (by kernel_check_true)

private theorem move77634 : moveTest 77634 = true := by kernel_check_true
private theorem target77634 : target (flat 77634) = 29697 := of_decide_eq_true (by kernel_check_true)

private theorem move77635 : moveTest 77635 = true := by kernel_check_true
private theorem target77635 : target (flat 77635) = 29696 := of_decide_eq_true (by kernel_check_true)

private theorem move77636 : moveTest 77636 = true := by kernel_check_true
private theorem target77636 : target (flat 77636) = 29688 := of_decide_eq_true (by kernel_check_true)

private theorem move77637 : moveTest 77637 = true := by kernel_check_true
private theorem target77637 : target (flat 77637) = 29688 := of_decide_eq_true (by kernel_check_true)

private theorem move77638 : moveTest 77638 = true := by kernel_check_true
private theorem target77638 : target (flat 77638) = 29696 := of_decide_eq_true (by kernel_check_true)

theorem moves0 (a : ℕ) (lo : 77631 ≤ a) (hi : a < 77639) :
    CheckedAddress a := by
  have choice : a = 77631 ∨ a = 77632 ∨ a = 77633 ∨ a = 77634 ∨ a = 77635 ∨ a = 77636 ∨ a = 77637 ∨ a = 77638 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target77631]
    exact ⟨move77631, price29697⟩
  · unfold CheckedAddress
    rw [target77632]
    exact ⟨move77632, price29689⟩
  · unfold CheckedAddress
    rw [target77633]
    exact ⟨move77633, price29689⟩
  · unfold CheckedAddress
    rw [target77634]
    exact ⟨move77634, price29697⟩
  · unfold CheckedAddress
    rw [target77635]
    exact ⟨move77635, price29696⟩
  · unfold CheckedAddress
    rw [target77636]
    exact ⟨move77636, price29688⟩
  · unfold CheckedAddress
    rw [target77637]
    exact ⟨move77637, price29688⟩
  · unfold CheckedAddress
    rw [target77638]
    exact ⟨move77638, price29696⟩

end Levine.RankThreeLowCharts.Chart484
