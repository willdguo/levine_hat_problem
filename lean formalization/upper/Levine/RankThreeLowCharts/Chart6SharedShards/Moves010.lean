import Levine.RankThreeLowCharts.Chart6SharedShards.Input
import Levine.RankThreeLowCharts.Chart6SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart6SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart6SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart6SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart6SharedShards.Prices010

namespace Levine.RankThreeLowCharts.Chart6
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move11134 : moveTest 11134 = true := by kernel_check_true
private theorem target11134 : target (flat 11134) = 1326 := of_decide_eq_true (by kernel_check_true)

private theorem move11135 : moveTest 11135 = true := by kernel_check_true
private theorem target11135 : target (flat 11135) = 1339 := of_decide_eq_true (by kernel_check_true)

private theorem move11136 : moveTest 11136 = true := by kernel_check_true
private theorem target11136 : target (flat 11136) = 1326 := of_decide_eq_true (by kernel_check_true)

private theorem move11137 : moveTest 11137 = true := by kernel_check_true
private theorem target11137 : target (flat 11137) = 1339 := of_decide_eq_true (by kernel_check_true)

private theorem move11138 : moveTest 11138 = true := by kernel_check_true
private theorem target11138 : target (flat 11138) = 1333 := of_decide_eq_true (by kernel_check_true)

private theorem move11139 : moveTest 11139 = true := by kernel_check_true
private theorem target11139 : target (flat 11139) = 1327 := of_decide_eq_true (by kernel_check_true)

private theorem move11140 : moveTest 11140 = true := by kernel_check_true
private theorem target11140 : target (flat 11140) = 1340 := of_decide_eq_true (by kernel_check_true)

private theorem move11141 : moveTest 11141 = true := by kernel_check_true
private theorem target11141 : target (flat 11141) = 1330 := of_decide_eq_true (by kernel_check_true)


theorem moves10 (a : ℕ) (lo : 11134 ≤ a) (hi : a < 11142) :
    CheckedAddress a := by
  have choice : a = 11134 ∨ a = 11135 ∨ a = 11136 ∨ a = 11137 ∨ a = 11138 ∨ a = 11139 ∨ a = 11140 ∨ a = 11141 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target11134]
    exact ⟨move11134, price1326⟩
  · unfold CheckedAddress
    rw [target11135]
    exact ⟨move11135, price1339⟩
  · unfold CheckedAddress
    rw [target11136]
    exact ⟨move11136, price1326⟩
  · unfold CheckedAddress
    rw [target11137]
    exact ⟨move11137, price1339⟩
  · unfold CheckedAddress
    rw [target11138]
    exact ⟨move11138, price1333⟩
  · unfold CheckedAddress
    rw [target11139]
    exact ⟨move11139, price1327⟩
  · unfold CheckedAddress
    rw [target11140]
    exact ⟨move11140, price1340⟩
  · unfold CheckedAddress
    rw [target11141]
    exact ⟨move11141, price1330⟩

end Levine.RankThreeLowCharts.Chart6
