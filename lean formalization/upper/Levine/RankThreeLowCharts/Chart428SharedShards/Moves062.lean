import Levine.RankThreeLowCharts.Chart428SharedShards.Input
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices016

namespace Levine.RankThreeLowCharts.Chart428
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move68491 : moveTest 68491 = true := by kernel_check_true
private theorem target68491 : target (flat 68491) = 24083 := of_decide_eq_true (by kernel_check_true)

private theorem move68492 : moveTest 68492 = true := by kernel_check_true
private theorem target68492 : target (flat 68492) = 24110 := of_decide_eq_true (by kernel_check_true)

private theorem move68493 : moveTest 68493 = true := by kernel_check_true
private theorem target68493 : target (flat 68493) = 24107 := of_decide_eq_true (by kernel_check_true)

private theorem move68494 : moveTest 68494 = true := by kernel_check_true
private theorem target68494 : target (flat 68494) = 24107 := of_decide_eq_true (by kernel_check_true)

private theorem move68495 : moveTest 68495 = true := by kernel_check_true
private theorem target68495 : target (flat 68495) = 24092 := of_decide_eq_true (by kernel_check_true)

private theorem move68496 : moveTest 68496 = true := by kernel_check_true
private theorem target68496 : target (flat 68496) = 24090 := of_decide_eq_true (by kernel_check_true)

private theorem move68497 : moveTest 68497 = true := by kernel_check_true
private theorem target68497 : target (flat 68497) = 24090 := of_decide_eq_true (by kernel_check_true)

private theorem move68498 : moveTest 68498 = true := by kernel_check_true
private theorem target68498 : target (flat 68498) = 24086 := of_decide_eq_true (by kernel_check_true)

theorem moves62 (a : ℕ) (lo : 68491 ≤ a) (hi : a < 68499) :
    CheckedAddress a := by
  have choice : a = 68491 ∨ a = 68492 ∨ a = 68493 ∨ a = 68494 ∨ a = 68495 ∨ a = 68496 ∨ a = 68497 ∨ a = 68498 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target68491]
    exact ⟨move68491, price24083⟩
  · unfold CheckedAddress
    rw [target68492]
    exact ⟨move68492, price24110⟩
  · unfold CheckedAddress
    rw [target68493]
    exact ⟨move68493, price24107⟩
  · unfold CheckedAddress
    rw [target68494]
    exact ⟨move68494, price24107⟩
  · unfold CheckedAddress
    rw [target68495]
    exact ⟨move68495, price24092⟩
  · unfold CheckedAddress
    rw [target68496]
    exact ⟨move68496, price24090⟩
  · unfold CheckedAddress
    rw [target68497]
    exact ⟨move68497, price24090⟩
  · unfold CheckedAddress
    rw [target68498]
    exact ⟨move68498, price24086⟩

end Levine.RankThreeLowCharts.Chart428
