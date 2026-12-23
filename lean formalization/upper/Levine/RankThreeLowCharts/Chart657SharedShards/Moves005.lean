import Levine.RankThreeLowCharts.Chart657SharedShards.Input
import Levine.RankThreeLowCharts.Chart657SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart657SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart657SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart657SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart657SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart657SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart657SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart657SharedShards.Prices015

namespace Levine.RankThreeLowCharts.Chart657
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move89633 : moveTest 89633 = true := by kernel_check_true
private theorem target89633 : target (flat 89633) = 36689 := of_decide_eq_true (by kernel_check_true)

private theorem move89634 : moveTest 89634 = true := by kernel_check_true
private theorem target89634 : target (flat 89634) = 36672 := of_decide_eq_true (by kernel_check_true)

private theorem move89635 : moveTest 89635 = true := by kernel_check_true
private theorem target89635 : target (flat 89635) = 36683 := of_decide_eq_true (by kernel_check_true)

private theorem move89636 : moveTest 89636 = true := by kernel_check_true
private theorem target89636 : target (flat 89636) = 36679 := of_decide_eq_true (by kernel_check_true)

private theorem move89637 : moveTest 89637 = true := by kernel_check_true
private theorem target89637 : target (flat 89637) = 36690 := of_decide_eq_true (by kernel_check_true)

private theorem move89638 : moveTest 89638 = true := by kernel_check_true
private theorem target89638 : target (flat 89638) = 36664 := of_decide_eq_true (by kernel_check_true)

private theorem move89639 : moveTest 89639 = true := by kernel_check_true
private theorem target89639 : target (flat 89639) = 36675 := of_decide_eq_true (by kernel_check_true)

private theorem move89640 : moveTest 89640 = true := by kernel_check_true
private theorem target89640 : target (flat 89640) = 36667 := of_decide_eq_true (by kernel_check_true)

theorem moves5 (a : ℕ) (lo : 89633 ≤ a) (hi : a < 89641) :
    CheckedAddress a := by
  have choice : a = 89633 ∨ a = 89634 ∨ a = 89635 ∨ a = 89636 ∨ a = 89637 ∨ a = 89638 ∨ a = 89639 ∨ a = 89640 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target89633]
    exact ⟨move89633, price36689⟩
  · unfold CheckedAddress
    rw [target89634]
    exact ⟨move89634, price36672⟩
  · unfold CheckedAddress
    rw [target89635]
    exact ⟨move89635, price36683⟩
  · unfold CheckedAddress
    rw [target89636]
    exact ⟨move89636, price36679⟩
  · unfold CheckedAddress
    rw [target89637]
    exact ⟨move89637, price36690⟩
  · unfold CheckedAddress
    rw [target89638]
    exact ⟨move89638, price36664⟩
  · unfold CheckedAddress
    rw [target89639]
    exact ⟨move89639, price36675⟩
  · unfold CheckedAddress
    rw [target89640]
    exact ⟨move89640, price36667⟩

end Levine.RankThreeLowCharts.Chart657
