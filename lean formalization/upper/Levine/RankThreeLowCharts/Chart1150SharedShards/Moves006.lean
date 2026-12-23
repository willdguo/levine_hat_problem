import Levine.RankThreeLowCharts.Chart1150SharedShards.Input
import Levine.RankThreeLowCharts.Chart1150SharedShards.Prices011

namespace Levine.RankThreeLowCharts.Chart1150
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move109942 : moveTest 109942 = true := by kernel_check_true
private theorem target109942 : target (flat 109942) = 46363 := of_decide_eq_true (by kernel_check_true)

theorem moves6 (a : ℕ) (lo : 109942 ≤ a) (hi : a < 109943) :
    CheckedAddress a := by
  have choice : a = 109942 := by omega
  rcases choice with rfl
  · unfold CheckedAddress
    rw [target109942]
    exact ⟨move109942, price46363⟩

end Levine.RankThreeLowCharts.Chart1150
