import Levine.RankThreeLowCharts.Chart484SharedShards.Input
import Levine.RankThreeLowCharts.Chart484SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart484SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart484SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart484SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart484SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart484SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart484SharedShards.Prices018

namespace Levine.RankThreeLowCharts.Chart484
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move77687 : moveTest 77687 = true := by kernel_check_true
private theorem target77687 : target (flat 77687) = 29683 := of_decide_eq_true (by kernel_check_true)

private theorem move77688 : moveTest 77688 = true := by kernel_check_true
private theorem target77688 : target (flat 77688) = 29673 := of_decide_eq_true (by kernel_check_true)

private theorem move77689 : moveTest 77689 = true := by kernel_check_true
private theorem target77689 : target (flat 77689) = 29709 := of_decide_eq_true (by kernel_check_true)

private theorem move77690 : moveTest 77690 = true := by kernel_check_true
private theorem target77690 : target (flat 77690) = 29682 := of_decide_eq_true (by kernel_check_true)

private theorem move77691 : moveTest 77691 = true := by kernel_check_true
private theorem target77691 : target (flat 77691) = 29686 := of_decide_eq_true (by kernel_check_true)

private theorem move77692 : moveTest 77692 = true := by kernel_check_true
private theorem target77692 : target (flat 77692) = 29678 := of_decide_eq_true (by kernel_check_true)

private theorem move77693 : moveTest 77693 = true := by kernel_check_true
private theorem target77693 : target (flat 77693) = 29681 := of_decide_eq_true (by kernel_check_true)

private theorem move77694 : moveTest 77694 = true := by kernel_check_true
private theorem target77694 : target (flat 77694) = 29685 := of_decide_eq_true (by kernel_check_true)

theorem moves7 (a : ℕ) (lo : 77687 ≤ a) (hi : a < 77695) :
    CheckedAddress a := by
  have choice : a = 77687 ∨ a = 77688 ∨ a = 77689 ∨ a = 77690 ∨ a = 77691 ∨ a = 77692 ∨ a = 77693 ∨ a = 77694 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target77687]
    exact ⟨move77687, price29683⟩
  · unfold CheckedAddress
    rw [target77688]
    exact ⟨move77688, price29673⟩
  · unfold CheckedAddress
    rw [target77689]
    exact ⟨move77689, price29709⟩
  · unfold CheckedAddress
    rw [target77690]
    exact ⟨move77690, price29682⟩
  · unfold CheckedAddress
    rw [target77691]
    exact ⟨move77691, price29686⟩
  · unfold CheckedAddress
    rw [target77692]
    exact ⟨move77692, price29678⟩
  · unfold CheckedAddress
    rw [target77693]
    exact ⟨move77693, price29681⟩
  · unfold CheckedAddress
    rw [target77694]
    exact ⟨move77694, price29685⟩

end Levine.RankThreeLowCharts.Chart484
