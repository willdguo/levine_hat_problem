import Levine.RankThreeLowCharts.Chart6SharedShards.Input
import Levine.RankThreeLowCharts.Chart6SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart6SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart6SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart6SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart6SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart6SharedShards.Prices012

namespace Levine.RankThreeLowCharts.Chart6
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move11238 : moveTest 11238 = true := by kernel_check_true
private theorem target11238 : target (flat 11238) = 1331 := of_decide_eq_true (by kernel_check_true)

private theorem move11239 : moveTest 11239 = true := by kernel_check_true
private theorem target11239 : target (flat 11239) = 1344 := of_decide_eq_true (by kernel_check_true)

private theorem move11240 : moveTest 11240 = true := by kernel_check_true
private theorem target11240 : target (flat 11240) = 1322 := of_decide_eq_true (by kernel_check_true)

private theorem move11241 : moveTest 11241 = true := by kernel_check_true
private theorem target11241 : target (flat 11241) = 1335 := of_decide_eq_true (by kernel_check_true)

private theorem move11242 : moveTest 11242 = true := by kernel_check_true
private theorem target11242 : target (flat 11242) = 1331 := of_decide_eq_true (by kernel_check_true)

private theorem move11243 : moveTest 11243 = true := by kernel_check_true
private theorem target11243 : target (flat 11243) = 1344 := of_decide_eq_true (by kernel_check_true)

private theorem move11244 : moveTest 11244 = true := by kernel_check_true
private theorem target11244 : target (flat 11244) = 1328 := of_decide_eq_true (by kernel_check_true)

private theorem move11245 : moveTest 11245 = true := by kernel_check_true
private theorem target11245 : target (flat 11245) = 1341 := of_decide_eq_true (by kernel_check_true)


theorem moves23 (a : ℕ) (lo : 11238 ≤ a) (hi : a < 11246) :
    CheckedAddress a := by
  have choice : a = 11238 ∨ a = 11239 ∨ a = 11240 ∨ a = 11241 ∨ a = 11242 ∨ a = 11243 ∨ a = 11244 ∨ a = 11245 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target11238]
    exact ⟨move11238, price1331⟩
  · unfold CheckedAddress
    rw [target11239]
    exact ⟨move11239, price1344⟩
  · unfold CheckedAddress
    rw [target11240]
    exact ⟨move11240, price1322⟩
  · unfold CheckedAddress
    rw [target11241]
    exact ⟨move11241, price1335⟩
  · unfold CheckedAddress
    rw [target11242]
    exact ⟨move11242, price1331⟩
  · unfold CheckedAddress
    rw [target11243]
    exact ⟨move11243, price1344⟩
  · unfold CheckedAddress
    rw [target11244]
    exact ⟨move11244, price1328⟩
  · unfold CheckedAddress
    rw [target11245]
    exact ⟨move11245, price1341⟩

end Levine.RankThreeLowCharts.Chart6
