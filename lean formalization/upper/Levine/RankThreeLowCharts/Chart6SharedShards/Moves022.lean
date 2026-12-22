import Levine.RankThreeLowCharts.Chart6SharedShards.Input
import Levine.RankThreeLowCharts.Chart6SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart6SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart6SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart6SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart6SharedShards.Prices012

namespace Levine.RankThreeLowCharts.Chart6
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move11230 : moveTest 11230 = true := by kernel_check_true
private theorem target11230 : target (flat 11230) = 1329 := of_decide_eq_true (by kernel_check_true)

private theorem move11231 : moveTest 11231 = true := by kernel_check_true
private theorem target11231 : target (flat 11231) = 1342 := of_decide_eq_true (by kernel_check_true)

private theorem move11232 : moveTest 11232 = true := by kernel_check_true
private theorem target11232 : target (flat 11232) = 1329 := of_decide_eq_true (by kernel_check_true)

private theorem move11233 : moveTest 11233 = true := by kernel_check_true
private theorem target11233 : target (flat 11233) = 1342 := of_decide_eq_true (by kernel_check_true)

private theorem move11234 : moveTest 11234 = true := by kernel_check_true
private theorem target11234 : target (flat 11234) = 1332 := of_decide_eq_true (by kernel_check_true)

private theorem move11235 : moveTest 11235 = true := by kernel_check_true
private theorem target11235 : target (flat 11235) = 1345 := of_decide_eq_true (by kernel_check_true)

private theorem move11236 : moveTest 11236 = true := by kernel_check_true
private theorem target11236 : target (flat 11236) = 1328 := of_decide_eq_true (by kernel_check_true)

private theorem move11237 : moveTest 11237 = true := by kernel_check_true
private theorem target11237 : target (flat 11237) = 1341 := of_decide_eq_true (by kernel_check_true)


theorem moves22 (a : ℕ) (lo : 11230 ≤ a) (hi : a < 11238) :
    CheckedAddress a := by
  have choice : a = 11230 ∨ a = 11231 ∨ a = 11232 ∨ a = 11233 ∨ a = 11234 ∨ a = 11235 ∨ a = 11236 ∨ a = 11237 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target11230]
    exact ⟨move11230, price1329⟩
  · unfold CheckedAddress
    rw [target11231]
    exact ⟨move11231, price1342⟩
  · unfold CheckedAddress
    rw [target11232]
    exact ⟨move11232, price1329⟩
  · unfold CheckedAddress
    rw [target11233]
    exact ⟨move11233, price1342⟩
  · unfold CheckedAddress
    rw [target11234]
    exact ⟨move11234, price1332⟩
  · unfold CheckedAddress
    rw [target11235]
    exact ⟨move11235, price1345⟩
  · unfold CheckedAddress
    rw [target11236]
    exact ⟨move11236, price1328⟩
  · unfold CheckedAddress
    rw [target11237]
    exact ⟨move11237, price1341⟩

end Levine.RankThreeLowCharts.Chart6
