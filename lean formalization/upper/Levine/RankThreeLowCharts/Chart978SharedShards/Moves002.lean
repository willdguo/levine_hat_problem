import Levine.RankThreeLowCharts.Chart978SharedShards.Input
import Levine.RankThreeLowCharts.Chart978SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart978SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart978SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart978SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart978SharedShards.Prices015
import Levine.RankThreeLowCharts.Chart978SharedShards.Prices018
import Levine.RankThreeLowCharts.Chart978SharedShards.Prices021

namespace Levine.RankThreeLowCharts.Chart978
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move102510 : moveTest 102510 = true := by kernel_check_true
private theorem target102510 : target (flat 102510) = 44286 := of_decide_eq_true (by kernel_check_true)

private theorem move102511 : moveTest 102511 = true := by kernel_check_true
private theorem target102511 : target (flat 102511) = 44286 := of_decide_eq_true (by kernel_check_true)

private theorem move102512 : moveTest 102512 = true := by kernel_check_true
private theorem target102512 : target (flat 102512) = 44292 := of_decide_eq_true (by kernel_check_true)

private theorem move102513 : moveTest 102513 = true := by kernel_check_true
private theorem target102513 : target (flat 102513) = 44268 := of_decide_eq_true (by kernel_check_true)

private theorem move102514 : moveTest 102514 = true := by kernel_check_true
private theorem target102514 : target (flat 102514) = 44298 := of_decide_eq_true (by kernel_check_true)

private theorem move102515 : moveTest 102515 = true := by kernel_check_true
private theorem target102515 : target (flat 102515) = 44260 := of_decide_eq_true (by kernel_check_true)

private theorem move102516 : moveTest 102516 = true := by kernel_check_true
private theorem target102516 : target (flat 102516) = 44283 := of_decide_eq_true (by kernel_check_true)

private theorem move102517 : moveTest 102517 = true := by kernel_check_true
private theorem target102517 : target (flat 102517) = 44271 := of_decide_eq_true (by kernel_check_true)

theorem moves2 (a : ℕ) (lo : 102510 ≤ a) (hi : a < 102518) :
    CheckedAddress a := by
  have choice : a = 102510 ∨ a = 102511 ∨ a = 102512 ∨ a = 102513 ∨ a = 102514 ∨ a = 102515 ∨ a = 102516 ∨ a = 102517 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target102510]
    exact ⟨move102510, price44286⟩
  · unfold CheckedAddress
    rw [target102511]
    exact ⟨move102511, price44286⟩
  · unfold CheckedAddress
    rw [target102512]
    exact ⟨move102512, price44292⟩
  · unfold CheckedAddress
    rw [target102513]
    exact ⟨move102513, price44268⟩
  · unfold CheckedAddress
    rw [target102514]
    exact ⟨move102514, price44298⟩
  · unfold CheckedAddress
    rw [target102515]
    exact ⟨move102515, price44260⟩
  · unfold CheckedAddress
    rw [target102516]
    exact ⟨move102516, price44283⟩
  · unfold CheckedAddress
    rw [target102517]
    exact ⟨move102517, price44271⟩

end Levine.RankThreeLowCharts.Chart978
