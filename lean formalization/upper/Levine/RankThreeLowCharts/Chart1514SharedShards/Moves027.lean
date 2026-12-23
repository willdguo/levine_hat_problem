import Levine.RankThreeLowCharts.Chart1514SharedShards.Input
import Levine.RankThreeLowCharts.Chart1514SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart1514SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart1514SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart1514SharedShards.Prices018
import Levine.RankThreeLowCharts.Chart1514SharedShards.Prices019

namespace Levine.RankThreeLowCharts.Chart1514
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move115811 : moveTest 115811 = true := by kernel_check_true
private theorem target115811 : target (flat 115811) = 50481 := of_decide_eq_true (by kernel_check_true)

private theorem move115812 : moveTest 115812 = true := by kernel_check_true
private theorem target115812 : target (flat 115812) = 50481 := of_decide_eq_true (by kernel_check_true)

private theorem move115813 : moveTest 115813 = true := by kernel_check_true
private theorem target115813 : target (flat 115813) = 50469 := of_decide_eq_true (by kernel_check_true)

private theorem move115814 : moveTest 115814 = true := by kernel_check_true
private theorem target115814 : target (flat 115814) = 50464 := of_decide_eq_true (by kernel_check_true)

private theorem move115815 : moveTest 115815 = true := by kernel_check_true
private theorem target115815 : target (flat 115815) = 50472 := of_decide_eq_true (by kernel_check_true)

private theorem move115816 : moveTest 115816 = true := by kernel_check_true
private theorem target115816 : target (flat 115816) = 50479 := of_decide_eq_true (by kernel_check_true)

private theorem move115817 : moveTest 115817 = true := by kernel_check_true
private theorem target115817 : target (flat 115817) = 50472 := of_decide_eq_true (by kernel_check_true)

private theorem move115818 : moveTest 115818 = true := by kernel_check_true
private theorem target115818 : target (flat 115818) = 50464 := of_decide_eq_true (by kernel_check_true)

theorem moves27 (a : ℕ) (lo : 115811 ≤ a) (hi : a < 115819) :
    CheckedAddress a := by
  have choice : a = 115811 ∨ a = 115812 ∨ a = 115813 ∨ a = 115814 ∨ a = 115815 ∨ a = 115816 ∨ a = 115817 ∨ a = 115818 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target115811]
    exact ⟨move115811, price50481⟩
  · unfold CheckedAddress
    rw [target115812]
    exact ⟨move115812, price50481⟩
  · unfold CheckedAddress
    rw [target115813]
    exact ⟨move115813, price50469⟩
  · unfold CheckedAddress
    rw [target115814]
    exact ⟨move115814, price50464⟩
  · unfold CheckedAddress
    rw [target115815]
    exact ⟨move115815, price50472⟩
  · unfold CheckedAddress
    rw [target115816]
    exact ⟨move115816, price50479⟩
  · unfold CheckedAddress
    rw [target115817]
    exact ⟨move115817, price50472⟩
  · unfold CheckedAddress
    rw [target115818]
    exact ⟨move115818, price50464⟩

end Levine.RankThreeLowCharts.Chart1514
