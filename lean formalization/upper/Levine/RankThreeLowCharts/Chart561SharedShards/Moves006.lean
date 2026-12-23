import Levine.RankThreeLowCharts.Chart561SharedShards.Input
import Levine.RankThreeLowCharts.Chart561SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart561SharedShards.Prices018
import Levine.RankThreeLowCharts.Chart561SharedShards.Prices019

namespace Levine.RankThreeLowCharts.Chart561
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move84194 : moveTest 84194 = true := by kernel_check_true
private theorem target84194 : target (flat 84194) = 33271 := of_decide_eq_true (by kernel_check_true)

private theorem move84195 : moveTest 84195 = true := by kernel_check_true
private theorem target84195 : target (flat 84195) = 33251 := of_decide_eq_true (by kernel_check_true)

private theorem move84196 : moveTest 84196 = true := by kernel_check_true
private theorem target84196 : target (flat 84196) = 33272 := of_decide_eq_true (by kernel_check_true)

theorem moves6 (a : ℕ) (lo : 84194 ≤ a) (hi : a < 84197) :
    CheckedAddress a := by
  have choice : a = 84194 ∨ a = 84195 ∨ a = 84196 := by omega
  rcases choice with rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target84194]
    exact ⟨move84194, price33271⟩
  · unfold CheckedAddress
    rw [target84195]
    exact ⟨move84195, price33251⟩
  · unfold CheckedAddress
    rw [target84196]
    exact ⟨move84196, price33272⟩

end Levine.RankThreeLowCharts.Chart561
