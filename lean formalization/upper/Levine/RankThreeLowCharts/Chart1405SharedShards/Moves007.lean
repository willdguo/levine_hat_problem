import Levine.RankThreeLowCharts.Chart1405SharedShards.Input
import Levine.RankThreeLowCharts.Chart1405SharedShards.Prices024

namespace Levine.RankThreeLowCharts.Chart1405
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move114171 : moveTest 114171 = true := by kernel_check_true
private theorem target114171 : target (flat 114171) = 49802 := of_decide_eq_true (by kernel_check_true)

theorem moves7 (a : ℕ) (lo : 114171 ≤ a) (hi : a < 114172) :
    CheckedAddress a := by
  have choice : a = 114171 := by omega
  rcases choice with rfl
  · unfold CheckedAddress
    rw [target114171]
    exact ⟨move114171, price49802⟩

end Levine.RankThreeLowCharts.Chart1405
