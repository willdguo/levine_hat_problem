import Levine.RankThreeLowCharts.Chart219SharedShards.Input
import Levine.RankThreeLowCharts.Chart219SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart219SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart219SharedShards.Prices014

namespace Levine.RankThreeLowCharts.Chart219
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move45433 : moveTest 45433 = true := by kernel_check_true
private theorem target45433 : target (flat 45433) = 16618 := of_decide_eq_true (by kernel_check_true)

private theorem move45434 : moveTest 45434 = true := by kernel_check_true
private theorem target45434 : target (flat 45434) = 16618 := of_decide_eq_true (by kernel_check_true)

private theorem move45435 : moveTest 45435 = true := by kernel_check_true
private theorem target45435 : target (flat 45435) = 16628 := of_decide_eq_true (by kernel_check_true)

private theorem move45436 : moveTest 45436 = true := by kernel_check_true
private theorem target45436 : target (flat 45436) = 16628 := of_decide_eq_true (by kernel_check_true)

private theorem move45437 : moveTest 45437 = true := by kernel_check_true
private theorem target45437 : target (flat 45437) = 16628 := of_decide_eq_true (by kernel_check_true)

private theorem move45438 : moveTest 45438 = true := by kernel_check_true
private theorem target45438 : target (flat 45438) = 16628 := of_decide_eq_true (by kernel_check_true)

private theorem move45439 : moveTest 45439 = true := by kernel_check_true
private theorem target45439 : target (flat 45439) = 16645 := of_decide_eq_true (by kernel_check_true)

private theorem move45440 : moveTest 45440 = true := by kernel_check_true
private theorem target45440 : target (flat 45440) = 16645 := of_decide_eq_true (by kernel_check_true)

theorem moves5 (a : ℕ) (lo : 45433 ≤ a) (hi : a < 45441) :
    CheckedAddress a := by
  have choice : a = 45433 ∨ a = 45434 ∨ a = 45435 ∨ a = 45436 ∨ a = 45437 ∨ a = 45438 ∨ a = 45439 ∨ a = 45440 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target45433]
    exact ⟨move45433, price16618⟩
  · unfold CheckedAddress
    rw [target45434]
    exact ⟨move45434, price16618⟩
  · unfold CheckedAddress
    rw [target45435]
    exact ⟨move45435, price16628⟩
  · unfold CheckedAddress
    rw [target45436]
    exact ⟨move45436, price16628⟩
  · unfold CheckedAddress
    rw [target45437]
    exact ⟨move45437, price16628⟩
  · unfold CheckedAddress
    rw [target45438]
    exact ⟨move45438, price16628⟩
  · unfold CheckedAddress
    rw [target45439]
    exact ⟨move45439, price16645⟩
  · unfold CheckedAddress
    rw [target45440]
    exact ⟨move45440, price16645⟩

end Levine.RankThreeLowCharts.Chart219
