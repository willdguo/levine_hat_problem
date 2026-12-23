import Levine.RankThreeLowCharts.Chart978SharedShards.Input
import Levine.RankThreeLowCharts.Chart978SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart978SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart978SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart978SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart978SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart978SharedShards.Prices024
import Levine.RankThreeLowCharts.Chart978SharedShards.Prices025

namespace Levine.RankThreeLowCharts.Chart978
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move102542 : moveTest 102542 = true := by kernel_check_true
private theorem target102542 : target (flat 102542) = 44304 := of_decide_eq_true (by kernel_check_true)

private theorem move102543 : moveTest 102543 = true := by kernel_check_true
private theorem target102543 : target (flat 102543) = 44285 := of_decide_eq_true (by kernel_check_true)

private theorem move102544 : moveTest 102544 = true := by kernel_check_true
private theorem target102544 : target (flat 102544) = 44281 := of_decide_eq_true (by kernel_check_true)

private theorem move102545 : moveTest 102545 = true := by kernel_check_true
private theorem target102545 : target (flat 102545) = 44276 := of_decide_eq_true (by kernel_check_true)

private theorem move102546 : moveTest 102546 = true := by kernel_check_true
private theorem target102546 : target (flat 102546) = 44274 := of_decide_eq_true (by kernel_check_true)

private theorem move102547 : moveTest 102547 = true := by kernel_check_true
private theorem target102547 : target (flat 102547) = 44306 := of_decide_eq_true (by kernel_check_true)

private theorem move102548 : moveTest 102548 = true := by kernel_check_true
private theorem target102548 : target (flat 102548) = 44279 := of_decide_eq_true (by kernel_check_true)

private theorem move102549 : moveTest 102549 = true := by kernel_check_true
private theorem target102549 : target (flat 102549) = 44277 := of_decide_eq_true (by kernel_check_true)

theorem moves6 (a : ℕ) (lo : 102542 ≤ a) (hi : a < 102550) :
    CheckedAddress a := by
  have choice : a = 102542 ∨ a = 102543 ∨ a = 102544 ∨ a = 102545 ∨ a = 102546 ∨ a = 102547 ∨ a = 102548 ∨ a = 102549 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target102542]
    exact ⟨move102542, price44304⟩
  · unfold CheckedAddress
    rw [target102543]
    exact ⟨move102543, price44285⟩
  · unfold CheckedAddress
    rw [target102544]
    exact ⟨move102544, price44281⟩
  · unfold CheckedAddress
    rw [target102545]
    exact ⟨move102545, price44276⟩
  · unfold CheckedAddress
    rw [target102546]
    exact ⟨move102546, price44274⟩
  · unfold CheckedAddress
    rw [target102547]
    exact ⟨move102547, price44306⟩
  · unfold CheckedAddress
    rw [target102548]
    exact ⟨move102548, price44279⟩
  · unfold CheckedAddress
    rw [target102549]
    exact ⟨move102549, price44277⟩

end Levine.RankThreeLowCharts.Chart978
