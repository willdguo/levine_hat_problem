import Levine.RankThreeLowCharts.Chart1037SharedShards.Input
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices015

namespace Levine.RankThreeLowCharts.Chart1037
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move106631 : moveTest 106631 = true := by kernel_check_true
private theorem target106631 : target (flat 106631) = 45354 := of_decide_eq_true (by kernel_check_true)

private theorem move106632 : moveTest 106632 = true := by kernel_check_true
private theorem target106632 : target (flat 106632) = 45354 := of_decide_eq_true (by kernel_check_true)

private theorem move106633 : moveTest 106633 = true := by kernel_check_true
private theorem target106633 : target (flat 106633) = 45352 := of_decide_eq_true (by kernel_check_true)

private theorem move106634 : moveTest 106634 = true := by kernel_check_true
private theorem target106634 : target (flat 106634) = 45352 := of_decide_eq_true (by kernel_check_true)

private theorem move106635 : moveTest 106635 = true := by kernel_check_true
private theorem target106635 : target (flat 106635) = 45354 := of_decide_eq_true (by kernel_check_true)

private theorem move106636 : moveTest 106636 = true := by kernel_check_true
private theorem target106636 : target (flat 106636) = 45354 := of_decide_eq_true (by kernel_check_true)

private theorem move106637 : moveTest 106637 = true := by kernel_check_true
private theorem target106637 : target (flat 106637) = 45353 := of_decide_eq_true (by kernel_check_true)

private theorem move106638 : moveTest 106638 = true := by kernel_check_true
private theorem target106638 : target (flat 106638) = 45355 := of_decide_eq_true (by kernel_check_true)

theorem moves3 (a : ℕ) (lo : 106631 ≤ a) (hi : a < 106639) :
    CheckedAddress a := by
  have choice : a = 106631 ∨ a = 106632 ∨ a = 106633 ∨ a = 106634 ∨ a = 106635 ∨ a = 106636 ∨ a = 106637 ∨ a = 106638 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target106631]
    exact ⟨move106631, price45354⟩
  · unfold CheckedAddress
    rw [target106632]
    exact ⟨move106632, price45354⟩
  · unfold CheckedAddress
    rw [target106633]
    exact ⟨move106633, price45352⟩
  · unfold CheckedAddress
    rw [target106634]
    exact ⟨move106634, price45352⟩
  · unfold CheckedAddress
    rw [target106635]
    exact ⟨move106635, price45354⟩
  · unfold CheckedAddress
    rw [target106636]
    exact ⟨move106636, price45354⟩
  · unfold CheckedAddress
    rw [target106637]
    exact ⟨move106637, price45353⟩
  · unfold CheckedAddress
    rw [target106638]
    exact ⟨move106638, price45355⟩

end Levine.RankThreeLowCharts.Chart1037
