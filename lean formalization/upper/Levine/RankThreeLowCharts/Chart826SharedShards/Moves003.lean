import Levine.RankThreeLowCharts.Chart826SharedShards.Input
import Levine.RankThreeLowCharts.Chart826SharedShards.Prices020
import Levine.RankThreeLowCharts.Chart826SharedShards.Prices021
import Levine.RankThreeLowCharts.Chart826SharedShards.Prices022

namespace Levine.RankThreeLowCharts.Chart826
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move98490 : moveTest 98490 = true := by kernel_check_true
private theorem target98490 : target (flat 98490) = 41960 := of_decide_eq_true (by kernel_check_true)

private theorem move98491 : moveTest 98491 = true := by kernel_check_true
private theorem target98491 : target (flat 98491) = 41961 := of_decide_eq_true (by kernel_check_true)

private theorem move98492 : moveTest 98492 = true := by kernel_check_true
private theorem target98492 : target (flat 98492) = 41959 := of_decide_eq_true (by kernel_check_true)

private theorem move98493 : moveTest 98493 = true := by kernel_check_true
private theorem target98493 : target (flat 98493) = 41960 := of_decide_eq_true (by kernel_check_true)

private theorem move98494 : moveTest 98494 = true := by kernel_check_true
private theorem target98494 : target (flat 98494) = 41961 := of_decide_eq_true (by kernel_check_true)

private theorem move98495 : moveTest 98495 = true := by kernel_check_true
private theorem target98495 : target (flat 98495) = 41959 := of_decide_eq_true (by kernel_check_true)

private theorem move98496 : moveTest 98496 = true := by kernel_check_true
private theorem target98496 : target (flat 98496) = 41957 := of_decide_eq_true (by kernel_check_true)

private theorem move98497 : moveTest 98497 = true := by kernel_check_true
private theorem target98497 : target (flat 98497) = 41958 := of_decide_eq_true (by kernel_check_true)

theorem moves3 (a : ℕ) (lo : 98490 ≤ a) (hi : a < 98498) :
    CheckedAddress a := by
  have choice : a = 98490 ∨ a = 98491 ∨ a = 98492 ∨ a = 98493 ∨ a = 98494 ∨ a = 98495 ∨ a = 98496 ∨ a = 98497 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target98490]
    exact ⟨move98490, price41960⟩
  · unfold CheckedAddress
    rw [target98491]
    exact ⟨move98491, price41961⟩
  · unfold CheckedAddress
    rw [target98492]
    exact ⟨move98492, price41959⟩
  · unfold CheckedAddress
    rw [target98493]
    exact ⟨move98493, price41960⟩
  · unfold CheckedAddress
    rw [target98494]
    exact ⟨move98494, price41961⟩
  · unfold CheckedAddress
    rw [target98495]
    exact ⟨move98495, price41959⟩
  · unfold CheckedAddress
    rw [target98496]
    exact ⟨move98496, price41957⟩
  · unfold CheckedAddress
    rw [target98497]
    exact ⟨move98497, price41958⟩

end Levine.RankThreeLowCharts.Chart826
