import Levine.RankThreeLowCharts.Chart462SharedShards.Input
import Levine.RankThreeLowCharts.Chart462SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart462SharedShards.Prices010

namespace Levine.RankThreeLowCharts.Chart462
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move74291 : moveTest 74291 = true := by kernel_check_true
private theorem target74291 : target (flat 74291) = 27725 := of_decide_eq_true (by kernel_check_true)

private theorem move74292 : moveTest 74292 = true := by kernel_check_true
private theorem target74292 : target (flat 74292) = 27720 := of_decide_eq_true (by kernel_check_true)

theorem moves15 (a : ℕ) (lo : 74291 ≤ a) (hi : a < 74293) :
    CheckedAddress a := by
  have choice : a = 74291 ∨ a = 74292 := by omega
  rcases choice with rfl | rfl
  · unfold CheckedAddress
    rw [target74291]
    exact ⟨move74291, price27725⟩
  · unfold CheckedAddress
    rw [target74292]
    exact ⟨move74292, price27720⟩

end Levine.RankThreeLowCharts.Chart462
