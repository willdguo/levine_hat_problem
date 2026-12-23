import Levine.RankThreeLowCharts.Chart155SharedShards.Input
import Levine.RankThreeLowCharts.Chart155SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart155SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart155SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart155SharedShards.Prices015
import Levine.RankThreeLowCharts.Chart155SharedShards.Prices022
import Levine.RankThreeLowCharts.Chart155SharedShards.Prices023

namespace Levine.RankThreeLowCharts.Chart155
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move39575 : moveTest 39575 = true := by kernel_check_true
private theorem target39575 : target (flat 39575) = 12488 := of_decide_eq_true (by kernel_check_true)

private theorem move39576 : moveTest 39576 = true := by kernel_check_true
private theorem target39576 : target (flat 39576) = 12475 := of_decide_eq_true (by kernel_check_true)

private theorem move39577 : moveTest 39577 = true := by kernel_check_true
private theorem target39577 : target (flat 39577) = 12487 := of_decide_eq_true (by kernel_check_true)

private theorem move39578 : moveTest 39578 = true := by kernel_check_true
private theorem target39578 : target (flat 39578) = 12487 := of_decide_eq_true (by kernel_check_true)

private theorem move39579 : moveTest 39579 = true := by kernel_check_true
private theorem target39579 : target (flat 39579) = 12499 := of_decide_eq_true (by kernel_check_true)

private theorem move39580 : moveTest 39580 = true := by kernel_check_true
private theorem target39580 : target (flat 39580) = 12513 := of_decide_eq_true (by kernel_check_true)

private theorem move39581 : moveTest 39581 = true := by kernel_check_true
private theorem target39581 : target (flat 39581) = 12493 := of_decide_eq_true (by kernel_check_true)

private theorem move39582 : moveTest 39582 = true := by kernel_check_true
private theorem target39582 : target (flat 39582) = 12515 := of_decide_eq_true (by kernel_check_true)

theorem moves0 (a : ℕ) (lo : 39575 ≤ a) (hi : a < 39583) :
    CheckedAddress a := by
  have choice : a = 39575 ∨ a = 39576 ∨ a = 39577 ∨ a = 39578 ∨ a = 39579 ∨ a = 39580 ∨ a = 39581 ∨ a = 39582 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target39575]
    exact ⟨move39575, price12488⟩
  · unfold CheckedAddress
    rw [target39576]
    exact ⟨move39576, price12475⟩
  · unfold CheckedAddress
    rw [target39577]
    exact ⟨move39577, price12487⟩
  · unfold CheckedAddress
    rw [target39578]
    exact ⟨move39578, price12487⟩
  · unfold CheckedAddress
    rw [target39579]
    exact ⟨move39579, price12499⟩
  · unfold CheckedAddress
    rw [target39580]
    exact ⟨move39580, price12513⟩
  · unfold CheckedAddress
    rw [target39581]
    exact ⟨move39581, price12493⟩
  · unfold CheckedAddress
    rw [target39582]
    exact ⟨move39582, price12515⟩

end Levine.RankThreeLowCharts.Chart155
