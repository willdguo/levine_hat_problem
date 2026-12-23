import Levine.RankThreeLowCharts.Chart428SharedShards.Input
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices007

namespace Levine.RankThreeLowCharts.Chart428
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move68555 : moveTest 68555 = true := by kernel_check_true
private theorem target68555 : target (flat 68555) = 24083 := of_decide_eq_true (by kernel_check_true)

private theorem move68556 : moveTest 68556 = true := by kernel_check_true
private theorem target68556 : target (flat 68556) = 24090 := of_decide_eq_true (by kernel_check_true)

private theorem move68557 : moveTest 68557 = true := by kernel_check_true
private theorem target68557 : target (flat 68557) = 24090 := of_decide_eq_true (by kernel_check_true)

private theorem move68558 : moveTest 68558 = true := by kernel_check_true
private theorem target68558 : target (flat 68558) = 24086 := of_decide_eq_true (by kernel_check_true)

private theorem move68559 : moveTest 68559 = true := by kernel_check_true
private theorem target68559 : target (flat 68559) = 24084 := of_decide_eq_true (by kernel_check_true)

private theorem move68560 : moveTest 68560 = true := by kernel_check_true
private theorem target68560 : target (flat 68560) = 24092 := of_decide_eq_true (by kernel_check_true)

private theorem move68561 : moveTest 68561 = true := by kernel_check_true
private theorem target68561 : target (flat 68561) = 24090 := of_decide_eq_true (by kernel_check_true)

private theorem move68562 : moveTest 68562 = true := by kernel_check_true
private theorem target68562 : target (flat 68562) = 24090 := of_decide_eq_true (by kernel_check_true)

theorem moves70 (a : ℕ) (lo : 68555 ≤ a) (hi : a < 68563) :
    CheckedAddress a := by
  have choice : a = 68555 ∨ a = 68556 ∨ a = 68557 ∨ a = 68558 ∨ a = 68559 ∨ a = 68560 ∨ a = 68561 ∨ a = 68562 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target68555]
    exact ⟨move68555, price24083⟩
  · unfold CheckedAddress
    rw [target68556]
    exact ⟨move68556, price24090⟩
  · unfold CheckedAddress
    rw [target68557]
    exact ⟨move68557, price24090⟩
  · unfold CheckedAddress
    rw [target68558]
    exact ⟨move68558, price24086⟩
  · unfold CheckedAddress
    rw [target68559]
    exact ⟨move68559, price24084⟩
  · unfold CheckedAddress
    rw [target68560]
    exact ⟨move68560, price24092⟩
  · unfold CheckedAddress
    rw [target68561]
    exact ⟨move68561, price24090⟩
  · unfold CheckedAddress
    rw [target68562]
    exact ⟨move68562, price24090⟩

end Levine.RankThreeLowCharts.Chart428
