import Levine.RankThreeLowCharts.Chart6SharedShards.Input
import Levine.RankThreeLowCharts.Chart6SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart6SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart6SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart6SharedShards.Prices012

namespace Levine.RankThreeLowCharts.Chart6
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move11246 : moveTest 11246 = true := by kernel_check_true
private theorem target11246 : target (flat 11246) = 1332 := of_decide_eq_true (by kernel_check_true)

private theorem move11247 : moveTest 11247 = true := by kernel_check_true
private theorem target11247 : target (flat 11247) = 1345 := of_decide_eq_true (by kernel_check_true)

private theorem move11248 : moveTest 11248 = true := by kernel_check_true
private theorem target11248 : target (flat 11248) = 1322 := of_decide_eq_true (by kernel_check_true)

private theorem move11249 : moveTest 11249 = true := by kernel_check_true
private theorem target11249 : target (flat 11249) = 1335 := of_decide_eq_true (by kernel_check_true)

theorem moves24 (a : ℕ) (lo : 11246 ≤ a) (hi : a < 11250) :
    CheckedAddress a := by
  have choice : a = 11246 ∨ a = 11247 ∨ a = 11248 ∨ a = 11249 := by omega
  rcases choice with rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target11246]
    exact ⟨move11246, price1332⟩
  · unfold CheckedAddress
    rw [target11247]
    exact ⟨move11247, price1345⟩
  · unfold CheckedAddress
    rw [target11248]
    exact ⟨move11248, price1322⟩
  · unfold CheckedAddress
    rw [target11249]
    exact ⟨move11249, price1335⟩

end Levine.RankThreeLowCharts.Chart6
