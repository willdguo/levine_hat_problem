import Levine.RankThreeLowCharts.Chart1514SharedShards.Input
import Levine.RankThreeLowCharts.Chart1514SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart1514SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart1514SharedShards.Prices009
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

private theorem move115667 : moveTest 115667 = true := by kernel_check_true
private theorem target115667 : target (flat 115667) = 50453 := of_decide_eq_true (by kernel_check_true)

private theorem move115668 : moveTest 115668 = true := by kernel_check_true
private theorem target115668 : target (flat 115668) = 50454 := of_decide_eq_true (by kernel_check_true)

private theorem move115669 : moveTest 115669 = true := by kernel_check_true
private theorem target115669 : target (flat 115669) = 50472 := of_decide_eq_true (by kernel_check_true)

private theorem move115670 : moveTest 115670 = true := by kernel_check_true
private theorem target115670 : target (flat 115670) = 50469 := of_decide_eq_true (by kernel_check_true)

private theorem move115671 : moveTest 115671 = true := by kernel_check_true
private theorem target115671 : target (flat 115671) = 50468 := of_decide_eq_true (by kernel_check_true)

private theorem move115672 : moveTest 115672 = true := by kernel_check_true
private theorem target115672 : target (flat 115672) = 50464 := of_decide_eq_true (by kernel_check_true)

private theorem move115673 : moveTest 115673 = true := by kernel_check_true
private theorem target115673 : target (flat 115673) = 50461 := of_decide_eq_true (by kernel_check_true)

private theorem move115674 : moveTest 115674 = true := by kernel_check_true
private theorem target115674 : target (flat 115674) = 50455 := of_decide_eq_true (by kernel_check_true)

theorem moves9 (a : ℕ) (lo : 115667 ≤ a) (hi : a < 115675) :
    CheckedAddress a := by
  have choice : a = 115667 ∨ a = 115668 ∨ a = 115669 ∨ a = 115670 ∨ a = 115671 ∨ a = 115672 ∨ a = 115673 ∨ a = 115674 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target115667]
    exact ⟨move115667, price50453⟩
  · unfold CheckedAddress
    rw [target115668]
    exact ⟨move115668, price50454⟩
  · unfold CheckedAddress
    rw [target115669]
    exact ⟨move115669, price50472⟩
  · unfold CheckedAddress
    rw [target115670]
    exact ⟨move115670, price50469⟩
  · unfold CheckedAddress
    rw [target115671]
    exact ⟨move115671, price50468⟩
  · unfold CheckedAddress
    rw [target115672]
    exact ⟨move115672, price50464⟩
  · unfold CheckedAddress
    rw [target115673]
    exact ⟨move115673, price50461⟩
  · unfold CheckedAddress
    rw [target115674]
    exact ⟨move115674, price50455⟩

end Levine.RankThreeLowCharts.Chart1514
