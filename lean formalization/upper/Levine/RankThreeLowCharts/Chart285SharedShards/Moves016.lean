import Levine.RankThreeLowCharts.Chart285SharedShards.Input
import Levine.RankThreeLowCharts.Chart285SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart285SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart285SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart285SharedShards.Prices017
import Levine.RankThreeLowCharts.Chart285SharedShards.Prices020

namespace Levine.RankThreeLowCharts.Chart285
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move57455 : moveTest 57455 = true := by kernel_check_true
private theorem target57455 : target (flat 57455) = 19010 := of_decide_eq_true (by kernel_check_true)

private theorem move57456 : moveTest 57456 = true := by kernel_check_true
private theorem target57456 : target (flat 57456) = 19014 := of_decide_eq_true (by kernel_check_true)

private theorem move57457 : moveTest 57457 = true := by kernel_check_true
private theorem target57457 : target (flat 57457) = 19010 := of_decide_eq_true (by kernel_check_true)

private theorem move57458 : moveTest 57458 = true := by kernel_check_true
private theorem target57458 : target (flat 57458) = 19008 := of_decide_eq_true (by kernel_check_true)

private theorem move57459 : moveTest 57459 = true := by kernel_check_true
private theorem target57459 : target (flat 57459) = 19008 := of_decide_eq_true (by kernel_check_true)

private theorem move57460 : moveTest 57460 = true := by kernel_check_true
private theorem target57460 : target (flat 57460) = 19022 := of_decide_eq_true (by kernel_check_true)

private theorem move57461 : moveTest 57461 = true := by kernel_check_true
private theorem target57461 : target (flat 57461) = 19027 := of_decide_eq_true (by kernel_check_true)

private theorem move57462 : moveTest 57462 = true := by kernel_check_true
private theorem target57462 : target (flat 57462) = 19027 := of_decide_eq_true (by kernel_check_true)

theorem moves16 (a : ℕ) (lo : 57455 ≤ a) (hi : a < 57463) :
    CheckedAddress a := by
  have choice : a = 57455 ∨ a = 57456 ∨ a = 57457 ∨ a = 57458 ∨ a = 57459 ∨ a = 57460 ∨ a = 57461 ∨ a = 57462 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target57455]
    exact ⟨move57455, price19010⟩
  · unfold CheckedAddress
    rw [target57456]
    exact ⟨move57456, price19014⟩
  · unfold CheckedAddress
    rw [target57457]
    exact ⟨move57457, price19010⟩
  · unfold CheckedAddress
    rw [target57458]
    exact ⟨move57458, price19008⟩
  · unfold CheckedAddress
    rw [target57459]
    exact ⟨move57459, price19008⟩
  · unfold CheckedAddress
    rw [target57460]
    exact ⟨move57460, price19022⟩
  · unfold CheckedAddress
    rw [target57461]
    exact ⟨move57461, price19027⟩
  · unfold CheckedAddress
    rw [target57462]
    exact ⟨move57462, price19027⟩

end Levine.RankThreeLowCharts.Chart285
