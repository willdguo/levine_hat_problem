import Levine.RankThreeLowCharts.Chart513SharedShards.Input
import Levine.RankThreeLowCharts.Chart513SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart513SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart513SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart513SharedShards.Prices006

namespace Levine.RankThreeLowCharts.Chart513
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move80600 : moveTest 80600 = true := by kernel_check_true
private theorem target80600 : target (flat 80600) = 30827 := of_decide_eq_true (by kernel_check_true)

private theorem move80601 : moveTest 80601 = true := by kernel_check_true
private theorem target80601 : target (flat 80601) = 30821 := of_decide_eq_true (by kernel_check_true)

private theorem move80602 : moveTest 80602 = true := by kernel_check_true
private theorem target80602 : target (flat 80602) = 30822 := of_decide_eq_true (by kernel_check_true)

private theorem move80603 : moveTest 80603 = true := by kernel_check_true
private theorem target80603 : target (flat 80603) = 30831 := of_decide_eq_true (by kernel_check_true)

private theorem move80604 : moveTest 80604 = true := by kernel_check_true
private theorem target80604 : target (flat 80604) = 30828 := of_decide_eq_true (by kernel_check_true)

private theorem move80605 : moveTest 80605 = true := by kernel_check_true
private theorem target80605 : target (flat 80605) = 30826 := of_decide_eq_true (by kernel_check_true)

private theorem move80606 : moveTest 80606 = true := by kernel_check_true
private theorem target80606 : target (flat 80606) = 30827 := of_decide_eq_true (by kernel_check_true)

private theorem move80607 : moveTest 80607 = true := by kernel_check_true
private theorem target80607 : target (flat 80607) = 30832 := of_decide_eq_true (by kernel_check_true)


theorem moves15 (a : ℕ) (lo : 80600 ≤ a) (hi : a < 80608) :
    CheckedAddress a := by
  have choice : a = 80600 ∨ a = 80601 ∨ a = 80602 ∨ a = 80603 ∨ a = 80604 ∨ a = 80605 ∨ a = 80606 ∨ a = 80607 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target80600]
    exact ⟨move80600, price30827⟩
  · unfold CheckedAddress
    rw [target80601]
    exact ⟨move80601, price30821⟩
  · unfold CheckedAddress
    rw [target80602]
    exact ⟨move80602, price30822⟩
  · unfold CheckedAddress
    rw [target80603]
    exact ⟨move80603, price30831⟩
  · unfold CheckedAddress
    rw [target80604]
    exact ⟨move80604, price30828⟩
  · unfold CheckedAddress
    rw [target80605]
    exact ⟨move80605, price30826⟩
  · unfold CheckedAddress
    rw [target80606]
    exact ⟨move80606, price30827⟩
  · unfold CheckedAddress
    rw [target80607]
    exact ⟨move80607, price30832⟩

end Levine.RankThreeLowCharts.Chart513
