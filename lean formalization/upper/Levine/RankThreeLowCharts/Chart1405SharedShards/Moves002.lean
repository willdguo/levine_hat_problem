import Levine.RankThreeLowCharts.Chart1405SharedShards.Input
import Levine.RankThreeLowCharts.Chart1405SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart1405SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart1405SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart1405SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart1405SharedShards.Prices021
import Levine.RankThreeLowCharts.Chart1405SharedShards.Prices022
import Levine.RankThreeLowCharts.Chart1405SharedShards.Prices023

namespace Levine.RankThreeLowCharts.Chart1405
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move114131 : moveTest 114131 = true := by kernel_check_true
private theorem target114131 : target (flat 114131) = 49755 := of_decide_eq_true (by kernel_check_true)

private theorem move114132 : moveTest 114132 = true := by kernel_check_true
private theorem target114132 : target (flat 114132) = 49754 := of_decide_eq_true (by kernel_check_true)

private theorem move114133 : moveTest 114133 = true := by kernel_check_true
private theorem target114133 : target (flat 114133) = 49756 := of_decide_eq_true (by kernel_check_true)

private theorem move114134 : moveTest 114134 = true := by kernel_check_true
private theorem target114134 : target (flat 114134) = 49798 := of_decide_eq_true (by kernel_check_true)

private theorem move114135 : moveTest 114135 = true := by kernel_check_true
private theorem target114135 : target (flat 114135) = 49796 := of_decide_eq_true (by kernel_check_true)

private theorem move114136 : moveTest 114136 = true := by kernel_check_true
private theorem target114136 : target (flat 114136) = 49777 := of_decide_eq_true (by kernel_check_true)

private theorem move114137 : moveTest 114137 = true := by kernel_check_true
private theorem target114137 : target (flat 114137) = 49769 := of_decide_eq_true (by kernel_check_true)

private theorem move114138 : moveTest 114138 = true := by kernel_check_true
private theorem target114138 : target (flat 114138) = 49800 := of_decide_eq_true (by kernel_check_true)

theorem moves2 (a : ℕ) (lo : 114131 ≤ a) (hi : a < 114139) :
    CheckedAddress a := by
  have choice : a = 114131 ∨ a = 114132 ∨ a = 114133 ∨ a = 114134 ∨ a = 114135 ∨ a = 114136 ∨ a = 114137 ∨ a = 114138 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target114131]
    exact ⟨move114131, price49755⟩
  · unfold CheckedAddress
    rw [target114132]
    exact ⟨move114132, price49754⟩
  · unfold CheckedAddress
    rw [target114133]
    exact ⟨move114133, price49756⟩
  · unfold CheckedAddress
    rw [target114134]
    exact ⟨move114134, price49798⟩
  · unfold CheckedAddress
    rw [target114135]
    exact ⟨move114135, price49796⟩
  · unfold CheckedAddress
    rw [target114136]
    exact ⟨move114136, price49777⟩
  · unfold CheckedAddress
    rw [target114137]
    exact ⟨move114137, price49769⟩
  · unfold CheckedAddress
    rw [target114138]
    exact ⟨move114138, price49800⟩

end Levine.RankThreeLowCharts.Chart1405
