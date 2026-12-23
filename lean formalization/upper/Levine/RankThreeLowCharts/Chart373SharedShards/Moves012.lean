import Levine.RankThreeLowCharts.Chart373SharedShards.Input
import Levine.RankThreeLowCharts.Chart373SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart373SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart373SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart373SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart373SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart373SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart373SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart373SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart373SharedShards.Prices010

namespace Levine.RankThreeLowCharts.Chart373
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move65555 : moveTest 65555 = true := by kernel_check_true
private theorem target65555 : target (flat 65555) = 22613 := of_decide_eq_true (by kernel_check_true)

private theorem move65556 : moveTest 65556 = true := by kernel_check_true
private theorem target65556 : target (flat 65556) = 22591 := of_decide_eq_true (by kernel_check_true)

private theorem move65557 : moveTest 65557 = true := by kernel_check_true
private theorem target65557 : target (flat 65557) = 22612 := of_decide_eq_true (by kernel_check_true)

private theorem move65558 : moveTest 65558 = true := by kernel_check_true
private theorem target65558 : target (flat 65558) = 22605 := of_decide_eq_true (by kernel_check_true)

private theorem move65559 : moveTest 65559 = true := by kernel_check_true
private theorem target65559 : target (flat 65559) = 22601 := of_decide_eq_true (by kernel_check_true)

private theorem move65560 : moveTest 65560 = true := by kernel_check_true
private theorem target65560 : target (flat 65560) = 22619 := of_decide_eq_true (by kernel_check_true)

private theorem move65561 : moveTest 65561 = true := by kernel_check_true
private theorem target65561 : target (flat 65561) = 22617 := of_decide_eq_true (by kernel_check_true)

private theorem move65562 : moveTest 65562 = true := by kernel_check_true
private theorem target65562 : target (flat 65562) = 22599 := of_decide_eq_true (by kernel_check_true)

private theorem move65563 : moveTest 65563 = true := by kernel_check_true
private theorem target65563 : target (flat 65563) = 22609 := of_decide_eq_true (by kernel_check_true)

private theorem move65564 : moveTest 65564 = true := by kernel_check_true
private theorem target65564 : target (flat 65564) = 22621 := of_decide_eq_true (by kernel_check_true)

private theorem move65565 : moveTest 65565 = true := by kernel_check_true
private theorem target65565 : target (flat 65565) = 22597 := of_decide_eq_true (by kernel_check_true)

private theorem move65566 : moveTest 65566 = true := by kernel_check_true
private theorem target65566 : target (flat 65566) = 22643 := of_decide_eq_true (by kernel_check_true)

private theorem move65567 : moveTest 65567 = true := by kernel_check_true
private theorem target65567 : target (flat 65567) = 22631 := of_decide_eq_true (by kernel_check_true)

private theorem move65568 : moveTest 65568 = true := by kernel_check_true
private theorem target65568 : target (flat 65568) = 22607 := of_decide_eq_true (by kernel_check_true)

private theorem move65569 : moveTest 65569 = true := by kernel_check_true
private theorem target65569 : target (flat 65569) = 22641 := of_decide_eq_true (by kernel_check_true)

private theorem move65570 : moveTest 65570 = true := by kernel_check_true
private theorem target65570 : target (flat 65570) = 22649 := of_decide_eq_true (by kernel_check_true)

theorem moves12 (a : ℕ) (lo : 65555 ≤ a) (hi : a < 65571) :
    CheckedAddress a := by
  have choice : a = 65555 ∨ a = 65556 ∨ a = 65557 ∨ a = 65558 ∨ a = 65559 ∨ a = 65560 ∨ a = 65561 ∨ a = 65562 ∨ a = 65563 ∨ a = 65564 ∨ a = 65565 ∨ a = 65566 ∨ a = 65567 ∨ a = 65568 ∨ a = 65569 ∨ a = 65570 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target65555]
    exact ⟨move65555, price22613⟩
  · unfold CheckedAddress
    rw [target65556]
    exact ⟨move65556, price22591⟩
  · unfold CheckedAddress
    rw [target65557]
    exact ⟨move65557, price22612⟩
  · unfold CheckedAddress
    rw [target65558]
    exact ⟨move65558, price22605⟩
  · unfold CheckedAddress
    rw [target65559]
    exact ⟨move65559, price22601⟩
  · unfold CheckedAddress
    rw [target65560]
    exact ⟨move65560, price22619⟩
  · unfold CheckedAddress
    rw [target65561]
    exact ⟨move65561, price22617⟩
  · unfold CheckedAddress
    rw [target65562]
    exact ⟨move65562, price22599⟩
  · unfold CheckedAddress
    rw [target65563]
    exact ⟨move65563, price22609⟩
  · unfold CheckedAddress
    rw [target65564]
    exact ⟨move65564, price22621⟩
  · unfold CheckedAddress
    rw [target65565]
    exact ⟨move65565, price22597⟩
  · unfold CheckedAddress
    rw [target65566]
    exact ⟨move65566, price22643⟩
  · unfold CheckedAddress
    rw [target65567]
    exact ⟨move65567, price22631⟩
  · unfold CheckedAddress
    rw [target65568]
    exact ⟨move65568, price22607⟩
  · unfold CheckedAddress
    rw [target65569]
    exact ⟨move65569, price22641⟩
  · unfold CheckedAddress
    rw [target65570]
    exact ⟨move65570, price22649⟩

end Levine.RankThreeLowCharts.Chart373
