import Levine.RankThreeLowCharts.Chart657SharedShards.Input
import Levine.RankThreeLowCharts.Chart657SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart657SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart657SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart657SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart657SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart657SharedShards.Prices015

namespace Levine.RankThreeLowCharts.Chart657
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move89665 : moveTest 89665 = true := by kernel_check_true
private theorem target89665 : target (flat 89665) = 36683 := of_decide_eq_true (by kernel_check_true)

private theorem move89666 : moveTest 89666 = true := by kernel_check_true
private theorem target89666 : target (flat 89666) = 36690 := of_decide_eq_true (by kernel_check_true)

private theorem move89667 : moveTest 89667 = true := by kernel_check_true
private theorem target89667 : target (flat 89667) = 36664 := of_decide_eq_true (by kernel_check_true)

private theorem move89668 : moveTest 89668 = true := by kernel_check_true
private theorem target89668 : target (flat 89668) = 36671 := of_decide_eq_true (by kernel_check_true)

private theorem move89669 : moveTest 89669 = true := by kernel_check_true
private theorem target89669 : target (flat 89669) = 36689 := of_decide_eq_true (by kernel_check_true)

private theorem move89670 : moveTest 89670 = true := by kernel_check_true
private theorem target89670 : target (flat 89670) = 36672 := of_decide_eq_true (by kernel_check_true)

theorem moves9 (a : ℕ) (lo : 89665 ≤ a) (hi : a < 89671) :
    CheckedAddress a := by
  have choice : a = 89665 ∨ a = 89666 ∨ a = 89667 ∨ a = 89668 ∨ a = 89669 ∨ a = 89670 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target89665]
    exact ⟨move89665, price36683⟩
  · unfold CheckedAddress
    rw [target89666]
    exact ⟨move89666, price36690⟩
  · unfold CheckedAddress
    rw [target89667]
    exact ⟨move89667, price36664⟩
  · unfold CheckedAddress
    rw [target89668]
    exact ⟨move89668, price36671⟩
  · unfold CheckedAddress
    rw [target89669]
    exact ⟨move89669, price36689⟩
  · unfold CheckedAddress
    rw [target89670]
    exact ⟨move89670, price36672⟩

end Levine.RankThreeLowCharts.Chart657
