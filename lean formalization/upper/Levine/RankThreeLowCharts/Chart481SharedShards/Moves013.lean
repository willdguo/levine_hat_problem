import Levine.RankThreeLowCharts.Chart481SharedShards.Input
import Levine.RankThreeLowCharts.Chart481SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart481SharedShards.Prices012

namespace Levine.RankThreeLowCharts.Chart481
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move77289 : moveTest 77289 = true := by kernel_check_true
private theorem target77289 : target (flat 77289) = 29439 := of_decide_eq_true (by kernel_check_true)

private theorem move77290 : moveTest 77290 = true := by kernel_check_true
private theorem target77290 : target (flat 77290) = 29447 := of_decide_eq_true (by kernel_check_true)

theorem moves13 (a : ℕ) (lo : 77289 ≤ a) (hi : a < 77291) :
    CheckedAddress a := by
  have choice : a = 77289 ∨ a = 77290 := by omega
  rcases choice with rfl | rfl
  · unfold CheckedAddress
    rw [target77289]
    exact ⟨move77289, price29439⟩
  · unfold CheckedAddress
    rw [target77290]
    exact ⟨move77290, price29447⟩

end Levine.RankThreeLowCharts.Chart481
