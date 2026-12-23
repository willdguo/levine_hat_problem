import Levine.RankThreeLowCharts.Chart428SharedShards.Input
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices015

namespace Levine.RankThreeLowCharts.Chart428
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move68291 : moveTest 68291 = true := by kernel_check_true
private theorem target68291 : target (flat 68291) = 24108 := of_decide_eq_true (by kernel_check_true)

private theorem move68292 : moveTest 68292 = true := by kernel_check_true
private theorem target68292 : target (flat 68292) = 24108 := of_decide_eq_true (by kernel_check_true)

private theorem move68293 : moveTest 68293 = true := by kernel_check_true
private theorem target68293 : target (flat 68293) = 24096 := of_decide_eq_true (by kernel_check_true)

private theorem move68294 : moveTest 68294 = true := by kernel_check_true
private theorem target68294 : target (flat 68294) = 24094 := of_decide_eq_true (by kernel_check_true)

private theorem move68295 : moveTest 68295 = true := by kernel_check_true
private theorem target68295 : target (flat 68295) = 24094 := of_decide_eq_true (by kernel_check_true)

private theorem move68296 : moveTest 68296 = true := by kernel_check_true
private theorem target68296 : target (flat 68296) = 24085 := of_decide_eq_true (by kernel_check_true)

private theorem move68297 : moveTest 68297 = true := by kernel_check_true
private theorem target68297 : target (flat 68297) = 24083 := of_decide_eq_true (by kernel_check_true)

private theorem move68298 : moveTest 68298 = true := by kernel_check_true
private theorem target68298 : target (flat 68298) = 24108 := of_decide_eq_true (by kernel_check_true)

theorem moves37 (a : ℕ) (lo : 68291 ≤ a) (hi : a < 68299) :
    CheckedAddress a := by
  have choice : a = 68291 ∨ a = 68292 ∨ a = 68293 ∨ a = 68294 ∨ a = 68295 ∨ a = 68296 ∨ a = 68297 ∨ a = 68298 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target68291]
    exact ⟨move68291, price24108⟩
  · unfold CheckedAddress
    rw [target68292]
    exact ⟨move68292, price24108⟩
  · unfold CheckedAddress
    rw [target68293]
    exact ⟨move68293, price24096⟩
  · unfold CheckedAddress
    rw [target68294]
    exact ⟨move68294, price24094⟩
  · unfold CheckedAddress
    rw [target68295]
    exact ⟨move68295, price24094⟩
  · unfold CheckedAddress
    rw [target68296]
    exact ⟨move68296, price24085⟩
  · unfold CheckedAddress
    rw [target68297]
    exact ⟨move68297, price24083⟩
  · unfold CheckedAddress
    rw [target68298]
    exact ⟨move68298, price24108⟩

end Levine.RankThreeLowCharts.Chart428
