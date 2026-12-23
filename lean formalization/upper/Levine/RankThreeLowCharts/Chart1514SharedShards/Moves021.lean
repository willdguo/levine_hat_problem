import Levine.RankThreeLowCharts.Chart1514SharedShards.Input
import Levine.RankThreeLowCharts.Chart1514SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart1514SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart1514SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart1514SharedShards.Prices016
import Levine.RankThreeLowCharts.Chart1514SharedShards.Prices017

namespace Levine.RankThreeLowCharts.Chart1514
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move115763 : moveTest 115763 = true := by kernel_check_true
private theorem target115763 : target (flat 115763) = 50467 := of_decide_eq_true (by kernel_check_true)

private theorem move115764 : moveTest 115764 = true := by kernel_check_true
private theorem target115764 : target (flat 115764) = 50467 := of_decide_eq_true (by kernel_check_true)

private theorem move115765 : moveTest 115765 = true := by kernel_check_true
private theorem target115765 : target (flat 115765) = 50463 := of_decide_eq_true (by kernel_check_true)

private theorem move115766 : moveTest 115766 = true := by kernel_check_true
private theorem target115766 : target (flat 115766) = 50471 := of_decide_eq_true (by kernel_check_true)

private theorem move115767 : moveTest 115767 = true := by kernel_check_true
private theorem target115767 : target (flat 115767) = 50476 := of_decide_eq_true (by kernel_check_true)

private theorem move115768 : moveTest 115768 = true := by kernel_check_true
private theorem target115768 : target (flat 115768) = 50477 := of_decide_eq_true (by kernel_check_true)

private theorem move115769 : moveTest 115769 = true := by kernel_check_true
private theorem target115769 : target (flat 115769) = 50467 := of_decide_eq_true (by kernel_check_true)

private theorem move115770 : moveTest 115770 = true := by kernel_check_true
private theorem target115770 : target (flat 115770) = 50463 := of_decide_eq_true (by kernel_check_true)

theorem moves21 (a : ℕ) (lo : 115763 ≤ a) (hi : a < 115771) :
    CheckedAddress a := by
  have choice : a = 115763 ∨ a = 115764 ∨ a = 115765 ∨ a = 115766 ∨ a = 115767 ∨ a = 115768 ∨ a = 115769 ∨ a = 115770 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target115763]
    exact ⟨move115763, price50467⟩
  · unfold CheckedAddress
    rw [target115764]
    exact ⟨move115764, price50467⟩
  · unfold CheckedAddress
    rw [target115765]
    exact ⟨move115765, price50463⟩
  · unfold CheckedAddress
    rw [target115766]
    exact ⟨move115766, price50471⟩
  · unfold CheckedAddress
    rw [target115767]
    exact ⟨move115767, price50476⟩
  · unfold CheckedAddress
    rw [target115768]
    exact ⟨move115768, price50477⟩
  · unfold CheckedAddress
    rw [target115769]
    exact ⟨move115769, price50467⟩
  · unfold CheckedAddress
    rw [target115770]
    exact ⟨move115770, price50463⟩

end Levine.RankThreeLowCharts.Chart1514
