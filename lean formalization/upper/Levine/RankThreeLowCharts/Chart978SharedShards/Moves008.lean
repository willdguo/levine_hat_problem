import Levine.RankThreeLowCharts.Chart978SharedShards.Input
import Levine.RankThreeLowCharts.Chart978SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart978SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart978SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart978SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart978SharedShards.Prices015
import Levine.RankThreeLowCharts.Chart978SharedShards.Prices016
import Levine.RankThreeLowCharts.Chart978SharedShards.Prices019
import Levine.RankThreeLowCharts.Chart978SharedShards.Prices024

namespace Levine.RankThreeLowCharts.Chart978
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move102558 : moveTest 102558 = true := by kernel_check_true
private theorem target102558 : target (flat 102558) = 44294 := of_decide_eq_true (by kernel_check_true)

private theorem move102559 : moveTest 102559 = true := by kernel_check_true
private theorem target102559 : target (flat 102559) = 44305 := of_decide_eq_true (by kernel_check_true)

private theorem move102560 : moveTest 102560 = true := by kernel_check_true
private theorem target102560 : target (flat 102560) = 44287 := of_decide_eq_true (by kernel_check_true)

private theorem move102561 : moveTest 102561 = true := by kernel_check_true
private theorem target102561 : target (flat 102561) = 44272 := of_decide_eq_true (by kernel_check_true)

private theorem move102562 : moveTest 102562 = true := by kernel_check_true
private theorem target102562 : target (flat 102562) = 44256 := of_decide_eq_true (by kernel_check_true)

private theorem move102563 : moveTest 102563 = true := by kernel_check_true
private theorem target102563 : target (flat 102563) = 44282 := of_decide_eq_true (by kernel_check_true)

private theorem move102564 : moveTest 102564 = true := by kernel_check_true
private theorem target102564 : target (flat 102564) = 44289 := of_decide_eq_true (by kernel_check_true)

private theorem move102565 : moveTest 102565 = true := by kernel_check_true
private theorem target102565 : target (flat 102565) = 44266 := of_decide_eq_true (by kernel_check_true)

theorem moves8 (a : ℕ) (lo : 102558 ≤ a) (hi : a < 102566) :
    CheckedAddress a := by
  have choice : a = 102558 ∨ a = 102559 ∨ a = 102560 ∨ a = 102561 ∨ a = 102562 ∨ a = 102563 ∨ a = 102564 ∨ a = 102565 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target102558]
    exact ⟨move102558, price44294⟩
  · unfold CheckedAddress
    rw [target102559]
    exact ⟨move102559, price44305⟩
  · unfold CheckedAddress
    rw [target102560]
    exact ⟨move102560, price44287⟩
  · unfold CheckedAddress
    rw [target102561]
    exact ⟨move102561, price44272⟩
  · unfold CheckedAddress
    rw [target102562]
    exact ⟨move102562, price44256⟩
  · unfold CheckedAddress
    rw [target102563]
    exact ⟨move102563, price44282⟩
  · unfold CheckedAddress
    rw [target102564]
    exact ⟨move102564, price44289⟩
  · unfold CheckedAddress
    rw [target102565]
    exact ⟨move102565, price44266⟩

end Levine.RankThreeLowCharts.Chart978
