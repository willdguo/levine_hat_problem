import Levine.RankThreeLowCharts.Chart219SharedShards.Input
import Levine.RankThreeLowCharts.Chart219SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart219SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart219SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart219SharedShards.Prices012

namespace Levine.RankThreeLowCharts.Chart219
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move45409 : moveTest 45409 = true := by kernel_check_true
private theorem target45409 : target (flat 45409) = 16634 := of_decide_eq_true (by kernel_check_true)

private theorem move45410 : moveTest 45410 = true := by kernel_check_true
private theorem target45410 : target (flat 45410) = 16635 := of_decide_eq_true (by kernel_check_true)

private theorem move45411 : moveTest 45411 = true := by kernel_check_true
private theorem target45411 : target (flat 45411) = 16633 := of_decide_eq_true (by kernel_check_true)

private theorem move45412 : moveTest 45412 = true := by kernel_check_true
private theorem target45412 : target (flat 45412) = 16633 := of_decide_eq_true (by kernel_check_true)

private theorem move45413 : moveTest 45413 = true := by kernel_check_true
private theorem target45413 : target (flat 45413) = 16623 := of_decide_eq_true (by kernel_check_true)

private theorem move45414 : moveTest 45414 = true := by kernel_check_true
private theorem target45414 : target (flat 45414) = 16624 := of_decide_eq_true (by kernel_check_true)

private theorem move45415 : moveTest 45415 = true := by kernel_check_true
private theorem target45415 : target (flat 45415) = 16641 := of_decide_eq_true (by kernel_check_true)

private theorem move45416 : moveTest 45416 = true := by kernel_check_true
private theorem target45416 : target (flat 45416) = 16641 := of_decide_eq_true (by kernel_check_true)

theorem moves2 (a : ℕ) (lo : 45409 ≤ a) (hi : a < 45417) :
    CheckedAddress a := by
  have choice : a = 45409 ∨ a = 45410 ∨ a = 45411 ∨ a = 45412 ∨ a = 45413 ∨ a = 45414 ∨ a = 45415 ∨ a = 45416 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target45409]
    exact ⟨move45409, price16634⟩
  · unfold CheckedAddress
    rw [target45410]
    exact ⟨move45410, price16635⟩
  · unfold CheckedAddress
    rw [target45411]
    exact ⟨move45411, price16633⟩
  · unfold CheckedAddress
    rw [target45412]
    exact ⟨move45412, price16633⟩
  · unfold CheckedAddress
    rw [target45413]
    exact ⟨move45413, price16623⟩
  · unfold CheckedAddress
    rw [target45414]
    exact ⟨move45414, price16624⟩
  · unfold CheckedAddress
    rw [target45415]
    exact ⟨move45415, price16641⟩
  · unfold CheckedAddress
    rw [target45416]
    exact ⟨move45416, price16641⟩

end Levine.RankThreeLowCharts.Chart219
