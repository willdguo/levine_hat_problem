import Levine.RankThreeLowCharts.Chart6SharedShards.Input
import Levine.RankThreeLowCharts.Chart6SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart6SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart6SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart6SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart6SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart6SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart6SharedShards.Prices011

namespace Levine.RankThreeLowCharts.Chart6
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move11182 : moveTest 11182 = true := by kernel_check_true
private theorem target11182 : target (flat 11182) = 1329 := of_decide_eq_true (by kernel_check_true)

private theorem move11183 : moveTest 11183 = true := by kernel_check_true
private theorem target11183 : target (flat 11183) = 1342 := of_decide_eq_true (by kernel_check_true)

private theorem move11184 : moveTest 11184 = true := by kernel_check_true
private theorem target11184 : target (flat 11184) = 1322 := of_decide_eq_true (by kernel_check_true)

private theorem move11185 : moveTest 11185 = true := by kernel_check_true
private theorem target11185 : target (flat 11185) = 1335 := of_decide_eq_true (by kernel_check_true)

private theorem move11186 : moveTest 11186 = true := by kernel_check_true
private theorem target11186 : target (flat 11186) = 1326 := of_decide_eq_true (by kernel_check_true)

private theorem move11187 : moveTest 11187 = true := by kernel_check_true
private theorem target11187 : target (flat 11187) = 1339 := of_decide_eq_true (by kernel_check_true)

private theorem move11188 : moveTest 11188 = true := by kernel_check_true
private theorem target11188 : target (flat 11188) = 1330 := of_decide_eq_true (by kernel_check_true)

private theorem move11189 : moveTest 11189 = true := by kernel_check_true
private theorem target11189 : target (flat 11189) = 1343 := of_decide_eq_true (by kernel_check_true)


theorem moves16 (a : ℕ) (lo : 11182 ≤ a) (hi : a < 11190) :
    CheckedAddress a := by
  have choice : a = 11182 ∨ a = 11183 ∨ a = 11184 ∨ a = 11185 ∨ a = 11186 ∨ a = 11187 ∨ a = 11188 ∨ a = 11189 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target11182]
    exact ⟨move11182, price1329⟩
  · unfold CheckedAddress
    rw [target11183]
    exact ⟨move11183, price1342⟩
  · unfold CheckedAddress
    rw [target11184]
    exact ⟨move11184, price1322⟩
  · unfold CheckedAddress
    rw [target11185]
    exact ⟨move11185, price1335⟩
  · unfold CheckedAddress
    rw [target11186]
    exact ⟨move11186, price1326⟩
  · unfold CheckedAddress
    rw [target11187]
    exact ⟨move11187, price1339⟩
  · unfold CheckedAddress
    rw [target11188]
    exact ⟨move11188, price1330⟩
  · unfold CheckedAddress
    rw [target11189]
    exact ⟨move11189, price1343⟩

end Levine.RankThreeLowCharts.Chart6
