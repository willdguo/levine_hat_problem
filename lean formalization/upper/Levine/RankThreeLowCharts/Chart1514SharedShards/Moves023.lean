import Levine.RankThreeLowCharts.Chart1514SharedShards.Input
import Levine.RankThreeLowCharts.Chart1514SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart1514SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart1514SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart1514SharedShards.Prices017

namespace Levine.RankThreeLowCharts.Chart1514
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move115779 : moveTest 115779 = true := by kernel_check_true
private theorem target115779 : target (flat 115779) = 50466 := of_decide_eq_true (by kernel_check_true)

private theorem move115780 : moveTest 115780 = true := by kernel_check_true
private theorem target115780 : target (flat 115780) = 50462 := of_decide_eq_true (by kernel_check_true)

private theorem move115781 : moveTest 115781 = true := by kernel_check_true
private theorem target115781 : target (flat 115781) = 50470 := of_decide_eq_true (by kernel_check_true)

private theorem move115782 : moveTest 115782 = true := by kernel_check_true
private theorem target115782 : target (flat 115782) = 50478 := of_decide_eq_true (by kernel_check_true)

private theorem move115783 : moveTest 115783 = true := by kernel_check_true
private theorem target115783 : target (flat 115783) = 50466 := of_decide_eq_true (by kernel_check_true)

private theorem move115784 : moveTest 115784 = true := by kernel_check_true
private theorem target115784 : target (flat 115784) = 50462 := of_decide_eq_true (by kernel_check_true)

private theorem move115785 : moveTest 115785 = true := by kernel_check_true
private theorem target115785 : target (flat 115785) = 50470 := of_decide_eq_true (by kernel_check_true)

private theorem move115786 : moveTest 115786 = true := by kernel_check_true
private theorem target115786 : target (flat 115786) = 50478 := of_decide_eq_true (by kernel_check_true)

theorem moves23 (a : ℕ) (lo : 115779 ≤ a) (hi : a < 115787) :
    CheckedAddress a := by
  have choice : a = 115779 ∨ a = 115780 ∨ a = 115781 ∨ a = 115782 ∨ a = 115783 ∨ a = 115784 ∨ a = 115785 ∨ a = 115786 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target115779]
    exact ⟨move115779, price50466⟩
  · unfold CheckedAddress
    rw [target115780]
    exact ⟨move115780, price50462⟩
  · unfold CheckedAddress
    rw [target115781]
    exact ⟨move115781, price50470⟩
  · unfold CheckedAddress
    rw [target115782]
    exact ⟨move115782, price50478⟩
  · unfold CheckedAddress
    rw [target115783]
    exact ⟨move115783, price50466⟩
  · unfold CheckedAddress
    rw [target115784]
    exact ⟨move115784, price50462⟩
  · unfold CheckedAddress
    rw [target115785]
    exact ⟨move115785, price50470⟩
  · unfold CheckedAddress
    rw [target115786]
    exact ⟨move115786, price50478⟩

end Levine.RankThreeLowCharts.Chart1514
