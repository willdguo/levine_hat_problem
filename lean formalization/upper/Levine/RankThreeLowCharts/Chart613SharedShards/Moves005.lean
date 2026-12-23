import Levine.RankThreeLowCharts.Chart613SharedShards.Input
import Levine.RankThreeLowCharts.Chart613SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart613SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart613SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart613SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart613SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart613SharedShards.Prices015

namespace Levine.RankThreeLowCharts.Chart613
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move86426 : moveTest 86426 = true := by kernel_check_true
private theorem target86426 : target (flat 86426) = 35060 := of_decide_eq_true (by kernel_check_true)

private theorem move86427 : moveTest 86427 = true := by kernel_check_true
private theorem target86427 : target (flat 86427) = 35065 := of_decide_eq_true (by kernel_check_true)

private theorem move86428 : moveTest 86428 = true := by kernel_check_true
private theorem target86428 : target (flat 86428) = 35069 := of_decide_eq_true (by kernel_check_true)

private theorem move86429 : moveTest 86429 = true := by kernel_check_true
private theorem target86429 : target (flat 86429) = 35050 := of_decide_eq_true (by kernel_check_true)

private theorem move86430 : moveTest 86430 = true := by kernel_check_true
private theorem target86430 : target (flat 86430) = 35062 := of_decide_eq_true (by kernel_check_true)

private theorem move86431 : moveTest 86431 = true := by kernel_check_true
private theorem target86431 : target (flat 86431) = 35061 := of_decide_eq_true (by kernel_check_true)

private theorem move86432 : moveTest 86432 = true := by kernel_check_true
private theorem target86432 : target (flat 86432) = 35070 := of_decide_eq_true (by kernel_check_true)

private theorem move86433 : moveTest 86433 = true := by kernel_check_true
private theorem target86433 : target (flat 86433) = 35051 := of_decide_eq_true (by kernel_check_true)

theorem moves5 (a : ℕ) (lo : 86426 ≤ a) (hi : a < 86434) :
    CheckedAddress a := by
  have choice : a = 86426 ∨ a = 86427 ∨ a = 86428 ∨ a = 86429 ∨ a = 86430 ∨ a = 86431 ∨ a = 86432 ∨ a = 86433 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target86426]
    exact ⟨move86426, price35060⟩
  · unfold CheckedAddress
    rw [target86427]
    exact ⟨move86427, price35065⟩
  · unfold CheckedAddress
    rw [target86428]
    exact ⟨move86428, price35069⟩
  · unfold CheckedAddress
    rw [target86429]
    exact ⟨move86429, price35050⟩
  · unfold CheckedAddress
    rw [target86430]
    exact ⟨move86430, price35062⟩
  · unfold CheckedAddress
    rw [target86431]
    exact ⟨move86431, price35061⟩
  · unfold CheckedAddress
    rw [target86432]
    exact ⟨move86432, price35070⟩
  · unfold CheckedAddress
    rw [target86433]
    exact ⟨move86433, price35051⟩

end Levine.RankThreeLowCharts.Chart613
