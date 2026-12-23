import Levine.RankThreeLowCharts.Chart170SharedShards.Input
import Levine.RankThreeLowCharts.Chart170SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart170SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart170SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart170SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart170SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart170SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart170SharedShards.Prices016
import Levine.RankThreeLowCharts.Chart170SharedShards.Prices017

namespace Levine.RankThreeLowCharts.Chart170
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move40665 : moveTest 40665 = true := by kernel_check_true
private theorem target40665 : target (flat 40665) = 13399 := of_decide_eq_true (by kernel_check_true)

private theorem move40666 : moveTest 40666 = true := by kernel_check_true
private theorem target40666 : target (flat 40666) = 13419 := of_decide_eq_true (by kernel_check_true)

private theorem move40667 : moveTest 40667 = true := by kernel_check_true
private theorem target40667 : target (flat 40667) = 13404 := of_decide_eq_true (by kernel_check_true)

private theorem move40668 : moveTest 40668 = true := by kernel_check_true
private theorem target40668 : target (flat 40668) = 13394 := of_decide_eq_true (by kernel_check_true)

private theorem move40669 : moveTest 40669 = true := by kernel_check_true
private theorem target40669 : target (flat 40669) = 13423 := of_decide_eq_true (by kernel_check_true)

private theorem move40670 : moveTest 40670 = true := by kernel_check_true
private theorem target40670 : target (flat 40670) = 13410 := of_decide_eq_true (by kernel_check_true)

private theorem move40671 : moveTest 40671 = true := by kernel_check_true
private theorem target40671 : target (flat 40671) = 13397 := of_decide_eq_true (by kernel_check_true)

private theorem move40672 : moveTest 40672 = true := by kernel_check_true
private theorem target40672 : target (flat 40672) = 13425 := of_decide_eq_true (by kernel_check_true)

theorem moves7 (a : ℕ) (lo : 40665 ≤ a) (hi : a < 40673) :
    CheckedAddress a := by
  have choice : a = 40665 ∨ a = 40666 ∨ a = 40667 ∨ a = 40668 ∨ a = 40669 ∨ a = 40670 ∨ a = 40671 ∨ a = 40672 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target40665]
    exact ⟨move40665, price13399⟩
  · unfold CheckedAddress
    rw [target40666]
    exact ⟨move40666, price13419⟩
  · unfold CheckedAddress
    rw [target40667]
    exact ⟨move40667, price13404⟩
  · unfold CheckedAddress
    rw [target40668]
    exact ⟨move40668, price13394⟩
  · unfold CheckedAddress
    rw [target40669]
    exact ⟨move40669, price13423⟩
  · unfold CheckedAddress
    rw [target40670]
    exact ⟨move40670, price13410⟩
  · unfold CheckedAddress
    rw [target40671]
    exact ⟨move40671, price13397⟩
  · unfold CheckedAddress
    rw [target40672]
    exact ⟨move40672, price13425⟩

end Levine.RankThreeLowCharts.Chart170
