import Levine.RankThreeLowCharts.Chart6SharedShards.Input
import Levine.RankThreeLowCharts.Chart6SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart6SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart6SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart6SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart6SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart6SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart6SharedShards.Prices011

namespace Levine.RankThreeLowCharts.Chart6
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move11110 : moveTest 11110 = true := by kernel_check_true
private theorem target11110 : target (flat 11110) = 1343 := of_decide_eq_true (by kernel_check_true)

private theorem move11111 : moveTest 11111 = true := by kernel_check_true
private theorem target11111 : target (flat 11111) = 1323 := of_decide_eq_true (by kernel_check_true)

private theorem move11112 : moveTest 11112 = true := by kernel_check_true
private theorem target11112 : target (flat 11112) = 1336 := of_decide_eq_true (by kernel_check_true)

private theorem move11113 : moveTest 11113 = true := by kernel_check_true
private theorem target11113 : target (flat 11113) = 1320 := of_decide_eq_true (by kernel_check_true)

private theorem move11114 : moveTest 11114 = true := by kernel_check_true
private theorem target11114 : target (flat 11114) = 1325 := of_decide_eq_true (by kernel_check_true)

private theorem move11115 : moveTest 11115 = true := by kernel_check_true
private theorem target11115 : target (flat 11115) = 1338 := of_decide_eq_true (by kernel_check_true)

private theorem move11116 : moveTest 11116 = true := by kernel_check_true
private theorem target11116 : target (flat 11116) = 1326 := of_decide_eq_true (by kernel_check_true)

private theorem move11117 : moveTest 11117 = true := by kernel_check_true
private theorem target11117 : target (flat 11117) = 1339 := of_decide_eq_true (by kernel_check_true)


theorem moves7 (a : ℕ) (lo : 11110 ≤ a) (hi : a < 11118) :
    CheckedAddress a := by
  have choice : a = 11110 ∨ a = 11111 ∨ a = 11112 ∨ a = 11113 ∨ a = 11114 ∨ a = 11115 ∨ a = 11116 ∨ a = 11117 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target11110]
    exact ⟨move11110, price1343⟩
  · unfold CheckedAddress
    rw [target11111]
    exact ⟨move11111, price1323⟩
  · unfold CheckedAddress
    rw [target11112]
    exact ⟨move11112, price1336⟩
  · unfold CheckedAddress
    rw [target11113]
    exact ⟨move11113, price1320⟩
  · unfold CheckedAddress
    rw [target11114]
    exact ⟨move11114, price1325⟩
  · unfold CheckedAddress
    rw [target11115]
    exact ⟨move11115, price1338⟩
  · unfold CheckedAddress
    rw [target11116]
    exact ⟨move11116, price1326⟩
  · unfold CheckedAddress
    rw [target11117]
    exact ⟨move11117, price1339⟩

end Levine.RankThreeLowCharts.Chart6
