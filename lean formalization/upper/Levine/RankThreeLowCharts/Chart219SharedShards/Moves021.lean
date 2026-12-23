import Levine.RankThreeLowCharts.Chart219SharedShards.Input
import Levine.RankThreeLowCharts.Chart219SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart219SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart219SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart219SharedShards.Prices011

namespace Levine.RankThreeLowCharts.Chart219
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move45561 : moveTest 45561 = true := by kernel_check_true
private theorem target45561 : target (flat 45561) = 16639 := of_decide_eq_true (by kernel_check_true)

private theorem move45562 : moveTest 45562 = true := by kernel_check_true
private theorem target45562 : target (flat 45562) = 16631 := of_decide_eq_true (by kernel_check_true)

private theorem move45563 : moveTest 45563 = true := by kernel_check_true
private theorem target45563 : target (flat 45563) = 16632 := of_decide_eq_true (by kernel_check_true)

private theorem move45564 : moveTest 45564 = true := by kernel_check_true
private theorem target45564 : target (flat 45564) = 16630 := of_decide_eq_true (by kernel_check_true)

private theorem move45565 : moveTest 45565 = true := by kernel_check_true
private theorem target45565 : target (flat 45565) = 16622 := of_decide_eq_true (by kernel_check_true)

private theorem move45566 : moveTest 45566 = true := by kernel_check_true
private theorem target45566 : target (flat 45566) = 16621 := of_decide_eq_true (by kernel_check_true)

private theorem move45567 : moveTest 45567 = true := by kernel_check_true
private theorem target45567 : target (flat 45567) = 16640 := of_decide_eq_true (by kernel_check_true)

private theorem move45568 : moveTest 45568 = true := by kernel_check_true
private theorem target45568 : target (flat 45568) = 16640 := of_decide_eq_true (by kernel_check_true)

theorem moves21 (a : ℕ) (lo : 45561 ≤ a) (hi : a < 45569) :
    CheckedAddress a := by
  have choice : a = 45561 ∨ a = 45562 ∨ a = 45563 ∨ a = 45564 ∨ a = 45565 ∨ a = 45566 ∨ a = 45567 ∨ a = 45568 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target45561]
    exact ⟨move45561, price16639⟩
  · unfold CheckedAddress
    rw [target45562]
    exact ⟨move45562, price16631⟩
  · unfold CheckedAddress
    rw [target45563]
    exact ⟨move45563, price16632⟩
  · unfold CheckedAddress
    rw [target45564]
    exact ⟨move45564, price16630⟩
  · unfold CheckedAddress
    rw [target45565]
    exact ⟨move45565, price16622⟩
  · unfold CheckedAddress
    rw [target45566]
    exact ⟨move45566, price16621⟩
  · unfold CheckedAddress
    rw [target45567]
    exact ⟨move45567, price16640⟩
  · unfold CheckedAddress
    rw [target45568]
    exact ⟨move45568, price16640⟩

end Levine.RankThreeLowCharts.Chart219
