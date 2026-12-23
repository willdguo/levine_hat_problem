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

private theorem move45585 : moveTest 45585 = true := by kernel_check_true
private theorem target45585 : target (flat 45585) = 16639 := of_decide_eq_true (by kernel_check_true)

private theorem move45586 : moveTest 45586 = true := by kernel_check_true
private theorem target45586 : target (flat 45586) = 16640 := of_decide_eq_true (by kernel_check_true)

private theorem move45587 : moveTest 45587 = true := by kernel_check_true
private theorem target45587 : target (flat 45587) = 16640 := of_decide_eq_true (by kernel_check_true)

private theorem move45588 : moveTest 45588 = true := by kernel_check_true
private theorem target45588 : target (flat 45588) = 16620 := of_decide_eq_true (by kernel_check_true)

private theorem move45589 : moveTest 45589 = true := by kernel_check_true
private theorem target45589 : target (flat 45589) = 16619 := of_decide_eq_true (by kernel_check_true)

private theorem move45590 : moveTest 45590 = true := by kernel_check_true
private theorem target45590 : target (flat 45590) = 16638 := of_decide_eq_true (by kernel_check_true)

private theorem move45591 : moveTest 45591 = true := by kernel_check_true
private theorem target45591 : target (flat 45591) = 16638 := of_decide_eq_true (by kernel_check_true)

private theorem move45592 : moveTest 45592 = true := by kernel_check_true
private theorem target45592 : target (flat 45592) = 16637 := of_decide_eq_true (by kernel_check_true)

theorem moves24 (a : ℕ) (lo : 45585 ≤ a) (hi : a < 45593) :
    CheckedAddress a := by
  have choice : a = 45585 ∨ a = 45586 ∨ a = 45587 ∨ a = 45588 ∨ a = 45589 ∨ a = 45590 ∨ a = 45591 ∨ a = 45592 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target45585]
    exact ⟨move45585, price16639⟩
  · unfold CheckedAddress
    rw [target45586]
    exact ⟨move45586, price16640⟩
  · unfold CheckedAddress
    rw [target45587]
    exact ⟨move45587, price16640⟩
  · unfold CheckedAddress
    rw [target45588]
    exact ⟨move45588, price16620⟩
  · unfold CheckedAddress
    rw [target45589]
    exact ⟨move45589, price16619⟩
  · unfold CheckedAddress
    rw [target45590]
    exact ⟨move45590, price16638⟩
  · unfold CheckedAddress
    rw [target45591]
    exact ⟨move45591, price16638⟩
  · unfold CheckedAddress
    rw [target45592]
    exact ⟨move45592, price16637⟩

end Levine.RankThreeLowCharts.Chart219
