import Levine.RankThreeLowCharts.Chart6SharedShards.Input
import Levine.RankThreeLowCharts.Chart6SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart6SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart6SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart6SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart6SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart6SharedShards.Prices012

namespace Levine.RankThreeLowCharts.Chart6
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move11054 : moveTest 11054 = true := by kernel_check_true
private theorem target11054 : target (flat 11054) = 1323 := of_decide_eq_true (by kernel_check_true)

private theorem move11055 : moveTest 11055 = true := by kernel_check_true
private theorem target11055 : target (flat 11055) = 1336 := of_decide_eq_true (by kernel_check_true)

private theorem move11056 : moveTest 11056 = true := by kernel_check_true
private theorem target11056 : target (flat 11056) = 1332 := of_decide_eq_true (by kernel_check_true)

private theorem move11057 : moveTest 11057 = true := by kernel_check_true
private theorem target11057 : target (flat 11057) = 1345 := of_decide_eq_true (by kernel_check_true)

private theorem move11058 : moveTest 11058 = true := by kernel_check_true
private theorem target11058 : target (flat 11058) = 1328 := of_decide_eq_true (by kernel_check_true)

private theorem move11059 : moveTest 11059 = true := by kernel_check_true
private theorem target11059 : target (flat 11059) = 1341 := of_decide_eq_true (by kernel_check_true)

private theorem move11060 : moveTest 11060 = true := by kernel_check_true
private theorem target11060 : target (flat 11060) = 1333 := of_decide_eq_true (by kernel_check_true)

private theorem move11061 : moveTest 11061 = true := by kernel_check_true
private theorem target11061 : target (flat 11061) = 1323 := of_decide_eq_true (by kernel_check_true)


theorem moves0 (a : ℕ) (lo : 11054 ≤ a) (hi : a < 11062) :
    CheckedAddress a := by
  have choice : a = 11054 ∨ a = 11055 ∨ a = 11056 ∨ a = 11057 ∨ a = 11058 ∨ a = 11059 ∨ a = 11060 ∨ a = 11061 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target11054]
    exact ⟨move11054, price1323⟩
  · unfold CheckedAddress
    rw [target11055]
    exact ⟨move11055, price1336⟩
  · unfold CheckedAddress
    rw [target11056]
    exact ⟨move11056, price1332⟩
  · unfold CheckedAddress
    rw [target11057]
    exact ⟨move11057, price1345⟩
  · unfold CheckedAddress
    rw [target11058]
    exact ⟨move11058, price1328⟩
  · unfold CheckedAddress
    rw [target11059]
    exact ⟨move11059, price1341⟩
  · unfold CheckedAddress
    rw [target11060]
    exact ⟨move11060, price1333⟩
  · unfold CheckedAddress
    rw [target11061]
    exact ⟨move11061, price1323⟩

end Levine.RankThreeLowCharts.Chart6
