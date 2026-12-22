import Levine.RankThreeLowCharts.Chart6SharedShards.Input
import Levine.RankThreeLowCharts.Chart6SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart6SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart6SharedShards.Prices005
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

private theorem move11166 : moveTest 11166 = true := by kernel_check_true
private theorem target11166 : target (flat 11166) = 1331 := of_decide_eq_true (by kernel_check_true)

private theorem move11167 : moveTest 11167 = true := by kernel_check_true
private theorem target11167 : target (flat 11167) = 1344 := of_decide_eq_true (by kernel_check_true)

private theorem move11168 : moveTest 11168 = true := by kernel_check_true
private theorem target11168 : target (flat 11168) = 1323 := of_decide_eq_true (by kernel_check_true)

private theorem move11169 : moveTest 11169 = true := by kernel_check_true
private theorem target11169 : target (flat 11169) = 1336 := of_decide_eq_true (by kernel_check_true)

private theorem move11170 : moveTest 11170 = true := by kernel_check_true
private theorem target11170 : target (flat 11170) = 1328 := of_decide_eq_true (by kernel_check_true)

private theorem move11171 : moveTest 11171 = true := by kernel_check_true
private theorem target11171 : target (flat 11171) = 1341 := of_decide_eq_true (by kernel_check_true)

private theorem move11172 : moveTest 11172 = true := by kernel_check_true
private theorem target11172 : target (flat 11172) = 1333 := of_decide_eq_true (by kernel_check_true)

private theorem move11173 : moveTest 11173 = true := by kernel_check_true
private theorem target11173 : target (flat 11173) = 1323 := of_decide_eq_true (by kernel_check_true)


theorem moves14 (a : ℕ) (lo : 11166 ≤ a) (hi : a < 11174) :
    CheckedAddress a := by
  have choice : a = 11166 ∨ a = 11167 ∨ a = 11168 ∨ a = 11169 ∨ a = 11170 ∨ a = 11171 ∨ a = 11172 ∨ a = 11173 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target11166]
    exact ⟨move11166, price1331⟩
  · unfold CheckedAddress
    rw [target11167]
    exact ⟨move11167, price1344⟩
  · unfold CheckedAddress
    rw [target11168]
    exact ⟨move11168, price1323⟩
  · unfold CheckedAddress
    rw [target11169]
    exact ⟨move11169, price1336⟩
  · unfold CheckedAddress
    rw [target11170]
    exact ⟨move11170, price1328⟩
  · unfold CheckedAddress
    rw [target11171]
    exact ⟨move11171, price1341⟩
  · unfold CheckedAddress
    rw [target11172]
    exact ⟨move11172, price1333⟩
  · unfold CheckedAddress
    rw [target11173]
    exact ⟨move11173, price1323⟩

end Levine.RankThreeLowCharts.Chart6
