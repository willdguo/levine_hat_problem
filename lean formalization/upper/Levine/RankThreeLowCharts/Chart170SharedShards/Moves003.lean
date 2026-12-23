import Levine.RankThreeLowCharts.Chart170SharedShards.Input
import Levine.RankThreeLowCharts.Chart170SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart170SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart170SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart170SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart170SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart170SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart170SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart170SharedShards.Prices017

namespace Levine.RankThreeLowCharts.Chart170
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move40633 : moveTest 40633 = true := by kernel_check_true
private theorem target40633 : target (flat 40633) = 13411 := of_decide_eq_true (by kernel_check_true)

private theorem move40634 : moveTest 40634 = true := by kernel_check_true
private theorem target40634 : target (flat 40634) = 13397 := of_decide_eq_true (by kernel_check_true)

private theorem move40635 : moveTest 40635 = true := by kernel_check_true
private theorem target40635 : target (flat 40635) = 13425 := of_decide_eq_true (by kernel_check_true)

private theorem move40636 : moveTest 40636 = true := by kernel_check_true
private theorem target40636 : target (flat 40636) = 13417 := of_decide_eq_true (by kernel_check_true)

private theorem move40637 : moveTest 40637 = true := by kernel_check_true
private theorem target40637 : target (flat 40637) = 13391 := of_decide_eq_true (by kernel_check_true)

private theorem move40638 : moveTest 40638 = true := by kernel_check_true
private theorem target40638 : target (flat 40638) = 13403 := of_decide_eq_true (by kernel_check_true)

private theorem move40639 : moveTest 40639 = true := by kernel_check_true
private theorem target40639 : target (flat 40639) = 13401 := of_decide_eq_true (by kernel_check_true)

private theorem move40640 : moveTest 40640 = true := by kernel_check_true
private theorem target40640 : target (flat 40640) = 13392 := of_decide_eq_true (by kernel_check_true)

theorem moves3 (a : ℕ) (lo : 40633 ≤ a) (hi : a < 40641) :
    CheckedAddress a := by
  have choice : a = 40633 ∨ a = 40634 ∨ a = 40635 ∨ a = 40636 ∨ a = 40637 ∨ a = 40638 ∨ a = 40639 ∨ a = 40640 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target40633]
    exact ⟨move40633, price13411⟩
  · unfold CheckedAddress
    rw [target40634]
    exact ⟨move40634, price13397⟩
  · unfold CheckedAddress
    rw [target40635]
    exact ⟨move40635, price13425⟩
  · unfold CheckedAddress
    rw [target40636]
    exact ⟨move40636, price13417⟩
  · unfold CheckedAddress
    rw [target40637]
    exact ⟨move40637, price13391⟩
  · unfold CheckedAddress
    rw [target40638]
    exact ⟨move40638, price13403⟩
  · unfold CheckedAddress
    rw [target40639]
    exact ⟨move40639, price13401⟩
  · unfold CheckedAddress
    rw [target40640]
    exact ⟨move40640, price13392⟩

end Levine.RankThreeLowCharts.Chart170
