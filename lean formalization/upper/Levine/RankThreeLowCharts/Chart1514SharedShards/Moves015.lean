import Levine.RankThreeLowCharts.Chart1514SharedShards.Input
import Levine.RankThreeLowCharts.Chart1514SharedShards.Prices015
import Levine.RankThreeLowCharts.Chart1514SharedShards.Prices016

namespace Levine.RankThreeLowCharts.Chart1514
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move115715 : moveTest 115715 = true := by kernel_check_true
private theorem target115715 : target (flat 115715) = 50474 := of_decide_eq_true (by kernel_check_true)

private theorem move115716 : moveTest 115716 = true := by kernel_check_true
private theorem target115716 : target (flat 115716) = 50475 := of_decide_eq_true (by kernel_check_true)

private theorem move115717 : moveTest 115717 = true := by kernel_check_true
private theorem target115717 : target (flat 115717) = 50475 := of_decide_eq_true (by kernel_check_true)

private theorem move115718 : moveTest 115718 = true := by kernel_check_true
private theorem target115718 : target (flat 115718) = 50474 := of_decide_eq_true (by kernel_check_true)

private theorem move115719 : moveTest 115719 = true := by kernel_check_true
private theorem target115719 : target (flat 115719) = 50475 := of_decide_eq_true (by kernel_check_true)

private theorem move115720 : moveTest 115720 = true := by kernel_check_true
private theorem target115720 : target (flat 115720) = 50474 := of_decide_eq_true (by kernel_check_true)

private theorem move115721 : moveTest 115721 = true := by kernel_check_true
private theorem target115721 : target (flat 115721) = 50475 := of_decide_eq_true (by kernel_check_true)

private theorem move115722 : moveTest 115722 = true := by kernel_check_true
private theorem target115722 : target (flat 115722) = 50474 := of_decide_eq_true (by kernel_check_true)

theorem moves15 (a : ℕ) (lo : 115715 ≤ a) (hi : a < 115723) :
    CheckedAddress a := by
  have choice : a = 115715 ∨ a = 115716 ∨ a = 115717 ∨ a = 115718 ∨ a = 115719 ∨ a = 115720 ∨ a = 115721 ∨ a = 115722 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target115715]
    exact ⟨move115715, price50474⟩
  · unfold CheckedAddress
    rw [target115716]
    exact ⟨move115716, price50475⟩
  · unfold CheckedAddress
    rw [target115717]
    exact ⟨move115717, price50475⟩
  · unfold CheckedAddress
    rw [target115718]
    exact ⟨move115718, price50474⟩
  · unfold CheckedAddress
    rw [target115719]
    exact ⟨move115719, price50475⟩
  · unfold CheckedAddress
    rw [target115720]
    exact ⟨move115720, price50474⟩
  · unfold CheckedAddress
    rw [target115721]
    exact ⟨move115721, price50475⟩
  · unfold CheckedAddress
    rw [target115722]
    exact ⟨move115722, price50474⟩

end Levine.RankThreeLowCharts.Chart1514
