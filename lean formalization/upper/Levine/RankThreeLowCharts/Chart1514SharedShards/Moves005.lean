import Levine.RankThreeLowCharts.Chart1514SharedShards.Input
import Levine.RankThreeLowCharts.Chart1514SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart1514SharedShards.Prices015
import Levine.RankThreeLowCharts.Chart1514SharedShards.Prices018
import Levine.RankThreeLowCharts.Chart1514SharedShards.Prices019

namespace Levine.RankThreeLowCharts.Chart1514
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move115635 : moveTest 115635 = true := by kernel_check_true
private theorem target115635 : target (flat 115635) = 50481 := of_decide_eq_true (by kernel_check_true)

private theorem move115636 : moveTest 115636 = true := by kernel_check_true
private theorem target115636 : target (flat 115636) = 50465 := of_decide_eq_true (by kernel_check_true)

private theorem move115637 : moveTest 115637 = true := by kernel_check_true
private theorem target115637 : target (flat 115637) = 50473 := of_decide_eq_true (by kernel_check_true)

private theorem move115638 : moveTest 115638 = true := by kernel_check_true
private theorem target115638 : target (flat 115638) = 50479 := of_decide_eq_true (by kernel_check_true)

private theorem move115639 : moveTest 115639 = true := by kernel_check_true
private theorem target115639 : target (flat 115639) = 50473 := of_decide_eq_true (by kernel_check_true)

private theorem move115640 : moveTest 115640 = true := by kernel_check_true
private theorem target115640 : target (flat 115640) = 50465 := of_decide_eq_true (by kernel_check_true)

private theorem move115641 : moveTest 115641 = true := by kernel_check_true
private theorem target115641 : target (flat 115641) = 50473 := of_decide_eq_true (by kernel_check_true)

private theorem move115642 : moveTest 115642 = true := by kernel_check_true
private theorem target115642 : target (flat 115642) = 50479 := of_decide_eq_true (by kernel_check_true)

theorem moves5 (a : ℕ) (lo : 115635 ≤ a) (hi : a < 115643) :
    CheckedAddress a := by
  have choice : a = 115635 ∨ a = 115636 ∨ a = 115637 ∨ a = 115638 ∨ a = 115639 ∨ a = 115640 ∨ a = 115641 ∨ a = 115642 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target115635]
    exact ⟨move115635, price50481⟩
  · unfold CheckedAddress
    rw [target115636]
    exact ⟨move115636, price50465⟩
  · unfold CheckedAddress
    rw [target115637]
    exact ⟨move115637, price50473⟩
  · unfold CheckedAddress
    rw [target115638]
    exact ⟨move115638, price50479⟩
  · unfold CheckedAddress
    rw [target115639]
    exact ⟨move115639, price50473⟩
  · unfold CheckedAddress
    rw [target115640]
    exact ⟨move115640, price50465⟩
  · unfold CheckedAddress
    rw [target115641]
    exact ⟨move115641, price50473⟩
  · unfold CheckedAddress
    rw [target115642]
    exact ⟨move115642, price50479⟩

end Levine.RankThreeLowCharts.Chart1514
