import Levine.RankThreeLowCharts.Chart894SharedShards.Input
import Levine.RankThreeLowCharts.Chart894SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart894SharedShards.Prices010

namespace Levine.RankThreeLowCharts.Chart894
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move100589 : moveTest 100589 = true := by kernel_check_true
private theorem target100589 : target (flat 100589) = 43178 := of_decide_eq_true (by kernel_check_true)

private theorem move100590 : moveTest 100590 = true := by kernel_check_true
private theorem target100590 : target (flat 100590) = 43173 := of_decide_eq_true (by kernel_check_true)

theorem moves4 (a : ℕ) (lo : 100589 ≤ a) (hi : a < 100591) :
    CheckedAddress a := by
  have choice : a = 100589 ∨ a = 100590 := by omega
  rcases choice with rfl | rfl
  · unfold CheckedAddress
    rw [target100589]
    exact ⟨move100589, price43178⟩
  · unfold CheckedAddress
    rw [target100590]
    exact ⟨move100590, price43173⟩

end Levine.RankThreeLowCharts.Chart894
