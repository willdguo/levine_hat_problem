import Levine.RankThreeLowCharts.Chart1514SharedShards.Input
import Levine.RankThreeLowCharts.Chart1514SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart1514SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart1514SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart1514SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart1514SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart1514SharedShards.Prices018

namespace Levine.RankThreeLowCharts.Chart1514
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move115819 : moveTest 115819 = true := by kernel_check_true
private theorem target115819 : target (flat 115819) = 50472 := of_decide_eq_true (by kernel_check_true)

private theorem move115820 : moveTest 115820 = true := by kernel_check_true
private theorem target115820 : target (flat 115820) = 50479 := of_decide_eq_true (by kernel_check_true)

private theorem move115821 : moveTest 115821 = true := by kernel_check_true
private theorem target115821 : target (flat 115821) = 50469 := of_decide_eq_true (by kernel_check_true)

private theorem move115822 : moveTest 115822 = true := by kernel_check_true
private theorem target115822 : target (flat 115822) = 50468 := of_decide_eq_true (by kernel_check_true)

private theorem move115823 : moveTest 115823 = true := by kernel_check_true
private theorem target115823 : target (flat 115823) = 50451 := of_decide_eq_true (by kernel_check_true)

private theorem move115824 : moveTest 115824 = true := by kernel_check_true
private theorem target115824 : target (flat 115824) = 50451 := of_decide_eq_true (by kernel_check_true)

private theorem move115825 : moveTest 115825 = true := by kernel_check_true
private theorem target115825 : target (flat 115825) = 50444 := of_decide_eq_true (by kernel_check_true)

private theorem move115826 : moveTest 115826 = true := by kernel_check_true
private theorem target115826 : target (flat 115826) = 50451 := of_decide_eq_true (by kernel_check_true)

theorem moves28 (a : ℕ) (lo : 115819 ≤ a) (hi : a < 115827) :
    CheckedAddress a := by
  have choice : a = 115819 ∨ a = 115820 ∨ a = 115821 ∨ a = 115822 ∨ a = 115823 ∨ a = 115824 ∨ a = 115825 ∨ a = 115826 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target115819]
    exact ⟨move115819, price50472⟩
  · unfold CheckedAddress
    rw [target115820]
    exact ⟨move115820, price50479⟩
  · unfold CheckedAddress
    rw [target115821]
    exact ⟨move115821, price50469⟩
  · unfold CheckedAddress
    rw [target115822]
    exact ⟨move115822, price50468⟩
  · unfold CheckedAddress
    rw [target115823]
    exact ⟨move115823, price50451⟩
  · unfold CheckedAddress
    rw [target115824]
    exact ⟨move115824, price50451⟩
  · unfold CheckedAddress
    rw [target115825]
    exact ⟨move115825, price50444⟩
  · unfold CheckedAddress
    rw [target115826]
    exact ⟨move115826, price50451⟩

end Levine.RankThreeLowCharts.Chart1514
