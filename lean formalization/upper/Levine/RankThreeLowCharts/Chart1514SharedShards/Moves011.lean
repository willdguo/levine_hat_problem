import Levine.RankThreeLowCharts.Chart1514SharedShards.Input
import Levine.RankThreeLowCharts.Chart1514SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart1514SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart1514SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart1514SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart1514SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart1514SharedShards.Prices015

namespace Levine.RankThreeLowCharts.Chart1514
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move115683 : moveTest 115683 = true := by kernel_check_true
private theorem target115683 : target (flat 115683) = 50454 := of_decide_eq_true (by kernel_check_true)

private theorem move115684 : moveTest 115684 = true := by kernel_check_true
private theorem target115684 : target (flat 115684) = 50469 := of_decide_eq_true (by kernel_check_true)

private theorem move115685 : moveTest 115685 = true := by kernel_check_true
private theorem target115685 : target (flat 115685) = 50473 := of_decide_eq_true (by kernel_check_true)

private theorem move115686 : moveTest 115686 = true := by kernel_check_true
private theorem target115686 : target (flat 115686) = 50467 := of_decide_eq_true (by kernel_check_true)

private theorem move115687 : moveTest 115687 = true := by kernel_check_true
private theorem target115687 : target (flat 115687) = 50467 := of_decide_eq_true (by kernel_check_true)

private theorem move115688 : moveTest 115688 = true := by kernel_check_true
private theorem target115688 : target (flat 115688) = 50467 := of_decide_eq_true (by kernel_check_true)

private theorem move115689 : moveTest 115689 = true := by kernel_check_true
private theorem target115689 : target (flat 115689) = 50463 := of_decide_eq_true (by kernel_check_true)

private theorem move115690 : moveTest 115690 = true := by kernel_check_true
private theorem target115690 : target (flat 115690) = 50471 := of_decide_eq_true (by kernel_check_true)

theorem moves11 (a : ℕ) (lo : 115683 ≤ a) (hi : a < 115691) :
    CheckedAddress a := by
  have choice : a = 115683 ∨ a = 115684 ∨ a = 115685 ∨ a = 115686 ∨ a = 115687 ∨ a = 115688 ∨ a = 115689 ∨ a = 115690 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target115683]
    exact ⟨move115683, price50454⟩
  · unfold CheckedAddress
    rw [target115684]
    exact ⟨move115684, price50469⟩
  · unfold CheckedAddress
    rw [target115685]
    exact ⟨move115685, price50473⟩
  · unfold CheckedAddress
    rw [target115686]
    exact ⟨move115686, price50467⟩
  · unfold CheckedAddress
    rw [target115687]
    exact ⟨move115687, price50467⟩
  · unfold CheckedAddress
    rw [target115688]
    exact ⟨move115688, price50467⟩
  · unfold CheckedAddress
    rw [target115689]
    exact ⟨move115689, price50463⟩
  · unfold CheckedAddress
    rw [target115690]
    exact ⟨move115690, price50471⟩

end Levine.RankThreeLowCharts.Chart1514
