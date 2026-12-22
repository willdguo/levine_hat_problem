import Levine.RankThreeLowCharts.Chart6SharedShards.Input
import Levine.RankThreeLowCharts.Chart6SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart6SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart6SharedShards.Prices005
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

private theorem move11126 : moveTest 11126 = true := by kernel_check_true
private theorem target11126 : target (flat 11126) = 1329 := of_decide_eq_true (by kernel_check_true)

private theorem move11127 : moveTest 11127 = true := by kernel_check_true
private theorem target11127 : target (flat 11127) = 1342 := of_decide_eq_true (by kernel_check_true)

private theorem move11128 : moveTest 11128 = true := by kernel_check_true
private theorem target11128 : target (flat 11128) = 1331 := of_decide_eq_true (by kernel_check_true)

private theorem move11129 : moveTest 11129 = true := by kernel_check_true
private theorem target11129 : target (flat 11129) = 1344 := of_decide_eq_true (by kernel_check_true)

private theorem move11130 : moveTest 11130 = true := by kernel_check_true
private theorem target11130 : target (flat 11130) = 1328 := of_decide_eq_true (by kernel_check_true)

private theorem move11131 : moveTest 11131 = true := by kernel_check_true
private theorem target11131 : target (flat 11131) = 1341 := of_decide_eq_true (by kernel_check_true)

private theorem move11132 : moveTest 11132 = true := by kernel_check_true
private theorem target11132 : target (flat 11132) = 1322 := of_decide_eq_true (by kernel_check_true)

private theorem move11133 : moveTest 11133 = true := by kernel_check_true
private theorem target11133 : target (flat 11133) = 1335 := of_decide_eq_true (by kernel_check_true)


theorem moves9 (a : ℕ) (lo : 11126 ≤ a) (hi : a < 11134) :
    CheckedAddress a := by
  have choice : a = 11126 ∨ a = 11127 ∨ a = 11128 ∨ a = 11129 ∨ a = 11130 ∨ a = 11131 ∨ a = 11132 ∨ a = 11133 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target11126]
    exact ⟨move11126, price1329⟩
  · unfold CheckedAddress
    rw [target11127]
    exact ⟨move11127, price1342⟩
  · unfold CheckedAddress
    rw [target11128]
    exact ⟨move11128, price1331⟩
  · unfold CheckedAddress
    rw [target11129]
    exact ⟨move11129, price1344⟩
  · unfold CheckedAddress
    rw [target11130]
    exact ⟨move11130, price1328⟩
  · unfold CheckedAddress
    rw [target11131]
    exact ⟨move11131, price1341⟩
  · unfold CheckedAddress
    rw [target11132]
    exact ⟨move11132, price1322⟩
  · unfold CheckedAddress
    rw [target11133]
    exact ⟨move11133, price1335⟩

end Levine.RankThreeLowCharts.Chart6
