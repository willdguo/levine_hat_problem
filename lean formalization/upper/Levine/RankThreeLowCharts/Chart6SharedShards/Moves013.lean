import Levine.RankThreeLowCharts.Chart6SharedShards.Input
import Levine.RankThreeLowCharts.Chart6SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart6SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart6SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart6SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart6SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart6SharedShards.Prices011

namespace Levine.RankThreeLowCharts.Chart6
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move11158 : moveTest 11158 = true := by kernel_check_true
private theorem target11158 : target (flat 11158) = 1330 := of_decide_eq_true (by kernel_check_true)

private theorem move11159 : moveTest 11159 = true := by kernel_check_true
private theorem target11159 : target (flat 11159) = 1343 := of_decide_eq_true (by kernel_check_true)

private theorem move11160 : moveTest 11160 = true := by kernel_check_true
private theorem target11160 : target (flat 11160) = 1324 := of_decide_eq_true (by kernel_check_true)

private theorem move11161 : moveTest 11161 = true := by kernel_check_true
private theorem target11161 : target (flat 11161) = 1337 := of_decide_eq_true (by kernel_check_true)

private theorem move11162 : moveTest 11162 = true := by kernel_check_true
private theorem target11162 : target (flat 11162) = 1330 := of_decide_eq_true (by kernel_check_true)

private theorem move11163 : moveTest 11163 = true := by kernel_check_true
private theorem target11163 : target (flat 11163) = 1343 := of_decide_eq_true (by kernel_check_true)

private theorem move11164 : moveTest 11164 = true := by kernel_check_true
private theorem target11164 : target (flat 11164) = 1327 := of_decide_eq_true (by kernel_check_true)

private theorem move11165 : moveTest 11165 = true := by kernel_check_true
private theorem target11165 : target (flat 11165) = 1340 := of_decide_eq_true (by kernel_check_true)


theorem moves13 (a : ℕ) (lo : 11158 ≤ a) (hi : a < 11166) :
    CheckedAddress a := by
  have choice : a = 11158 ∨ a = 11159 ∨ a = 11160 ∨ a = 11161 ∨ a = 11162 ∨ a = 11163 ∨ a = 11164 ∨ a = 11165 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target11158]
    exact ⟨move11158, price1330⟩
  · unfold CheckedAddress
    rw [target11159]
    exact ⟨move11159, price1343⟩
  · unfold CheckedAddress
    rw [target11160]
    exact ⟨move11160, price1324⟩
  · unfold CheckedAddress
    rw [target11161]
    exact ⟨move11161, price1337⟩
  · unfold CheckedAddress
    rw [target11162]
    exact ⟨move11162, price1330⟩
  · unfold CheckedAddress
    rw [target11163]
    exact ⟨move11163, price1343⟩
  · unfold CheckedAddress
    rw [target11164]
    exact ⟨move11164, price1327⟩
  · unfold CheckedAddress
    rw [target11165]
    exact ⟨move11165, price1340⟩

end Levine.RankThreeLowCharts.Chart6
