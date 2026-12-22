import Levine.RankThreeLowCharts.Chart6SharedShards.Input
import Levine.RankThreeLowCharts.Chart6SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart6SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart6SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart6SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart6SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart6SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart6SharedShards.Prices012

namespace Levine.RankThreeLowCharts.Chart6
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move11086 : moveTest 11086 = true := by kernel_check_true
private theorem target11086 : target (flat 11086) = 1335 := of_decide_eq_true (by kernel_check_true)

private theorem move11087 : moveTest 11087 = true := by kernel_check_true
private theorem target11087 : target (flat 11087) = 1329 := of_decide_eq_true (by kernel_check_true)

private theorem move11088 : moveTest 11088 = true := by kernel_check_true
private theorem target11088 : target (flat 11088) = 1342 := of_decide_eq_true (by kernel_check_true)

private theorem move11089 : moveTest 11089 = true := by kernel_check_true
private theorem target11089 : target (flat 11089) = 1331 := of_decide_eq_true (by kernel_check_true)

private theorem move11090 : moveTest 11090 = true := by kernel_check_true
private theorem target11090 : target (flat 11090) = 1344 := of_decide_eq_true (by kernel_check_true)

private theorem move11091 : moveTest 11091 = true := by kernel_check_true
private theorem target11091 : target (flat 11091) = 1322 := of_decide_eq_true (by kernel_check_true)

private theorem move11092 : moveTest 11092 = true := by kernel_check_true
private theorem target11092 : target (flat 11092) = 1335 := of_decide_eq_true (by kernel_check_true)

private theorem move11093 : moveTest 11093 = true := by kernel_check_true
private theorem target11093 : target (flat 11093) = 1326 := of_decide_eq_true (by kernel_check_true)


theorem moves4 (a : ℕ) (lo : 11086 ≤ a) (hi : a < 11094) :
    CheckedAddress a := by
  have choice : a = 11086 ∨ a = 11087 ∨ a = 11088 ∨ a = 11089 ∨ a = 11090 ∨ a = 11091 ∨ a = 11092 ∨ a = 11093 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target11086]
    exact ⟨move11086, price1335⟩
  · unfold CheckedAddress
    rw [target11087]
    exact ⟨move11087, price1329⟩
  · unfold CheckedAddress
    rw [target11088]
    exact ⟨move11088, price1342⟩
  · unfold CheckedAddress
    rw [target11089]
    exact ⟨move11089, price1331⟩
  · unfold CheckedAddress
    rw [target11090]
    exact ⟨move11090, price1344⟩
  · unfold CheckedAddress
    rw [target11091]
    exact ⟨move11091, price1322⟩
  · unfold CheckedAddress
    rw [target11092]
    exact ⟨move11092, price1335⟩
  · unfold CheckedAddress
    rw [target11093]
    exact ⟨move11093, price1326⟩

end Levine.RankThreeLowCharts.Chart6
