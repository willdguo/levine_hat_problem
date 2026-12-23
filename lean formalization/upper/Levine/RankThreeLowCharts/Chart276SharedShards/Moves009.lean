import Levine.RankThreeLowCharts.Chart276SharedShards.Input
import Levine.RankThreeLowCharts.Chart276SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart276SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart276SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart276SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart276SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart276SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart276SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart276SharedShards.Prices012

namespace Levine.RankThreeLowCharts.Chart276
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move56683 : moveTest 56683 = true := by kernel_check_true
private theorem target56683 : target (flat 56683) = 18727 := of_decide_eq_true (by kernel_check_true)

private theorem move56684 : moveTest 56684 = true := by kernel_check_true
private theorem target56684 : target (flat 56684) = 18770 := of_decide_eq_true (by kernel_check_true)

private theorem move56685 : moveTest 56685 = true := by kernel_check_true
private theorem target56685 : target (flat 56685) = 18736 := of_decide_eq_true (by kernel_check_true)

private theorem move56686 : moveTest 56686 = true := by kernel_check_true
private theorem target56686 : target (flat 56686) = 18730 := of_decide_eq_true (by kernel_check_true)

private theorem move56687 : moveTest 56687 = true := by kernel_check_true
private theorem target56687 : target (flat 56687) = 18713 := of_decide_eq_true (by kernel_check_true)

private theorem move56688 : moveTest 56688 = true := by kernel_check_true
private theorem target56688 : target (flat 56688) = 18782 := of_decide_eq_true (by kernel_check_true)

private theorem move56689 : moveTest 56689 = true := by kernel_check_true
private theorem target56689 : target (flat 56689) = 18785 := of_decide_eq_true (by kernel_check_true)

private theorem move56690 : moveTest 56690 = true := by kernel_check_true
private theorem target56690 : target (flat 56690) = 18764 := of_decide_eq_true (by kernel_check_true)

private theorem move56691 : moveTest 56691 = true := by kernel_check_true
private theorem target56691 : target (flat 56691) = 18738 := of_decide_eq_true (by kernel_check_true)

private theorem move56692 : moveTest 56692 = true := by kernel_check_true
private theorem target56692 : target (flat 56692) = 18729 := of_decide_eq_true (by kernel_check_true)

private theorem move56693 : moveTest 56693 = true := by kernel_check_true
private theorem target56693 : target (flat 56693) = 18723 := of_decide_eq_true (by kernel_check_true)

private theorem move56694 : moveTest 56694 = true := by kernel_check_true
private theorem target56694 : target (flat 56694) = 18769 := of_decide_eq_true (by kernel_check_true)

private theorem move56695 : moveTest 56695 = true := by kernel_check_true
private theorem target56695 : target (flat 56695) = 18759 := of_decide_eq_true (by kernel_check_true)

private theorem move56696 : moveTest 56696 = true := by kernel_check_true
private theorem target56696 : target (flat 56696) = 18774 := of_decide_eq_true (by kernel_check_true)

private theorem move56697 : moveTest 56697 = true := by kernel_check_true
private theorem target56697 : target (flat 56697) = 18766 := of_decide_eq_true (by kernel_check_true)

private theorem move56698 : moveTest 56698 = true := by kernel_check_true
private theorem target56698 : target (flat 56698) = 18711 := of_decide_eq_true (by kernel_check_true)

theorem moves9 (a : ℕ) (lo : 56683 ≤ a) (hi : a < 56699) :
    CheckedAddress a := by
  have choice : a = 56683 ∨ a = 56684 ∨ a = 56685 ∨ a = 56686 ∨ a = 56687 ∨ a = 56688 ∨ a = 56689 ∨ a = 56690 ∨ a = 56691 ∨ a = 56692 ∨ a = 56693 ∨ a = 56694 ∨ a = 56695 ∨ a = 56696 ∨ a = 56697 ∨ a = 56698 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target56683]
    exact ⟨move56683, price18727⟩
  · unfold CheckedAddress
    rw [target56684]
    exact ⟨move56684, price18770⟩
  · unfold CheckedAddress
    rw [target56685]
    exact ⟨move56685, price18736⟩
  · unfold CheckedAddress
    rw [target56686]
    exact ⟨move56686, price18730⟩
  · unfold CheckedAddress
    rw [target56687]
    exact ⟨move56687, price18713⟩
  · unfold CheckedAddress
    rw [target56688]
    exact ⟨move56688, price18782⟩
  · unfold CheckedAddress
    rw [target56689]
    exact ⟨move56689, price18785⟩
  · unfold CheckedAddress
    rw [target56690]
    exact ⟨move56690, price18764⟩
  · unfold CheckedAddress
    rw [target56691]
    exact ⟨move56691, price18738⟩
  · unfold CheckedAddress
    rw [target56692]
    exact ⟨move56692, price18729⟩
  · unfold CheckedAddress
    rw [target56693]
    exact ⟨move56693, price18723⟩
  · unfold CheckedAddress
    rw [target56694]
    exact ⟨move56694, price18769⟩
  · unfold CheckedAddress
    rw [target56695]
    exact ⟨move56695, price18759⟩
  · unfold CheckedAddress
    rw [target56696]
    exact ⟨move56696, price18774⟩
  · unfold CheckedAddress
    rw [target56697]
    exact ⟨move56697, price18766⟩
  · unfold CheckedAddress
    rw [target56698]
    exact ⟨move56698, price18711⟩

end Levine.RankThreeLowCharts.Chart276
