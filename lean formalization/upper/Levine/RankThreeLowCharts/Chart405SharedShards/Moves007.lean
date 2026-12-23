import Levine.RankThreeLowCharts.Chart405SharedShards.Input
import Levine.RankThreeLowCharts.Chart405SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart405SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart405SharedShards.Prices006

namespace Levine.RankThreeLowCharts.Chart405
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move67290 : moveTest 67290 = true := by kernel_check_true
private theorem target67290 : target (flat 67290) = 23771 := of_decide_eq_true (by kernel_check_true)

private theorem move67291 : moveTest 67291 = true := by kernel_check_true
private theorem target67291 : target (flat 67291) = 23742 := of_decide_eq_true (by kernel_check_true)

private theorem move67292 : moveTest 67292 = true := by kernel_check_true
private theorem target67292 : target (flat 67292) = 23770 := of_decide_eq_true (by kernel_check_true)

private theorem move67293 : moveTest 67293 = true := by kernel_check_true
private theorem target67293 : target (flat 67293) = 23777 := of_decide_eq_true (by kernel_check_true)

theorem moves7 (a : ℕ) (lo : 67290 ≤ a) (hi : a < 67294) :
    CheckedAddress a := by
  have choice : a = 67290 ∨ a = 67291 ∨ a = 67292 ∨ a = 67293 := by omega
  rcases choice with rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target67290]
    exact ⟨move67290, price23771⟩
  · unfold CheckedAddress
    rw [target67291]
    exact ⟨move67291, price23742⟩
  · unfold CheckedAddress
    rw [target67292]
    exact ⟨move67292, price23770⟩
  · unfold CheckedAddress
    rw [target67293]
    exact ⟨move67293, price23777⟩

end Levine.RankThreeLowCharts.Chart405
