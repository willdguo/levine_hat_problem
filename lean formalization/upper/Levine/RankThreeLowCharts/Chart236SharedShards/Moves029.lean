import Levine.RankThreeLowCharts.Chart236SharedShards.Input
import Levine.RankThreeLowCharts.Chart236SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart236SharedShards.Prices009

namespace Levine.RankThreeLowCharts.Chart236
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move48390 : moveTest 48390 = true := by kernel_check_true
private theorem target48390 : target (flat 48390) = 16921 := of_decide_eq_true (by kernel_check_true)

private theorem move48391 : moveTest 48391 = true := by kernel_check_true
private theorem target48391 : target (flat 48391) = 16912 := of_decide_eq_true (by kernel_check_true)

theorem moves29 (a : ℕ) (lo : 48390 ≤ a) (hi : a < 48392) :
    CheckedAddress a := by
  have choice : a = 48390 ∨ a = 48391 := by omega
  rcases choice with rfl | rfl
  · unfold CheckedAddress
    rw [target48390]
    exact ⟨move48390, price16921⟩
  · unfold CheckedAddress
    rw [target48391]
    exact ⟨move48391, price16912⟩

end Levine.RankThreeLowCharts.Chart236
