import Levine.RankThreeLowCharts.Chart155SharedShards.Input
import Levine.RankThreeLowCharts.Chart155SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart155SharedShards.Prices021
import Levine.RankThreeLowCharts.Chart155SharedShards.Prices022
import Levine.RankThreeLowCharts.Chart155SharedShards.Prices023

namespace Levine.RankThreeLowCharts.Chart155
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move39583 : moveTest 39583 = true := by kernel_check_true
private theorem target39583 : target (flat 39583) = 12513 := of_decide_eq_true (by kernel_check_true)

private theorem move39584 : moveTest 39584 = true := by kernel_check_true
private theorem target39584 : target (flat 39584) = 12493 := of_decide_eq_true (by kernel_check_true)

private theorem move39585 : moveTest 39585 = true := by kernel_check_true
private theorem target39585 : target (flat 39585) = 12515 := of_decide_eq_true (by kernel_check_true)

private theorem move39586 : moveTest 39586 = true := by kernel_check_true
private theorem target39586 : target (flat 39586) = 12514 := of_decide_eq_true (by kernel_check_true)

private theorem move39587 : moveTest 39587 = true := by kernel_check_true
private theorem target39587 : target (flat 39587) = 12511 := of_decide_eq_true (by kernel_check_true)

private theorem move39588 : moveTest 39588 = true := by kernel_check_true
private theorem target39588 : target (flat 39588) = 12511 := of_decide_eq_true (by kernel_check_true)

private theorem move39589 : moveTest 39589 = true := by kernel_check_true
private theorem target39589 : target (flat 39589) = 12494 := of_decide_eq_true (by kernel_check_true)

private theorem move39590 : moveTest 39590 = true := by kernel_check_true
private theorem target39590 : target (flat 39590) = 12512 := of_decide_eq_true (by kernel_check_true)

theorem moves1 (a : ℕ) (lo : 39583 ≤ a) (hi : a < 39591) :
    CheckedAddress a := by
  have choice : a = 39583 ∨ a = 39584 ∨ a = 39585 ∨ a = 39586 ∨ a = 39587 ∨ a = 39588 ∨ a = 39589 ∨ a = 39590 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target39583]
    exact ⟨move39583, price12513⟩
  · unfold CheckedAddress
    rw [target39584]
    exact ⟨move39584, price12493⟩
  · unfold CheckedAddress
    rw [target39585]
    exact ⟨move39585, price12515⟩
  · unfold CheckedAddress
    rw [target39586]
    exact ⟨move39586, price12514⟩
  · unfold CheckedAddress
    rw [target39587]
    exact ⟨move39587, price12511⟩
  · unfold CheckedAddress
    rw [target39588]
    exact ⟨move39588, price12511⟩
  · unfold CheckedAddress
    rw [target39589]
    exact ⟨move39589, price12494⟩
  · unfold CheckedAddress
    rw [target39590]
    exact ⟨move39590, price12512⟩

end Levine.RankThreeLowCharts.Chart155
