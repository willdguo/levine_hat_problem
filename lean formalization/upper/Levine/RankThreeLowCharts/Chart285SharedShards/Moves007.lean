import Levine.RankThreeLowCharts.Chart285SharedShards.Input
import Levine.RankThreeLowCharts.Chart285SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart285SharedShards.Prices015
import Levine.RankThreeLowCharts.Chart285SharedShards.Prices017
import Levine.RankThreeLowCharts.Chart285SharedShards.Prices018

namespace Levine.RankThreeLowCharts.Chart285
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move57383 : moveTest 57383 = true := by kernel_check_true
private theorem target57383 : target (flat 57383) = 19023 := of_decide_eq_true (by kernel_check_true)

private theorem move57384 : moveTest 57384 = true := by kernel_check_true
private theorem target57384 : target (flat 57384) = 19018 := of_decide_eq_true (by kernel_check_true)

private theorem move57385 : moveTest 57385 = true := by kernel_check_true
private theorem target57385 : target (flat 57385) = 19018 := of_decide_eq_true (by kernel_check_true)

private theorem move57386 : moveTest 57386 = true := by kernel_check_true
private theorem target57386 : target (flat 57386) = 19018 := of_decide_eq_true (by kernel_check_true)

private theorem move57387 : moveTest 57387 = true := by kernel_check_true
private theorem target57387 : target (flat 57387) = 19018 := of_decide_eq_true (by kernel_check_true)

private theorem move57388 : moveTest 57388 = true := by kernel_check_true
private theorem target57388 : target (flat 57388) = 19009 := of_decide_eq_true (by kernel_check_true)

private theorem move57389 : moveTest 57389 = true := by kernel_check_true
private theorem target57389 : target (flat 57389) = 19009 := of_decide_eq_true (by kernel_check_true)

private theorem move57390 : moveTest 57390 = true := by kernel_check_true
private theorem target57390 : target (flat 57390) = 19021 := of_decide_eq_true (by kernel_check_true)

theorem moves7 (a : ℕ) (lo : 57383 ≤ a) (hi : a < 57391) :
    CheckedAddress a := by
  have choice : a = 57383 ∨ a = 57384 ∨ a = 57385 ∨ a = 57386 ∨ a = 57387 ∨ a = 57388 ∨ a = 57389 ∨ a = 57390 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target57383]
    exact ⟨move57383, price19023⟩
  · unfold CheckedAddress
    rw [target57384]
    exact ⟨move57384, price19018⟩
  · unfold CheckedAddress
    rw [target57385]
    exact ⟨move57385, price19018⟩
  · unfold CheckedAddress
    rw [target57386]
    exact ⟨move57386, price19018⟩
  · unfold CheckedAddress
    rw [target57387]
    exact ⟨move57387, price19018⟩
  · unfold CheckedAddress
    rw [target57388]
    exact ⟨move57388, price19009⟩
  · unfold CheckedAddress
    rw [target57389]
    exact ⟨move57389, price19009⟩
  · unfold CheckedAddress
    rw [target57390]
    exact ⟨move57390, price19021⟩

end Levine.RankThreeLowCharts.Chart285
