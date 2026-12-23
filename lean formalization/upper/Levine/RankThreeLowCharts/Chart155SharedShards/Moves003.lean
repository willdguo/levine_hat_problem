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

private theorem move39599 : moveTest 39599 = true := by kernel_check_true
private theorem target39599 : target (flat 39599) = 12515 := of_decide_eq_true (by kernel_check_true)

private theorem move39600 : moveTest 39600 = true := by kernel_check_true
private theorem target39600 : target (flat 39600) = 12513 := of_decide_eq_true (by kernel_check_true)

private theorem move39601 : moveTest 39601 = true := by kernel_check_true
private theorem target39601 : target (flat 39601) = 12493 := of_decide_eq_true (by kernel_check_true)

private theorem move39602 : moveTest 39602 = true := by kernel_check_true
private theorem target39602 : target (flat 39602) = 12515 := of_decide_eq_true (by kernel_check_true)

private theorem move39603 : moveTest 39603 = true := by kernel_check_true
private theorem target39603 : target (flat 39603) = 12514 := of_decide_eq_true (by kernel_check_true)

private theorem move39604 : moveTest 39604 = true := by kernel_check_true
private theorem target39604 : target (flat 39604) = 12511 := of_decide_eq_true (by kernel_check_true)

private theorem move39605 : moveTest 39605 = true := by kernel_check_true
private theorem target39605 : target (flat 39605) = 12511 := of_decide_eq_true (by kernel_check_true)

private theorem move39606 : moveTest 39606 = true := by kernel_check_true
private theorem target39606 : target (flat 39606) = 12494 := of_decide_eq_true (by kernel_check_true)

theorem moves3 (a : ℕ) (lo : 39599 ≤ a) (hi : a < 39607) :
    CheckedAddress a := by
  have choice : a = 39599 ∨ a = 39600 ∨ a = 39601 ∨ a = 39602 ∨ a = 39603 ∨ a = 39604 ∨ a = 39605 ∨ a = 39606 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target39599]
    exact ⟨move39599, price12515⟩
  · unfold CheckedAddress
    rw [target39600]
    exact ⟨move39600, price12513⟩
  · unfold CheckedAddress
    rw [target39601]
    exact ⟨move39601, price12493⟩
  · unfold CheckedAddress
    rw [target39602]
    exact ⟨move39602, price12515⟩
  · unfold CheckedAddress
    rw [target39603]
    exact ⟨move39603, price12514⟩
  · unfold CheckedAddress
    rw [target39604]
    exact ⟨move39604, price12511⟩
  · unfold CheckedAddress
    rw [target39605]
    exact ⟨move39605, price12511⟩
  · unfold CheckedAddress
    rw [target39606]
    exact ⟨move39606, price12494⟩

end Levine.RankThreeLowCharts.Chart155
