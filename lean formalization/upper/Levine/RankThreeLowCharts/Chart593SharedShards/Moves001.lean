import Levine.RankThreeLowCharts.Chart593SharedShards.Input
import Levine.RankThreeLowCharts.Chart593SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart593SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart593SharedShards.Prices018
import Levine.RankThreeLowCharts.Chart593SharedShards.Prices019
import Levine.RankThreeLowCharts.Chart593SharedShards.Prices023
import Levine.RankThreeLowCharts.Chart593SharedShards.Prices024
import Levine.RankThreeLowCharts.Chart593SharedShards.Prices025

namespace Levine.RankThreeLowCharts.Chart593
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move86181 : moveTest 86181 = true := by kernel_check_true
private theorem target86181 : target (flat 86181) = 34873 := of_decide_eq_true (by kernel_check_true)

private theorem move86182 : moveTest 86182 = true := by kernel_check_true
private theorem target86182 : target (flat 86182) = 34843 := of_decide_eq_true (by kernel_check_true)

private theorem move86183 : moveTest 86183 = true := by kernel_check_true
private theorem target86183 : target (flat 86183) = 34841 := of_decide_eq_true (by kernel_check_true)

private theorem move86184 : moveTest 86184 = true := by kernel_check_true
private theorem target86184 : target (flat 86184) = 34865 := of_decide_eq_true (by kernel_check_true)

private theorem move86185 : moveTest 86185 = true := by kernel_check_true
private theorem target86185 : target (flat 86185) = 34875 := of_decide_eq_true (by kernel_check_true)

private theorem move86186 : moveTest 86186 = true := by kernel_check_true
private theorem target86186 : target (flat 86186) = 34864 := of_decide_eq_true (by kernel_check_true)

private theorem move86187 : moveTest 86187 = true := by kernel_check_true
private theorem target86187 : target (flat 86187) = 34842 := of_decide_eq_true (by kernel_check_true)

private theorem move86188 : moveTest 86188 = true := by kernel_check_true
private theorem target86188 : target (flat 86188) = 34877 := of_decide_eq_true (by kernel_check_true)

theorem moves1 (a : ℕ) (lo : 86181 ≤ a) (hi : a < 86189) :
    CheckedAddress a := by
  have choice : a = 86181 ∨ a = 86182 ∨ a = 86183 ∨ a = 86184 ∨ a = 86185 ∨ a = 86186 ∨ a = 86187 ∨ a = 86188 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target86181]
    exact ⟨move86181, price34873⟩
  · unfold CheckedAddress
    rw [target86182]
    exact ⟨move86182, price34843⟩
  · unfold CheckedAddress
    rw [target86183]
    exact ⟨move86183, price34841⟩
  · unfold CheckedAddress
    rw [target86184]
    exact ⟨move86184, price34865⟩
  · unfold CheckedAddress
    rw [target86185]
    exact ⟨move86185, price34875⟩
  · unfold CheckedAddress
    rw [target86186]
    exact ⟨move86186, price34864⟩
  · unfold CheckedAddress
    rw [target86187]
    exact ⟨move86187, price34842⟩
  · unfold CheckedAddress
    rw [target86188]
    exact ⟨move86188, price34877⟩

end Levine.RankThreeLowCharts.Chart593
