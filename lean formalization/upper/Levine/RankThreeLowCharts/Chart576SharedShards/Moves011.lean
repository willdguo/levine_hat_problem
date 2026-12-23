import Levine.RankThreeLowCharts.Chart576SharedShards.Input
import Levine.RankThreeLowCharts.Chart576SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart576SharedShards.Prices009

namespace Levine.RankThreeLowCharts.Chart576
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move85779 : moveTest 85779 = true := by kernel_check_true
private theorem target85779 : target (flat 85779) = 34479 := of_decide_eq_true (by kernel_check_true)

private theorem move85780 : moveTest 85780 = true := by kernel_check_true
private theorem target85780 : target (flat 85780) = 34524 := of_decide_eq_true (by kernel_check_true)

theorem moves11 (a : ℕ) (lo : 85779 ≤ a) (hi : a < 85781) :
    CheckedAddress a := by
  have choice : a = 85779 ∨ a = 85780 := by omega
  rcases choice with rfl | rfl
  · unfold CheckedAddress
    rw [target85779]
    exact ⟨move85779, price34479⟩
  · unfold CheckedAddress
    rw [target85780]
    exact ⟨move85780, price34524⟩

end Levine.RankThreeLowCharts.Chart576
