import Levine.RankThreeLowCharts.Chart6SharedShards.Input
import Levine.RankThreeLowCharts.Chart6SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart6SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart6SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart6SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart6SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart6SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart6SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart6SharedShards.Prices011

namespace Levine.RankThreeLowCharts.Chart6
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move11198 : moveTest 11198 = true := by kernel_check_true
private theorem target11198 : target (flat 11198) = 1334 := of_decide_eq_true (by kernel_check_true)

private theorem move11199 : moveTest 11199 = true := by kernel_check_true
private theorem target11199 : target (flat 11199) = 1324 := of_decide_eq_true (by kernel_check_true)

private theorem move11200 : moveTest 11200 = true := by kernel_check_true
private theorem target11200 : target (flat 11200) = 1337 := of_decide_eq_true (by kernel_check_true)

private theorem move11201 : moveTest 11201 = true := by kernel_check_true
private theorem target11201 : target (flat 11201) = 1327 := of_decide_eq_true (by kernel_check_true)

private theorem move11202 : moveTest 11202 = true := by kernel_check_true
private theorem target11202 : target (flat 11202) = 1340 := of_decide_eq_true (by kernel_check_true)

private theorem move11203 : moveTest 11203 = true := by kernel_check_true
private theorem target11203 : target (flat 11203) = 1330 := of_decide_eq_true (by kernel_check_true)

private theorem move11204 : moveTest 11204 = true := by kernel_check_true
private theorem target11204 : target (flat 11204) = 1343 := of_decide_eq_true (by kernel_check_true)

private theorem move11205 : moveTest 11205 = true := by kernel_check_true
private theorem target11205 : target (flat 11205) = 1323 := of_decide_eq_true (by kernel_check_true)


theorem moves18 (a : ℕ) (lo : 11198 ≤ a) (hi : a < 11206) :
    CheckedAddress a := by
  have choice : a = 11198 ∨ a = 11199 ∨ a = 11200 ∨ a = 11201 ∨ a = 11202 ∨ a = 11203 ∨ a = 11204 ∨ a = 11205 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target11198]
    exact ⟨move11198, price1334⟩
  · unfold CheckedAddress
    rw [target11199]
    exact ⟨move11199, price1324⟩
  · unfold CheckedAddress
    rw [target11200]
    exact ⟨move11200, price1337⟩
  · unfold CheckedAddress
    rw [target11201]
    exact ⟨move11201, price1327⟩
  · unfold CheckedAddress
    rw [target11202]
    exact ⟨move11202, price1340⟩
  · unfold CheckedAddress
    rw [target11203]
    exact ⟨move11203, price1330⟩
  · unfold CheckedAddress
    rw [target11204]
    exact ⟨move11204, price1343⟩
  · unfold CheckedAddress
    rw [target11205]
    exact ⟨move11205, price1323⟩

end Levine.RankThreeLowCharts.Chart6
