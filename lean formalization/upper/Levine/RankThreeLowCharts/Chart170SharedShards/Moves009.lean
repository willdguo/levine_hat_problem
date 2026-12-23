import Levine.RankThreeLowCharts.Chart170SharedShards.Input
import Levine.RankThreeLowCharts.Chart170SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart170SharedShards.Prices006

namespace Levine.RankThreeLowCharts.Chart170
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move40681 : moveTest 40681 = true := by kernel_check_true
private theorem target40681 : target (flat 40681) = 13402 := of_decide_eq_true (by kernel_check_true)

private theorem move40682 : moveTest 40682 = true := by kernel_check_true
private theorem target40682 : target (flat 40682) = 13396 := of_decide_eq_true (by kernel_check_true)

theorem moves9 (a : ℕ) (lo : 40681 ≤ a) (hi : a < 40683) :
    CheckedAddress a := by
  have choice : a = 40681 ∨ a = 40682 := by omega
  rcases choice with rfl | rfl
  · unfold CheckedAddress
    rw [target40681]
    exact ⟨move40681, price13402⟩
  · unfold CheckedAddress
    rw [target40682]
    exact ⟨move40682, price13396⟩

end Levine.RankThreeLowCharts.Chart170
