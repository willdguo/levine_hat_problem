import Levine.RankThreeLowCharts.Chart647SharedShards.Input
import Levine.RankThreeLowCharts.Chart647SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart647SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart647SharedShards.Prices009

namespace Levine.RankThreeLowCharts.Chart647
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move89125 : moveTest 89125 = true := by kernel_check_true
private theorem target89125 : target (flat 89125) = 36361 := of_decide_eq_true (by kernel_check_true)

private theorem move89126 : moveTest 89126 = true := by kernel_check_true
private theorem target89126 : target (flat 89126) = 36332 := of_decide_eq_true (by kernel_check_true)

private theorem move89127 : moveTest 89127 = true := by kernel_check_true
private theorem target89127 : target (flat 89127) = 36318 := of_decide_eq_true (by kernel_check_true)

theorem moves8 (a : ℕ) (lo : 89125 ≤ a) (hi : a < 89128) :
    CheckedAddress a := by
  have choice : a = 89125 ∨ a = 89126 ∨ a = 89127 := by omega
  rcases choice with rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target89125]
    exact ⟨move89125, price36361⟩
  · unfold CheckedAddress
    rw [target89126]
    exact ⟨move89126, price36332⟩
  · unfold CheckedAddress
    rw [target89127]
    exact ⟨move89127, price36318⟩

end Levine.RankThreeLowCharts.Chart647
