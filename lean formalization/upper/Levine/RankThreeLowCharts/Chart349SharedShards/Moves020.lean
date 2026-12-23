import Levine.RankThreeLowCharts.Chart349SharedShards.Input
import Levine.RankThreeLowCharts.Chart349SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart349SharedShards.Prices016
import Levine.RankThreeLowCharts.Chart349SharedShards.Prices017

namespace Levine.RankThreeLowCharts.Chart349
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move62374 : moveTest 62374 = true := by kernel_check_true
private theorem target62374 : target (flat 62374) = 21104 := of_decide_eq_true (by kernel_check_true)

private theorem move62375 : moveTest 62375 = true := by kernel_check_true
private theorem target62375 : target (flat 62375) = 21118 := of_decide_eq_true (by kernel_check_true)

private theorem move62376 : moveTest 62376 = true := by kernel_check_true
private theorem target62376 : target (flat 62376) = 21116 := of_decide_eq_true (by kernel_check_true)

private theorem move62377 : moveTest 62377 = true := by kernel_check_true
private theorem target62377 : target (flat 62377) = 21116 := of_decide_eq_true (by kernel_check_true)

theorem moves20 (a : ℕ) (lo : 62374 ≤ a) (hi : a < 62378) :
    CheckedAddress a := by
  have choice : a = 62374 ∨ a = 62375 ∨ a = 62376 ∨ a = 62377 := by omega
  rcases choice with rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target62374]
    exact ⟨move62374, price21104⟩
  · unfold CheckedAddress
    rw [target62375]
    exact ⟨move62375, price21118⟩
  · unfold CheckedAddress
    rw [target62376]
    exact ⟨move62376, price21116⟩
  · unfold CheckedAddress
    rw [target62377]
    exact ⟨move62377, price21116⟩

end Levine.RankThreeLowCharts.Chart349
