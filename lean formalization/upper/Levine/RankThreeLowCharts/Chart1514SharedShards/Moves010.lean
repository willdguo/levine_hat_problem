import Levine.RankThreeLowCharts.Chart1514SharedShards.Input
import Levine.RankThreeLowCharts.Chart1514SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart1514SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart1514SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart1514SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart1514SharedShards.Prices014

namespace Levine.RankThreeLowCharts.Chart1514
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move115675 : moveTest 115675 = true := by kernel_check_true
private theorem target115675 : target (flat 115675) = 50453 := of_decide_eq_true (by kernel_check_true)

private theorem move115676 : moveTest 115676 = true := by kernel_check_true
private theorem target115676 : target (flat 115676) = 50454 := of_decide_eq_true (by kernel_check_true)

private theorem move115677 : moveTest 115677 = true := by kernel_check_true
private theorem target115677 : target (flat 115677) = 50472 := of_decide_eq_true (by kernel_check_true)

private theorem move115678 : moveTest 115678 = true := by kernel_check_true
private theorem target115678 : target (flat 115678) = 50464 := of_decide_eq_true (by kernel_check_true)

private theorem move115679 : moveTest 115679 = true := by kernel_check_true
private theorem target115679 : target (flat 115679) = 50468 := of_decide_eq_true (by kernel_check_true)

private theorem move115680 : moveTest 115680 = true := by kernel_check_true
private theorem target115680 : target (flat 115680) = 50469 := of_decide_eq_true (by kernel_check_true)

private theorem move115681 : moveTest 115681 = true := by kernel_check_true
private theorem target115681 : target (flat 115681) = 50454 := of_decide_eq_true (by kernel_check_true)

private theorem move115682 : moveTest 115682 = true := by kernel_check_true
private theorem target115682 : target (flat 115682) = 50469 := of_decide_eq_true (by kernel_check_true)

theorem moves10 (a : ℕ) (lo : 115675 ≤ a) (hi : a < 115683) :
    CheckedAddress a := by
  have choice : a = 115675 ∨ a = 115676 ∨ a = 115677 ∨ a = 115678 ∨ a = 115679 ∨ a = 115680 ∨ a = 115681 ∨ a = 115682 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target115675]
    exact ⟨move115675, price50453⟩
  · unfold CheckedAddress
    rw [target115676]
    exact ⟨move115676, price50454⟩
  · unfold CheckedAddress
    rw [target115677]
    exact ⟨move115677, price50472⟩
  · unfold CheckedAddress
    rw [target115678]
    exact ⟨move115678, price50464⟩
  · unfold CheckedAddress
    rw [target115679]
    exact ⟨move115679, price50468⟩
  · unfold CheckedAddress
    rw [target115680]
    exact ⟨move115680, price50469⟩
  · unfold CheckedAddress
    rw [target115681]
    exact ⟨move115681, price50454⟩
  · unfold CheckedAddress
    rw [target115682]
    exact ⟨move115682, price50469⟩

end Levine.RankThreeLowCharts.Chart1514
