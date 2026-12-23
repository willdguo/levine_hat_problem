import Levine.RankThreeLowCharts.Chart219SharedShards.Input
import Levine.RankThreeLowCharts.Chart219SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart219SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart219SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart219SharedShards.Prices011

namespace Levine.RankThreeLowCharts.Chart219
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move45657 : moveTest 45657 = true := by kernel_check_true
private theorem target45657 : target (flat 45657) = 16630 := of_decide_eq_true (by kernel_check_true)

private theorem move45658 : moveTest 45658 = true := by kernel_check_true
private theorem target45658 : target (flat 45658) = 16622 := of_decide_eq_true (by kernel_check_true)

private theorem move45659 : moveTest 45659 = true := by kernel_check_true
private theorem target45659 : target (flat 45659) = 16621 := of_decide_eq_true (by kernel_check_true)

private theorem move45660 : moveTest 45660 = true := by kernel_check_true
private theorem target45660 : target (flat 45660) = 16640 := of_decide_eq_true (by kernel_check_true)

private theorem move45661 : moveTest 45661 = true := by kernel_check_true
private theorem target45661 : target (flat 45661) = 16640 := of_decide_eq_true (by kernel_check_true)

private theorem move45662 : moveTest 45662 = true := by kernel_check_true
private theorem target45662 : target (flat 45662) = 16639 := of_decide_eq_true (by kernel_check_true)

private theorem move45663 : moveTest 45663 = true := by kernel_check_true
private theorem target45663 : target (flat 45663) = 16639 := of_decide_eq_true (by kernel_check_true)

private theorem move45664 : moveTest 45664 = true := by kernel_check_true
private theorem target45664 : target (flat 45664) = 16620 := of_decide_eq_true (by kernel_check_true)

theorem moves33 (a : ℕ) (lo : 45657 ≤ a) (hi : a < 45665) :
    CheckedAddress a := by
  have choice : a = 45657 ∨ a = 45658 ∨ a = 45659 ∨ a = 45660 ∨ a = 45661 ∨ a = 45662 ∨ a = 45663 ∨ a = 45664 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target45657]
    exact ⟨move45657, price16630⟩
  · unfold CheckedAddress
    rw [target45658]
    exact ⟨move45658, price16622⟩
  · unfold CheckedAddress
    rw [target45659]
    exact ⟨move45659, price16621⟩
  · unfold CheckedAddress
    rw [target45660]
    exact ⟨move45660, price16640⟩
  · unfold CheckedAddress
    rw [target45661]
    exact ⟨move45661, price16640⟩
  · unfold CheckedAddress
    rw [target45662]
    exact ⟨move45662, price16639⟩
  · unfold CheckedAddress
    rw [target45663]
    exact ⟨move45663, price16639⟩
  · unfold CheckedAddress
    rw [target45664]
    exact ⟨move45664, price16620⟩

end Levine.RankThreeLowCharts.Chart219
