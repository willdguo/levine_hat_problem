import Levine.RankThreeLowCharts.Chart155SharedShards.Input
import Levine.RankThreeLowCharts.Chart155SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart155SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart155SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart155SharedShards.Prices015
import Levine.RankThreeLowCharts.Chart155SharedShards.Prices024
import Levine.RankThreeLowCharts.Chart155SharedShards.Prices025

namespace Levine.RankThreeLowCharts.Chart155
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move39647 : moveTest 39647 = true := by kernel_check_true
private theorem target39647 : target (flat 39647) = 12476 := of_decide_eq_true (by kernel_check_true)

private theorem move39648 : moveTest 39648 = true := by kernel_check_true
private theorem target39648 : target (flat 39648) = 12489 := of_decide_eq_true (by kernel_check_true)

private theorem move39649 : moveTest 39649 = true := by kernel_check_true
private theorem target39649 : target (flat 39649) = 12489 := of_decide_eq_true (by kernel_check_true)

private theorem move39650 : moveTest 39650 = true := by kernel_check_true
private theorem target39650 : target (flat 39650) = 12500 := of_decide_eq_true (by kernel_check_true)

private theorem move39651 : moveTest 39651 = true := by kernel_check_true
private theorem target39651 : target (flat 39651) = 12518 := of_decide_eq_true (by kernel_check_true)

private theorem move39652 : moveTest 39652 = true := by kernel_check_true
private theorem target39652 : target (flat 39652) = 12495 := of_decide_eq_true (by kernel_check_true)

private theorem move39653 : moveTest 39653 = true := by kernel_check_true
private theorem target39653 : target (flat 39653) = 12520 := of_decide_eq_true (by kernel_check_true)

private theorem move39654 : moveTest 39654 = true := by kernel_check_true
private theorem target39654 : target (flat 39654) = 12518 := of_decide_eq_true (by kernel_check_true)

theorem moves9 (a : ℕ) (lo : 39647 ≤ a) (hi : a < 39655) :
    CheckedAddress a := by
  have choice : a = 39647 ∨ a = 39648 ∨ a = 39649 ∨ a = 39650 ∨ a = 39651 ∨ a = 39652 ∨ a = 39653 ∨ a = 39654 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target39647]
    exact ⟨move39647, price12476⟩
  · unfold CheckedAddress
    rw [target39648]
    exact ⟨move39648, price12489⟩
  · unfold CheckedAddress
    rw [target39649]
    exact ⟨move39649, price12489⟩
  · unfold CheckedAddress
    rw [target39650]
    exact ⟨move39650, price12500⟩
  · unfold CheckedAddress
    rw [target39651]
    exact ⟨move39651, price12518⟩
  · unfold CheckedAddress
    rw [target39652]
    exact ⟨move39652, price12495⟩
  · unfold CheckedAddress
    rw [target39653]
    exact ⟨move39653, price12520⟩
  · unfold CheckedAddress
    rw [target39654]
    exact ⟨move39654, price12518⟩

end Levine.RankThreeLowCharts.Chart155
