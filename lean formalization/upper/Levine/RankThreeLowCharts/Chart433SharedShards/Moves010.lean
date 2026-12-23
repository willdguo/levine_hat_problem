import Levine.RankThreeLowCharts.Chart433SharedShards.Input
import Levine.RankThreeLowCharts.Chart433SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart433SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart433SharedShards.Prices019
import Levine.RankThreeLowCharts.Chart433SharedShards.Prices021

namespace Levine.RankThreeLowCharts.Chart433
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move69022 : moveTest 69022 = true := by kernel_check_true
private theorem target69022 : target (flat 69022) = 24342 := of_decide_eq_true (by kernel_check_true)

private theorem move69023 : moveTest 69023 = true := by kernel_check_true
private theorem target69023 : target (flat 69023) = 24324 := of_decide_eq_true (by kernel_check_true)

private theorem move69024 : moveTest 69024 = true := by kernel_check_true
private theorem target69024 : target (flat 69024) = 24345 := of_decide_eq_true (by kernel_check_true)

private theorem move69025 : moveTest 69025 = true := by kernel_check_true
private theorem target69025 : target (flat 69025) = 24329 := of_decide_eq_true (by kernel_check_true)

theorem moves10 (a : ℕ) (lo : 69022 ≤ a) (hi : a < 69026) :
    CheckedAddress a := by
  have choice : a = 69022 ∨ a = 69023 ∨ a = 69024 ∨ a = 69025 := by omega
  rcases choice with rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target69022]
    exact ⟨move69022, price24342⟩
  · unfold CheckedAddress
    rw [target69023]
    exact ⟨move69023, price24324⟩
  · unfold CheckedAddress
    rw [target69024]
    exact ⟨move69024, price24345⟩
  · unfold CheckedAddress
    rw [target69025]
    exact ⟨move69025, price24329⟩

end Levine.RankThreeLowCharts.Chart433
