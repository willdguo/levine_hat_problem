import Levine.RankThreeLowCharts.Chart170SharedShards.Input
import Levine.RankThreeLowCharts.Chart170SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart170SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart170SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart170SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart170SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart170SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart170SharedShards.Prices014

namespace Levine.RankThreeLowCharts.Chart170
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move40609 : moveTest 40609 = true := by kernel_check_true
private theorem target40609 : target (flat 40609) = 13413 := of_decide_eq_true (by kernel_check_true)

private theorem move40610 : moveTest 40610 = true := by kernel_check_true
private theorem target40610 : target (flat 40610) = 13416 := of_decide_eq_true (by kernel_check_true)

private theorem move40611 : moveTest 40611 = true := by kernel_check_true
private theorem target40611 : target (flat 40611) = 13407 := of_decide_eq_true (by kernel_check_true)

private theorem move40612 : moveTest 40612 = true := by kernel_check_true
private theorem target40612 : target (flat 40612) = 13412 := of_decide_eq_true (by kernel_check_true)

private theorem move40613 : moveTest 40613 = true := by kernel_check_true
private theorem target40613 : target (flat 40613) = 13399 := of_decide_eq_true (by kernel_check_true)

private theorem move40614 : moveTest 40614 = true := by kernel_check_true
private theorem target40614 : target (flat 40614) = 13419 := of_decide_eq_true (by kernel_check_true)

private theorem move40615 : moveTest 40615 = true := by kernel_check_true
private theorem target40615 : target (flat 40615) = 13404 := of_decide_eq_true (by kernel_check_true)

private theorem move40616 : moveTest 40616 = true := by kernel_check_true
private theorem target40616 : target (flat 40616) = 13394 := of_decide_eq_true (by kernel_check_true)

theorem moves0 (a : ℕ) (lo : 40609 ≤ a) (hi : a < 40617) :
    CheckedAddress a := by
  have choice : a = 40609 ∨ a = 40610 ∨ a = 40611 ∨ a = 40612 ∨ a = 40613 ∨ a = 40614 ∨ a = 40615 ∨ a = 40616 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target40609]
    exact ⟨move40609, price13413⟩
  · unfold CheckedAddress
    rw [target40610]
    exact ⟨move40610, price13416⟩
  · unfold CheckedAddress
    rw [target40611]
    exact ⟨move40611, price13407⟩
  · unfold CheckedAddress
    rw [target40612]
    exact ⟨move40612, price13412⟩
  · unfold CheckedAddress
    rw [target40613]
    exact ⟨move40613, price13399⟩
  · unfold CheckedAddress
    rw [target40614]
    exact ⟨move40614, price13419⟩
  · unfold CheckedAddress
    rw [target40615]
    exact ⟨move40615, price13404⟩
  · unfold CheckedAddress
    rw [target40616]
    exact ⟨move40616, price13394⟩

end Levine.RankThreeLowCharts.Chart170
