import Levine.RankThreeLowCharts.Chart155SharedShards.Input
import Levine.RankThreeLowCharts.Chart155SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart155SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart155SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart155SharedShards.Prices015
import Levine.RankThreeLowCharts.Chart155SharedShards.Prices021
import Levine.RankThreeLowCharts.Chart155SharedShards.Prices022

namespace Levine.RankThreeLowCharts.Chart155
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move39591 : moveTest 39591 = true := by kernel_check_true
private theorem target39591 : target (flat 39591) = 12512 := of_decide_eq_true (by kernel_check_true)

private theorem move39592 : moveTest 39592 = true := by kernel_check_true
private theorem target39592 : target (flat 39592) = 12488 := of_decide_eq_true (by kernel_check_true)

private theorem move39593 : moveTest 39593 = true := by kernel_check_true
private theorem target39593 : target (flat 39593) = 12475 := of_decide_eq_true (by kernel_check_true)

private theorem move39594 : moveTest 39594 = true := by kernel_check_true
private theorem target39594 : target (flat 39594) = 12487 := of_decide_eq_true (by kernel_check_true)

private theorem move39595 : moveTest 39595 = true := by kernel_check_true
private theorem target39595 : target (flat 39595) = 12487 := of_decide_eq_true (by kernel_check_true)

private theorem move39596 : moveTest 39596 = true := by kernel_check_true
private theorem target39596 : target (flat 39596) = 12499 := of_decide_eq_true (by kernel_check_true)

private theorem move39597 : moveTest 39597 = true := by kernel_check_true
private theorem target39597 : target (flat 39597) = 12513 := of_decide_eq_true (by kernel_check_true)

private theorem move39598 : moveTest 39598 = true := by kernel_check_true
private theorem target39598 : target (flat 39598) = 12493 := of_decide_eq_true (by kernel_check_true)

theorem moves2 (a : ℕ) (lo : 39591 ≤ a) (hi : a < 39599) :
    CheckedAddress a := by
  have choice : a = 39591 ∨ a = 39592 ∨ a = 39593 ∨ a = 39594 ∨ a = 39595 ∨ a = 39596 ∨ a = 39597 ∨ a = 39598 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target39591]
    exact ⟨move39591, price12512⟩
  · unfold CheckedAddress
    rw [target39592]
    exact ⟨move39592, price12488⟩
  · unfold CheckedAddress
    rw [target39593]
    exact ⟨move39593, price12475⟩
  · unfold CheckedAddress
    rw [target39594]
    exact ⟨move39594, price12487⟩
  · unfold CheckedAddress
    rw [target39595]
    exact ⟨move39595, price12487⟩
  · unfold CheckedAddress
    rw [target39596]
    exact ⟨move39596, price12499⟩
  · unfold CheckedAddress
    rw [target39597]
    exact ⟨move39597, price12513⟩
  · unfold CheckedAddress
    rw [target39598]
    exact ⟨move39598, price12493⟩

end Levine.RankThreeLowCharts.Chart155
