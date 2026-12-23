import Levine.RankThreeLowCharts.Chart373SharedShards.Input
import Levine.RankThreeLowCharts.Chart373SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart373SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart373SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart373SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart373SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart373SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart373SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart373SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart373SharedShards.Prices010

namespace Levine.RankThreeLowCharts.Chart373
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move65571 : moveTest 65571 = true := by kernel_check_true
private theorem target65571 : target (flat 65571) = 22624 := of_decide_eq_true (by kernel_check_true)

private theorem move65572 : moveTest 65572 = true := by kernel_check_true
private theorem target65572 : target (flat 65572) = 22629 := of_decide_eq_true (by kernel_check_true)

private theorem move65573 : moveTest 65573 = true := by kernel_check_true
private theorem target65573 : target (flat 65573) = 22635 := of_decide_eq_true (by kernel_check_true)

private theorem move65574 : moveTest 65574 = true := by kernel_check_true
private theorem target65574 : target (flat 65574) = 22615 := of_decide_eq_true (by kernel_check_true)

private theorem move65575 : moveTest 65575 = true := by kernel_check_true
private theorem target65575 : target (flat 65575) = 22625 := of_decide_eq_true (by kernel_check_true)

private theorem move65576 : moveTest 65576 = true := by kernel_check_true
private theorem target65576 : target (flat 65576) = 22647 := of_decide_eq_true (by kernel_check_true)

private theorem move65577 : moveTest 65577 = true := by kernel_check_true
private theorem target65577 : target (flat 65577) = 22603 := of_decide_eq_true (by kernel_check_true)

private theorem move65578 : moveTest 65578 = true := by kernel_check_true
private theorem target65578 : target (flat 65578) = 22637 := of_decide_eq_true (by kernel_check_true)

private theorem move65579 : moveTest 65579 = true := by kernel_check_true
private theorem target65579 : target (flat 65579) = 22593 := of_decide_eq_true (by kernel_check_true)

private theorem move65580 : moveTest 65580 = true := by kernel_check_true
private theorem target65580 : target (flat 65580) = 22645 := of_decide_eq_true (by kernel_check_true)

private theorem move65581 : moveTest 65581 = true := by kernel_check_true
private theorem target65581 : target (flat 65581) = 22589 := of_decide_eq_true (by kernel_check_true)

private theorem move65582 : moveTest 65582 = true := by kernel_check_true
private theorem target65582 : target (flat 65582) = 22633 := of_decide_eq_true (by kernel_check_true)

private theorem move65583 : moveTest 65583 = true := by kernel_check_true
private theorem target65583 : target (flat 65583) = 22587 := of_decide_eq_true (by kernel_check_true)

private theorem move65584 : moveTest 65584 = true := by kernel_check_true
private theorem target65584 : target (flat 65584) = 22591 := of_decide_eq_true (by kernel_check_true)

private theorem move65585 : moveTest 65585 = true := by kernel_check_true
private theorem target65585 : target (flat 65585) = 22595 := of_decide_eq_true (by kernel_check_true)

private theorem move65586 : moveTest 65586 = true := by kernel_check_true
private theorem target65586 : target (flat 65586) = 22613 := of_decide_eq_true (by kernel_check_true)

theorem moves13 (a : ℕ) (lo : 65571 ≤ a) (hi : a < 65587) :
    CheckedAddress a := by
  have choice : a = 65571 ∨ a = 65572 ∨ a = 65573 ∨ a = 65574 ∨ a = 65575 ∨ a = 65576 ∨ a = 65577 ∨ a = 65578 ∨ a = 65579 ∨ a = 65580 ∨ a = 65581 ∨ a = 65582 ∨ a = 65583 ∨ a = 65584 ∨ a = 65585 ∨ a = 65586 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target65571]
    exact ⟨move65571, price22624⟩
  · unfold CheckedAddress
    rw [target65572]
    exact ⟨move65572, price22629⟩
  · unfold CheckedAddress
    rw [target65573]
    exact ⟨move65573, price22635⟩
  · unfold CheckedAddress
    rw [target65574]
    exact ⟨move65574, price22615⟩
  · unfold CheckedAddress
    rw [target65575]
    exact ⟨move65575, price22625⟩
  · unfold CheckedAddress
    rw [target65576]
    exact ⟨move65576, price22647⟩
  · unfold CheckedAddress
    rw [target65577]
    exact ⟨move65577, price22603⟩
  · unfold CheckedAddress
    rw [target65578]
    exact ⟨move65578, price22637⟩
  · unfold CheckedAddress
    rw [target65579]
    exact ⟨move65579, price22593⟩
  · unfold CheckedAddress
    rw [target65580]
    exact ⟨move65580, price22645⟩
  · unfold CheckedAddress
    rw [target65581]
    exact ⟨move65581, price22589⟩
  · unfold CheckedAddress
    rw [target65582]
    exact ⟨move65582, price22633⟩
  · unfold CheckedAddress
    rw [target65583]
    exact ⟨move65583, price22587⟩
  · unfold CheckedAddress
    rw [target65584]
    exact ⟨move65584, price22591⟩
  · unfold CheckedAddress
    rw [target65585]
    exact ⟨move65585, price22595⟩
  · unfold CheckedAddress
    rw [target65586]
    exact ⟨move65586, price22613⟩

end Levine.RankThreeLowCharts.Chart373
