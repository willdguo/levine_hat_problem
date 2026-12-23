import Levine.RankThreeLowCharts.Chart285SharedShards.Input
import Levine.RankThreeLowCharts.Chart285SharedShards.Prices016

namespace Levine.RankThreeLowCharts.Chart285
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move57471 : moveTest 57471 = true := by kernel_check_true
private theorem target57471 : target (flat 57471) = 19019 := of_decide_eq_true (by kernel_check_true)

private theorem move57472 : moveTest 57472 = true := by kernel_check_true
private theorem target57472 : target (flat 57472) = 19019 := of_decide_eq_true (by kernel_check_true)

theorem moves18 (a : ℕ) (lo : 57471 ≤ a) (hi : a < 57473) :
    CheckedAddress a := by
  have choice : a = 57471 ∨ a = 57472 := by omega
  rcases choice with rfl | rfl
  · unfold CheckedAddress
    rw [target57471]
    exact ⟨move57471, price19019⟩
  · unfold CheckedAddress
    rw [target57472]
    exact ⟨move57472, price19019⟩

end Levine.RankThreeLowCharts.Chart285
