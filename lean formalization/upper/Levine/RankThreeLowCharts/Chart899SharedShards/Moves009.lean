import Levine.RankThreeLowCharts.Chart899SharedShards.Input
import Levine.RankThreeLowCharts.Chart899SharedShards.Prices011

namespace Levine.RankThreeLowCharts.Chart899
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move101287 : moveTest 101287 = true := by kernel_check_true
private theorem target101287 : target (flat 101287) = 43601 := of_decide_eq_true (by kernel_check_true)

theorem moves9 (a : ℕ) (lo : 101287 ≤ a) (hi : a < 101288) :
    CheckedAddress a := by
  have choice : a = 101287 := by omega
  rcases choice with rfl
  · unfold CheckedAddress
    rw [target101287]
    exact ⟨move101287, price43601⟩

end Levine.RankThreeLowCharts.Chart899
