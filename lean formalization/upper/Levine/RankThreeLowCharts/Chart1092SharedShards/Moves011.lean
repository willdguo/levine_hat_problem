import Levine.RankThreeLowCharts.Chart1092SharedShards.Input
import Levine.RankThreeLowCharts.Chart1092SharedShards.Prices004

namespace Levine.RankThreeLowCharts.Chart1092
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move109085 : moveTest 109085 = true := by kernel_check_true
private theorem target109085 : target (flat 109085) = 45798 := of_decide_eq_true (by kernel_check_true)

private theorem move109086 : moveTest 109086 = true := by kernel_check_true
private theorem target109086 : target (flat 109086) = 45797 := of_decide_eq_true (by kernel_check_true)

theorem moves11 (a : ℕ) (lo : 109085 ≤ a) (hi : a < 109087) :
    CheckedAddress a := by
  have choice : a = 109085 ∨ a = 109086 := by omega
  rcases choice with rfl | rfl
  · unfold CheckedAddress
    rw [target109085]
    exact ⟨move109085, price45798⟩
  · unfold CheckedAddress
    rw [target109086]
    exact ⟨move109086, price45797⟩

end Levine.RankThreeLowCharts.Chart1092
