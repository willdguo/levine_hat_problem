import Levine.RankThreeLowCharts.Chart1514SharedShards.Input
import Levine.RankThreeLowCharts.Chart1514SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart1514SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart1514SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart1514SharedShards.Prices014

namespace Levine.RankThreeLowCharts.Chart1514
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move115803 : moveTest 115803 = true := by kernel_check_true
private theorem target115803 : target (flat 115803) = 50471 := of_decide_eq_true (by kernel_check_true)

private theorem move115804 : moveTest 115804 = true := by kernel_check_true
private theorem target115804 : target (flat 115804) = 50463 := of_decide_eq_true (by kernel_check_true)

private theorem move115805 : moveTest 115805 = true := by kernel_check_true
private theorem target115805 : target (flat 115805) = 50467 := of_decide_eq_true (by kernel_check_true)

private theorem move115806 : moveTest 115806 = true := by kernel_check_true
private theorem target115806 : target (flat 115806) = 50467 := of_decide_eq_true (by kernel_check_true)

private theorem move115807 : moveTest 115807 = true := by kernel_check_true
private theorem target115807 : target (flat 115807) = 50467 := of_decide_eq_true (by kernel_check_true)

private theorem move115808 : moveTest 115808 = true := by kernel_check_true
private theorem target115808 : target (flat 115808) = 50469 := of_decide_eq_true (by kernel_check_true)

private theorem move115809 : moveTest 115809 = true := by kernel_check_true
private theorem target115809 : target (flat 115809) = 50469 := of_decide_eq_true (by kernel_check_true)

private theorem move115810 : moveTest 115810 = true := by kernel_check_true
private theorem target115810 : target (flat 115810) = 50468 := of_decide_eq_true (by kernel_check_true)

theorem moves26 (a : ℕ) (lo : 115803 ≤ a) (hi : a < 115811) :
    CheckedAddress a := by
  have choice : a = 115803 ∨ a = 115804 ∨ a = 115805 ∨ a = 115806 ∨ a = 115807 ∨ a = 115808 ∨ a = 115809 ∨ a = 115810 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target115803]
    exact ⟨move115803, price50471⟩
  · unfold CheckedAddress
    rw [target115804]
    exact ⟨move115804, price50463⟩
  · unfold CheckedAddress
    rw [target115805]
    exact ⟨move115805, price50467⟩
  · unfold CheckedAddress
    rw [target115806]
    exact ⟨move115806, price50467⟩
  · unfold CheckedAddress
    rw [target115807]
    exact ⟨move115807, price50467⟩
  · unfold CheckedAddress
    rw [target115808]
    exact ⟨move115808, price50469⟩
  · unfold CheckedAddress
    rw [target115809]
    exact ⟨move115809, price50469⟩
  · unfold CheckedAddress
    rw [target115810]
    exact ⟨move115810, price50468⟩

end Levine.RankThreeLowCharts.Chart1514
