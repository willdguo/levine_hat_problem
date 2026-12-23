import Levine.RankThreeLowCharts.Chart219SharedShards.Input
import Levine.RankThreeLowCharts.Chart219SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart219SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart219SharedShards.Prices011

namespace Levine.RankThreeLowCharts.Chart219
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move45689 : moveTest 45689 = true := by kernel_check_true
private theorem target45689 : target (flat 45689) = 16640 := of_decide_eq_true (by kernel_check_true)

private theorem move45690 : moveTest 45690 = true := by kernel_check_true
private theorem target45690 : target (flat 45690) = 16640 := of_decide_eq_true (by kernel_check_true)

private theorem move45691 : moveTest 45691 = true := by kernel_check_true
private theorem target45691 : target (flat 45691) = 16639 := of_decide_eq_true (by kernel_check_true)

private theorem move45692 : moveTest 45692 = true := by kernel_check_true
private theorem target45692 : target (flat 45692) = 16639 := of_decide_eq_true (by kernel_check_true)

private theorem move45693 : moveTest 45693 = true := by kernel_check_true
private theorem target45693 : target (flat 45693) = 16620 := of_decide_eq_true (by kernel_check_true)

private theorem move45694 : moveTest 45694 = true := by kernel_check_true
private theorem target45694 : target (flat 45694) = 16619 := of_decide_eq_true (by kernel_check_true)

private theorem move45695 : moveTest 45695 = true := by kernel_check_true
private theorem target45695 : target (flat 45695) = 16638 := of_decide_eq_true (by kernel_check_true)

private theorem move45696 : moveTest 45696 = true := by kernel_check_true
private theorem target45696 : target (flat 45696) = 16638 := of_decide_eq_true (by kernel_check_true)

theorem moves37 (a : ℕ) (lo : 45689 ≤ a) (hi : a < 45697) :
    CheckedAddress a := by
  have choice : a = 45689 ∨ a = 45690 ∨ a = 45691 ∨ a = 45692 ∨ a = 45693 ∨ a = 45694 ∨ a = 45695 ∨ a = 45696 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target45689]
    exact ⟨move45689, price16640⟩
  · unfold CheckedAddress
    rw [target45690]
    exact ⟨move45690, price16640⟩
  · unfold CheckedAddress
    rw [target45691]
    exact ⟨move45691, price16639⟩
  · unfold CheckedAddress
    rw [target45692]
    exact ⟨move45692, price16639⟩
  · unfold CheckedAddress
    rw [target45693]
    exact ⟨move45693, price16620⟩
  · unfold CheckedAddress
    rw [target45694]
    exact ⟨move45694, price16619⟩
  · unfold CheckedAddress
    rw [target45695]
    exact ⟨move45695, price16638⟩
  · unfold CheckedAddress
    rw [target45696]
    exact ⟨move45696, price16638⟩

end Levine.RankThreeLowCharts.Chart219
