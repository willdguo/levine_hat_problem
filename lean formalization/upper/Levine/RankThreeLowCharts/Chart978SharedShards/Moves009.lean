import Levine.RankThreeLowCharts.Chart978SharedShards.Input
import Levine.RankThreeLowCharts.Chart978SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart978SharedShards.Prices020

namespace Levine.RankThreeLowCharts.Chart978
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move102566 : moveTest 102566 = true := by kernel_check_true
private theorem target102566 : target (flat 102566) = 44296 := of_decide_eq_true (by kernel_check_true)

private theorem move102567 : moveTest 102567 = true := by kernel_check_true
private theorem target102567 : target (flat 102567) = 44258 := of_decide_eq_true (by kernel_check_true)

theorem moves9 (a : ℕ) (lo : 102566 ≤ a) (hi : a < 102568) :
    CheckedAddress a := by
  have choice : a = 102566 ∨ a = 102567 := by omega
  rcases choice with rfl | rfl
  · unfold CheckedAddress
    rw [target102566]
    exact ⟨move102566, price44296⟩
  · unfold CheckedAddress
    rw [target102567]
    exact ⟨move102567, price44258⟩

end Levine.RankThreeLowCharts.Chart978
