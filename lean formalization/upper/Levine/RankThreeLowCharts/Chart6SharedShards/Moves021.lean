import Levine.RankThreeLowCharts.Chart6SharedShards.Input
import Levine.RankThreeLowCharts.Chart6SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart6SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart6SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart6SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart6SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart6SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart6SharedShards.Prices012

namespace Levine.RankThreeLowCharts.Chart6
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move11222 : moveTest 11222 = true := by kernel_check_true
private theorem target11222 : target (flat 11222) = 1329 := of_decide_eq_true (by kernel_check_true)

private theorem move11223 : moveTest 11223 = true := by kernel_check_true
private theorem target11223 : target (flat 11223) = 1342 := of_decide_eq_true (by kernel_check_true)

private theorem move11224 : moveTest 11224 = true := by kernel_check_true
private theorem target11224 : target (flat 11224) = 1332 := of_decide_eq_true (by kernel_check_true)

private theorem move11225 : moveTest 11225 = true := by kernel_check_true
private theorem target11225 : target (flat 11225) = 1345 := of_decide_eq_true (by kernel_check_true)

private theorem move11226 : moveTest 11226 = true := by kernel_check_true
private theorem target11226 : target (flat 11226) = 1328 := of_decide_eq_true (by kernel_check_true)

private theorem move11227 : moveTest 11227 = true := by kernel_check_true
private theorem target11227 : target (flat 11227) = 1341 := of_decide_eq_true (by kernel_check_true)

private theorem move11228 : moveTest 11228 = true := by kernel_check_true
private theorem target11228 : target (flat 11228) = 1322 := of_decide_eq_true (by kernel_check_true)

private theorem move11229 : moveTest 11229 = true := by kernel_check_true
private theorem target11229 : target (flat 11229) = 1335 := of_decide_eq_true (by kernel_check_true)


theorem moves21 (a : ℕ) (lo : 11222 ≤ a) (hi : a < 11230) :
    CheckedAddress a := by
  have choice : a = 11222 ∨ a = 11223 ∨ a = 11224 ∨ a = 11225 ∨ a = 11226 ∨ a = 11227 ∨ a = 11228 ∨ a = 11229 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target11222]
    exact ⟨move11222, price1329⟩
  · unfold CheckedAddress
    rw [target11223]
    exact ⟨move11223, price1342⟩
  · unfold CheckedAddress
    rw [target11224]
    exact ⟨move11224, price1332⟩
  · unfold CheckedAddress
    rw [target11225]
    exact ⟨move11225, price1345⟩
  · unfold CheckedAddress
    rw [target11226]
    exact ⟨move11226, price1328⟩
  · unfold CheckedAddress
    rw [target11227]
    exact ⟨move11227, price1341⟩
  · unfold CheckedAddress
    rw [target11228]
    exact ⟨move11228, price1322⟩
  · unfold CheckedAddress
    rw [target11229]
    exact ⟨move11229, price1335⟩

end Levine.RankThreeLowCharts.Chart6
