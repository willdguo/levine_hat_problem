import Levine.RankThreeLowCharts.Chart1514SharedShards.Input
import Levine.RankThreeLowCharts.Chart1514SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart1514SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart1514SharedShards.Prices014

namespace Levine.RankThreeLowCharts.Chart1514
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move115755 : moveTest 115755 = true := by kernel_check_true
private theorem target115755 : target (flat 115755) = 50463 := of_decide_eq_true (by kernel_check_true)

private theorem move115756 : moveTest 115756 = true := by kernel_check_true
private theorem target115756 : target (flat 115756) = 50467 := of_decide_eq_true (by kernel_check_true)

private theorem move115757 : moveTest 115757 = true := by kernel_check_true
private theorem target115757 : target (flat 115757) = 50471 := of_decide_eq_true (by kernel_check_true)

private theorem move115758 : moveTest 115758 = true := by kernel_check_true
private theorem target115758 : target (flat 115758) = 50463 := of_decide_eq_true (by kernel_check_true)

private theorem move115759 : moveTest 115759 = true := by kernel_check_true
private theorem target115759 : target (flat 115759) = 50467 := of_decide_eq_true (by kernel_check_true)

private theorem move115760 : moveTest 115760 = true := by kernel_check_true
private theorem target115760 : target (flat 115760) = 50467 := of_decide_eq_true (by kernel_check_true)

private theorem move115761 : moveTest 115761 = true := by kernel_check_true
private theorem target115761 : target (flat 115761) = 50467 := of_decide_eq_true (by kernel_check_true)

private theorem move115762 : moveTest 115762 = true := by kernel_check_true
private theorem target115762 : target (flat 115762) = 50467 := of_decide_eq_true (by kernel_check_true)

theorem moves20 (a : ℕ) (lo : 115755 ≤ a) (hi : a < 115763) :
    CheckedAddress a := by
  have choice : a = 115755 ∨ a = 115756 ∨ a = 115757 ∨ a = 115758 ∨ a = 115759 ∨ a = 115760 ∨ a = 115761 ∨ a = 115762 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target115755]
    exact ⟨move115755, price50463⟩
  · unfold CheckedAddress
    rw [target115756]
    exact ⟨move115756, price50467⟩
  · unfold CheckedAddress
    rw [target115757]
    exact ⟨move115757, price50471⟩
  · unfold CheckedAddress
    rw [target115758]
    exact ⟨move115758, price50463⟩
  · unfold CheckedAddress
    rw [target115759]
    exact ⟨move115759, price50467⟩
  · unfold CheckedAddress
    rw [target115760]
    exact ⟨move115760, price50467⟩
  · unfold CheckedAddress
    rw [target115761]
    exact ⟨move115761, price50467⟩
  · unfold CheckedAddress
    rw [target115762]
    exact ⟨move115762, price50467⟩

end Levine.RankThreeLowCharts.Chart1514
