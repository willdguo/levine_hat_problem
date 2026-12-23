import Levine.RankThreeLowCharts.Chart1514SharedShards.Input
import Levine.RankThreeLowCharts.Chart1514SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart1514SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart1514SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart1514SharedShards.Prices019

namespace Levine.RankThreeLowCharts.Chart1514
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move115627 : moveTest 115627 = true := by kernel_check_true
private theorem target115627 : target (flat 115627) = 50462 := of_decide_eq_true (by kernel_check_true)

private theorem move115628 : moveTest 115628 = true := by kernel_check_true
private theorem target115628 : target (flat 115628) = 50466 := of_decide_eq_true (by kernel_check_true)

private theorem move115629 : moveTest 115629 = true := by kernel_check_true
private theorem target115629 : target (flat 115629) = 50470 := of_decide_eq_true (by kernel_check_true)

private theorem move115630 : moveTest 115630 = true := by kernel_check_true
private theorem target115630 : target (flat 115630) = 50462 := of_decide_eq_true (by kernel_check_true)

private theorem move115631 : moveTest 115631 = true := by kernel_check_true
private theorem target115631 : target (flat 115631) = 50466 := of_decide_eq_true (by kernel_check_true)

private theorem move115632 : moveTest 115632 = true := by kernel_check_true
private theorem target115632 : target (flat 115632) = 50466 := of_decide_eq_true (by kernel_check_true)

private theorem move115633 : moveTest 115633 = true := by kernel_check_true
private theorem target115633 : target (flat 115633) = 50466 := of_decide_eq_true (by kernel_check_true)

private theorem move115634 : moveTest 115634 = true := by kernel_check_true
private theorem target115634 : target (flat 115634) = 50481 := of_decide_eq_true (by kernel_check_true)

theorem moves4 (a : ℕ) (lo : 115627 ≤ a) (hi : a < 115635) :
    CheckedAddress a := by
  have choice : a = 115627 ∨ a = 115628 ∨ a = 115629 ∨ a = 115630 ∨ a = 115631 ∨ a = 115632 ∨ a = 115633 ∨ a = 115634 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target115627]
    exact ⟨move115627, price50462⟩
  · unfold CheckedAddress
    rw [target115628]
    exact ⟨move115628, price50466⟩
  · unfold CheckedAddress
    rw [target115629]
    exact ⟨move115629, price50470⟩
  · unfold CheckedAddress
    rw [target115630]
    exact ⟨move115630, price50462⟩
  · unfold CheckedAddress
    rw [target115631]
    exact ⟨move115631, price50466⟩
  · unfold CheckedAddress
    rw [target115632]
    exact ⟨move115632, price50466⟩
  · unfold CheckedAddress
    rw [target115633]
    exact ⟨move115633, price50466⟩
  · unfold CheckedAddress
    rw [target115634]
    exact ⟨move115634, price50481⟩

end Levine.RankThreeLowCharts.Chart1514
