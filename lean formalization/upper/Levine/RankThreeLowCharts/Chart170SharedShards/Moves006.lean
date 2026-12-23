import Levine.RankThreeLowCharts.Chart170SharedShards.Input
import Levine.RankThreeLowCharts.Chart170SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart170SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart170SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart170SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart170SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart170SharedShards.Prices016
import Levine.RankThreeLowCharts.Chart170SharedShards.Prices018

namespace Levine.RankThreeLowCharts.Chart170
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move40657 : moveTest 40657 = true := by kernel_check_true
private theorem target40657 : target (flat 40657) = 13413 := of_decide_eq_true (by kernel_check_true)

private theorem move40658 : moveTest 40658 = true := by kernel_check_true
private theorem target40658 : target (flat 40658) = 13398 := of_decide_eq_true (by kernel_check_true)

private theorem move40659 : moveTest 40659 = true := by kernel_check_true
private theorem target40659 : target (flat 40659) = 13426 := of_decide_eq_true (by kernel_check_true)

private theorem move40660 : moveTest 40660 = true := by kernel_check_true
private theorem target40660 : target (flat 40660) = 13418 := of_decide_eq_true (by kernel_check_true)

private theorem move40661 : moveTest 40661 = true := by kernel_check_true
private theorem target40661 : target (flat 40661) = 13393 := of_decide_eq_true (by kernel_check_true)

private theorem move40662 : moveTest 40662 = true := by kernel_check_true
private theorem target40662 : target (flat 40662) = 13422 := of_decide_eq_true (by kernel_check_true)

private theorem move40663 : moveTest 40663 = true := by kernel_check_true
private theorem target40663 : target (flat 40663) = 13409 := of_decide_eq_true (by kernel_check_true)

private theorem move40664 : moveTest 40664 = true := by kernel_check_true
private theorem target40664 : target (flat 40664) = 13412 := of_decide_eq_true (by kernel_check_true)

theorem moves6 (a : ℕ) (lo : 40657 ≤ a) (hi : a < 40665) :
    CheckedAddress a := by
  have choice : a = 40657 ∨ a = 40658 ∨ a = 40659 ∨ a = 40660 ∨ a = 40661 ∨ a = 40662 ∨ a = 40663 ∨ a = 40664 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target40657]
    exact ⟨move40657, price13413⟩
  · unfold CheckedAddress
    rw [target40658]
    exact ⟨move40658, price13398⟩
  · unfold CheckedAddress
    rw [target40659]
    exact ⟨move40659, price13426⟩
  · unfold CheckedAddress
    rw [target40660]
    exact ⟨move40660, price13418⟩
  · unfold CheckedAddress
    rw [target40661]
    exact ⟨move40661, price13393⟩
  · unfold CheckedAddress
    rw [target40662]
    exact ⟨move40662, price13422⟩
  · unfold CheckedAddress
    rw [target40663]
    exact ⟨move40663, price13409⟩
  · unfold CheckedAddress
    rw [target40664]
    exact ⟨move40664, price13412⟩

end Levine.RankThreeLowCharts.Chart170
