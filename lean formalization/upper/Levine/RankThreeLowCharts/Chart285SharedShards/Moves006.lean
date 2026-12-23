import Levine.RankThreeLowCharts.Chart285SharedShards.Input
import Levine.RankThreeLowCharts.Chart285SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart285SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart285SharedShards.Prices017
import Levine.RankThreeLowCharts.Chart285SharedShards.Prices018
import Levine.RankThreeLowCharts.Chart285SharedShards.Prices019

namespace Levine.RankThreeLowCharts.Chart285
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move57375 : moveTest 57375 = true := by kernel_check_true
private theorem target57375 : target (flat 57375) = 19009 := of_decide_eq_true (by kernel_check_true)

private theorem move57376 : moveTest 57376 = true := by kernel_check_true
private theorem target57376 : target (flat 57376) = 19009 := of_decide_eq_true (by kernel_check_true)

private theorem move57377 : moveTest 57377 = true := by kernel_check_true
private theorem target57377 : target (flat 57377) = 19007 := of_decide_eq_true (by kernel_check_true)

private theorem move57378 : moveTest 57378 = true := by kernel_check_true
private theorem target57378 : target (flat 57378) = 19007 := of_decide_eq_true (by kernel_check_true)

private theorem move57379 : moveTest 57379 = true := by kernel_check_true
private theorem target57379 : target (flat 57379) = 19021 := of_decide_eq_true (by kernel_check_true)

private theorem move57380 : moveTest 57380 = true := by kernel_check_true
private theorem target57380 : target (flat 57380) = 19026 := of_decide_eq_true (by kernel_check_true)

private theorem move57381 : moveTest 57381 = true := by kernel_check_true
private theorem target57381 : target (flat 57381) = 19026 := of_decide_eq_true (by kernel_check_true)

private theorem move57382 : moveTest 57382 = true := by kernel_check_true
private theorem target57382 : target (flat 57382) = 19023 := of_decide_eq_true (by kernel_check_true)

theorem moves6 (a : ℕ) (lo : 57375 ≤ a) (hi : a < 57383) :
    CheckedAddress a := by
  have choice : a = 57375 ∨ a = 57376 ∨ a = 57377 ∨ a = 57378 ∨ a = 57379 ∨ a = 57380 ∨ a = 57381 ∨ a = 57382 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target57375]
    exact ⟨move57375, price19009⟩
  · unfold CheckedAddress
    rw [target57376]
    exact ⟨move57376, price19009⟩
  · unfold CheckedAddress
    rw [target57377]
    exact ⟨move57377, price19007⟩
  · unfold CheckedAddress
    rw [target57378]
    exact ⟨move57378, price19007⟩
  · unfold CheckedAddress
    rw [target57379]
    exact ⟨move57379, price19021⟩
  · unfold CheckedAddress
    rw [target57380]
    exact ⟨move57380, price19026⟩
  · unfold CheckedAddress
    rw [target57381]
    exact ⟨move57381, price19026⟩
  · unfold CheckedAddress
    rw [target57382]
    exact ⟨move57382, price19023⟩

end Levine.RankThreeLowCharts.Chart285
