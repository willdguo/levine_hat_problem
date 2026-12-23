import Levine.RankThreeLowCharts.Chart1514SharedShards.Input
import Levine.RankThreeLowCharts.Chart1514SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart1514SharedShards.Prices015
import Levine.RankThreeLowCharts.Chart1514SharedShards.Prices016

namespace Levine.RankThreeLowCharts.Chart1514
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move115731 : moveTest 115731 = true := by kernel_check_true
private theorem target115731 : target (flat 115731) = 50475 := of_decide_eq_true (by kernel_check_true)

private theorem move115732 : moveTest 115732 = true := by kernel_check_true
private theorem target115732 : target (flat 115732) = 50460 := of_decide_eq_true (by kernel_check_true)

private theorem move115733 : moveTest 115733 = true := by kernel_check_true
private theorem target115733 : target (flat 115733) = 50475 := of_decide_eq_true (by kernel_check_true)

private theorem move115734 : moveTest 115734 = true := by kernel_check_true
private theorem target115734 : target (flat 115734) = 50474 := of_decide_eq_true (by kernel_check_true)

private theorem move115735 : moveTest 115735 = true := by kernel_check_true
private theorem target115735 : target (flat 115735) = 50474 := of_decide_eq_true (by kernel_check_true)

private theorem move115736 : moveTest 115736 = true := by kernel_check_true
private theorem target115736 : target (flat 115736) = 50475 := of_decide_eq_true (by kernel_check_true)

private theorem move115737 : moveTest 115737 = true := by kernel_check_true
private theorem target115737 : target (flat 115737) = 50474 := of_decide_eq_true (by kernel_check_true)

private theorem move115738 : moveTest 115738 = true := by kernel_check_true
private theorem target115738 : target (flat 115738) = 50475 := of_decide_eq_true (by kernel_check_true)

theorem moves17 (a : ℕ) (lo : 115731 ≤ a) (hi : a < 115739) :
    CheckedAddress a := by
  have choice : a = 115731 ∨ a = 115732 ∨ a = 115733 ∨ a = 115734 ∨ a = 115735 ∨ a = 115736 ∨ a = 115737 ∨ a = 115738 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target115731]
    exact ⟨move115731, price50475⟩
  · unfold CheckedAddress
    rw [target115732]
    exact ⟨move115732, price50460⟩
  · unfold CheckedAddress
    rw [target115733]
    exact ⟨move115733, price50475⟩
  · unfold CheckedAddress
    rw [target115734]
    exact ⟨move115734, price50474⟩
  · unfold CheckedAddress
    rw [target115735]
    exact ⟨move115735, price50474⟩
  · unfold CheckedAddress
    rw [target115736]
    exact ⟨move115736, price50475⟩
  · unfold CheckedAddress
    rw [target115737]
    exact ⟨move115737, price50474⟩
  · unfold CheckedAddress
    rw [target115738]
    exact ⟨move115738, price50475⟩

end Levine.RankThreeLowCharts.Chart1514
