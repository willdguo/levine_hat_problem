import Levine.RankThreeLowCharts.Chart219SharedShards.Input
import Levine.RankThreeLowCharts.Chart219SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart219SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart219SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart219SharedShards.Prices013

namespace Levine.RankThreeLowCharts.Chart219
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move45489 : moveTest 45489 = true := by kernel_check_true
private theorem target45489 : target (flat 45489) = 16643 := of_decide_eq_true (by kernel_check_true)

private theorem move45490 : moveTest 45490 = true := by kernel_check_true
private theorem target45490 : target (flat 45490) = 16643 := of_decide_eq_true (by kernel_check_true)

private theorem move45491 : moveTest 45491 = true := by kernel_check_true
private theorem target45491 : target (flat 45491) = 16643 := of_decide_eq_true (by kernel_check_true)

private theorem move45492 : moveTest 45492 = true := by kernel_check_true
private theorem target45492 : target (flat 45492) = 16643 := of_decide_eq_true (by kernel_check_true)

private theorem move45493 : moveTest 45493 = true := by kernel_check_true
private theorem target45493 : target (flat 45493) = 16636 := of_decide_eq_true (by kernel_check_true)

private theorem move45494 : moveTest 45494 = true := by kernel_check_true
private theorem target45494 : target (flat 45494) = 16633 := of_decide_eq_true (by kernel_check_true)

private theorem move45495 : moveTest 45495 = true := by kernel_check_true
private theorem target45495 : target (flat 45495) = 16633 := of_decide_eq_true (by kernel_check_true)

private theorem move45496 : moveTest 45496 = true := by kernel_check_true
private theorem target45496 : target (flat 45496) = 16623 := of_decide_eq_true (by kernel_check_true)

theorem moves12 (a : ℕ) (lo : 45489 ≤ a) (hi : a < 45497) :
    CheckedAddress a := by
  have choice : a = 45489 ∨ a = 45490 ∨ a = 45491 ∨ a = 45492 ∨ a = 45493 ∨ a = 45494 ∨ a = 45495 ∨ a = 45496 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target45489]
    exact ⟨move45489, price16643⟩
  · unfold CheckedAddress
    rw [target45490]
    exact ⟨move45490, price16643⟩
  · unfold CheckedAddress
    rw [target45491]
    exact ⟨move45491, price16643⟩
  · unfold CheckedAddress
    rw [target45492]
    exact ⟨move45492, price16643⟩
  · unfold CheckedAddress
    rw [target45493]
    exact ⟨move45493, price16636⟩
  · unfold CheckedAddress
    rw [target45494]
    exact ⟨move45494, price16633⟩
  · unfold CheckedAddress
    rw [target45495]
    exact ⟨move45495, price16633⟩
  · unfold CheckedAddress
    rw [target45496]
    exact ⟨move45496, price16623⟩

end Levine.RankThreeLowCharts.Chart219
