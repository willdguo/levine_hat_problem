import Levine.RankThreeLowCharts.Chart521SharedShards.Input
import Levine.RankThreeLowCharts.Chart521SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart521SharedShards.Prices023
import Levine.RankThreeLowCharts.Chart521SharedShards.Prices025

namespace Levine.RankThreeLowCharts.Chart521
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move82408 : moveTest 82408 = true := by kernel_check_true
private theorem target82408 : target (flat 82408) = 31639 := of_decide_eq_true (by kernel_check_true)

private theorem move82409 : moveTest 82409 = true := by kernel_check_true
private theorem target82409 : target (flat 82409) = 31635 := of_decide_eq_true (by kernel_check_true)

private theorem move82410 : moveTest 82410 = true := by kernel_check_true
private theorem target82410 : target (flat 82410) = 31611 := of_decide_eq_true (by kernel_check_true)

theorem moves6 (a : ℕ) (lo : 82408 ≤ a) (hi : a < 82411) :
    CheckedAddress a := by
  have choice : a = 82408 ∨ a = 82409 ∨ a = 82410 := by omega
  rcases choice with rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target82408]
    exact ⟨move82408, price31639⟩
  · unfold CheckedAddress
    rw [target82409]
    exact ⟨move82409, price31635⟩
  · unfold CheckedAddress
    rw [target82410]
    exact ⟨move82410, price31611⟩

end Levine.RankThreeLowCharts.Chart521
