import Levine.RankThreeLowCharts.Chart1500SharedShards.Input
import Levine.RankThreeLowCharts.Chart1500SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart1500SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart1500SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart1500SharedShards.Prices014

namespace Levine.RankThreeLowCharts.Chart1500
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move115521 : moveTest 115521 = true := by kernel_check_true
private theorem target115521 : target (flat 115521) = 50411 := of_decide_eq_true (by kernel_check_true)

private theorem move115522 : moveTest 115522 = true := by kernel_check_true
private theorem target115522 : target (flat 115522) = 50416 := of_decide_eq_true (by kernel_check_true)

private theorem move115523 : moveTest 115523 = true := by kernel_check_true
private theorem target115523 : target (flat 115523) = 50416 := of_decide_eq_true (by kernel_check_true)

private theorem move115524 : moveTest 115524 = true := by kernel_check_true
private theorem target115524 : target (flat 115524) = 50395 := of_decide_eq_true (by kernel_check_true)

private theorem move115525 : moveTest 115525 = true := by kernel_check_true
private theorem target115525 : target (flat 115525) = 50414 := of_decide_eq_true (by kernel_check_true)

private theorem move115526 : moveTest 115526 = true := by kernel_check_true
private theorem target115526 : target (flat 115526) = 50414 := of_decide_eq_true (by kernel_check_true)

private theorem move115527 : moveTest 115527 = true := by kernel_check_true
private theorem target115527 : target (flat 115527) = 50396 := of_decide_eq_true (by kernel_check_true)

private theorem move115528 : moveTest 115528 = true := by kernel_check_true
private theorem target115528 : target (flat 115528) = 50413 := of_decide_eq_true (by kernel_check_true)

theorem moves3 (a : ℕ) (lo : 115521 ≤ a) (hi : a < 115529) :
    CheckedAddress a := by
  have choice : a = 115521 ∨ a = 115522 ∨ a = 115523 ∨ a = 115524 ∨ a = 115525 ∨ a = 115526 ∨ a = 115527 ∨ a = 115528 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target115521]
    exact ⟨move115521, price50411⟩
  · unfold CheckedAddress
    rw [target115522]
    exact ⟨move115522, price50416⟩
  · unfold CheckedAddress
    rw [target115523]
    exact ⟨move115523, price50416⟩
  · unfold CheckedAddress
    rw [target115524]
    exact ⟨move115524, price50395⟩
  · unfold CheckedAddress
    rw [target115525]
    exact ⟨move115525, price50414⟩
  · unfold CheckedAddress
    rw [target115526]
    exact ⟨move115526, price50414⟩
  · unfold CheckedAddress
    rw [target115527]
    exact ⟨move115527, price50396⟩
  · unfold CheckedAddress
    rw [target115528]
    exact ⟨move115528, price50413⟩

end Levine.RankThreeLowCharts.Chart1500
