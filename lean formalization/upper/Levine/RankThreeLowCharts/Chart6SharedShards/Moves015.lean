import Levine.RankThreeLowCharts.Chart6SharedShards.Input
import Levine.RankThreeLowCharts.Chart6SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart6SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart6SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart6SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart6SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart6SharedShards.Prices012

namespace Levine.RankThreeLowCharts.Chart6
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move11174 : moveTest 11174 = true := by kernel_check_true
private theorem target11174 : target (flat 11174) = 1336 := of_decide_eq_true (by kernel_check_true)

private theorem move11175 : moveTest 11175 = true := by kernel_check_true
private theorem target11175 : target (flat 11175) = 1332 := of_decide_eq_true (by kernel_check_true)

private theorem move11176 : moveTest 11176 = true := by kernel_check_true
private theorem target11176 : target (flat 11176) = 1345 := of_decide_eq_true (by kernel_check_true)

private theorem move11177 : moveTest 11177 = true := by kernel_check_true
private theorem target11177 : target (flat 11177) = 1324 := of_decide_eq_true (by kernel_check_true)

private theorem move11178 : moveTest 11178 = true := by kernel_check_true
private theorem target11178 : target (flat 11178) = 1337 := of_decide_eq_true (by kernel_check_true)

private theorem move11179 : moveTest 11179 = true := by kernel_check_true
private theorem target11179 : target (flat 11179) = 1320 := of_decide_eq_true (by kernel_check_true)

private theorem move11180 : moveTest 11180 = true := by kernel_check_true
private theorem target11180 : target (flat 11180) = 1325 := of_decide_eq_true (by kernel_check_true)

private theorem move11181 : moveTest 11181 = true := by kernel_check_true
private theorem target11181 : target (flat 11181) = 1338 := of_decide_eq_true (by kernel_check_true)


theorem moves15 (a : ℕ) (lo : 11174 ≤ a) (hi : a < 11182) :
    CheckedAddress a := by
  have choice : a = 11174 ∨ a = 11175 ∨ a = 11176 ∨ a = 11177 ∨ a = 11178 ∨ a = 11179 ∨ a = 11180 ∨ a = 11181 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target11174]
    exact ⟨move11174, price1336⟩
  · unfold CheckedAddress
    rw [target11175]
    exact ⟨move11175, price1332⟩
  · unfold CheckedAddress
    rw [target11176]
    exact ⟨move11176, price1345⟩
  · unfold CheckedAddress
    rw [target11177]
    exact ⟨move11177, price1324⟩
  · unfold CheckedAddress
    rw [target11178]
    exact ⟨move11178, price1337⟩
  · unfold CheckedAddress
    rw [target11179]
    exact ⟨move11179, price1320⟩
  · unfold CheckedAddress
    rw [target11180]
    exact ⟨move11180, price1325⟩
  · unfold CheckedAddress
    rw [target11181]
    exact ⟨move11181, price1338⟩

end Levine.RankThreeLowCharts.Chart6
