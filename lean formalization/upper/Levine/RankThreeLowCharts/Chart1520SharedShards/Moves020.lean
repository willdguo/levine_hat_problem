import Levine.RankThreeLowCharts.Chart1520SharedShards.Input
import Levine.RankThreeLowCharts.Chart1520SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart1520SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart1520SharedShards.Prices003

namespace Levine.RankThreeLowCharts.Chart1520
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move116023 : moveTest 116023 = true := by kernel_check_true
private theorem target116023 : target (flat 116023) = 50488 := of_decide_eq_true (by kernel_check_true)

private theorem move116024 : moveTest 116024 = true := by kernel_check_true
private theorem target116024 : target (flat 116024) = 50486 := of_decide_eq_true (by kernel_check_true)

private theorem move116025 : moveTest 116025 = true := by kernel_check_true
private theorem target116025 : target (flat 116025) = 50488 := of_decide_eq_true (by kernel_check_true)

private theorem move116026 : moveTest 116026 = true := by kernel_check_true
private theorem target116026 : target (flat 116026) = 50488 := of_decide_eq_true (by kernel_check_true)

private theorem move116027 : moveTest 116027 = true := by kernel_check_true
private theorem target116027 : target (flat 116027) = 50486 := of_decide_eq_true (by kernel_check_true)

private theorem move116028 : moveTest 116028 = true := by kernel_check_true
private theorem target116028 : target (flat 116028) = 50484 := of_decide_eq_true (by kernel_check_true)

private theorem move116029 : moveTest 116029 = true := by kernel_check_true
private theorem target116029 : target (flat 116029) = 50484 := of_decide_eq_true (by kernel_check_true)

private theorem move116030 : moveTest 116030 = true := by kernel_check_true
private theorem target116030 : target (flat 116030) = 50484 := of_decide_eq_true (by kernel_check_true)


theorem moves20 (a : ℕ) (lo : 116023 ≤ a) (hi : a < 116031) :
    CheckedAddress a := by
  have choice : a = 116023 ∨ a = 116024 ∨ a = 116025 ∨ a = 116026 ∨ a = 116027 ∨ a = 116028 ∨ a = 116029 ∨ a = 116030 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target116023]
    exact ⟨move116023, price50488⟩
  · unfold CheckedAddress
    rw [target116024]
    exact ⟨move116024, price50486⟩
  · unfold CheckedAddress
    rw [target116025]
    exact ⟨move116025, price50488⟩
  · unfold CheckedAddress
    rw [target116026]
    exact ⟨move116026, price50488⟩
  · unfold CheckedAddress
    rw [target116027]
    exact ⟨move116027, price50486⟩
  · unfold CheckedAddress
    rw [target116028]
    exact ⟨move116028, price50484⟩
  · unfold CheckedAddress
    rw [target116029]
    exact ⟨move116029, price50484⟩
  · unfold CheckedAddress
    rw [target116030]
    exact ⟨move116030, price50484⟩

end Levine.RankThreeLowCharts.Chart1520
