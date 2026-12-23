import Levine.RankThreeLowCharts.Chart286SharedShards.Input
import Levine.RankThreeLowCharts.Chart286SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart286SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart286SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart286SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart286SharedShards.Prices009

namespace Levine.RankThreeLowCharts.Chart286
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move57665 : moveTest 57665 = true := by kernel_check_true
private theorem target57665 : target (flat 57665) = 19061 := of_decide_eq_true (by kernel_check_true)

private theorem move57666 : moveTest 57666 = true := by kernel_check_true
private theorem target57666 : target (flat 57666) = 19061 := of_decide_eq_true (by kernel_check_true)

private theorem move57667 : moveTest 57667 = true := by kernel_check_true
private theorem target57667 : target (flat 57667) = 19069 := of_decide_eq_true (by kernel_check_true)

private theorem move57668 : moveTest 57668 = true := by kernel_check_true
private theorem target57668 : target (flat 57668) = 19053 := of_decide_eq_true (by kernel_check_true)

private theorem move57669 : moveTest 57669 = true := by kernel_check_true
private theorem target57669 : target (flat 57669) = 19051 := of_decide_eq_true (by kernel_check_true)

private theorem move57670 : moveTest 57670 = true := by kernel_check_true
private theorem target57670 : target (flat 57670) = 19069 := of_decide_eq_true (by kernel_check_true)

private theorem move57671 : moveTest 57671 = true := by kernel_check_true
private theorem target57671 : target (flat 57671) = 19053 := of_decide_eq_true (by kernel_check_true)

private theorem move57672 : moveTest 57672 = true := by kernel_check_true
private theorem target57672 : target (flat 57672) = 19051 := of_decide_eq_true (by kernel_check_true)

private theorem move57673 : moveTest 57673 = true := by kernel_check_true
private theorem target57673 : target (flat 57673) = 19085 := of_decide_eq_true (by kernel_check_true)

private theorem move57674 : moveTest 57674 = true := by kernel_check_true
private theorem target57674 : target (flat 57674) = 19085 := of_decide_eq_true (by kernel_check_true)

private theorem move57675 : moveTest 57675 = true := by kernel_check_true
private theorem target57675 : target (flat 57675) = 19083 := of_decide_eq_true (by kernel_check_true)

private theorem move57676 : moveTest 57676 = true := by kernel_check_true
private theorem target57676 : target (flat 57676) = 19083 := of_decide_eq_true (by kernel_check_true)

private theorem move57677 : moveTest 57677 = true := by kernel_check_true
private theorem target57677 : target (flat 57677) = 19083 := of_decide_eq_true (by kernel_check_true)

private theorem move57678 : moveTest 57678 = true := by kernel_check_true
private theorem target57678 : target (flat 57678) = 19083 := of_decide_eq_true (by kernel_check_true)

private theorem move57679 : moveTest 57679 = true := by kernel_check_true
private theorem target57679 : target (flat 57679) = 19085 := of_decide_eq_true (by kernel_check_true)

private theorem move57680 : moveTest 57680 = true := by kernel_check_true
private theorem target57680 : target (flat 57680) = 19085 := of_decide_eq_true (by kernel_check_true)

theorem moves12 (a : ℕ) (lo : 57665 ≤ a) (hi : a < 57681) :
    CheckedAddress a := by
  have choice : a = 57665 ∨ a = 57666 ∨ a = 57667 ∨ a = 57668 ∨ a = 57669 ∨ a = 57670 ∨ a = 57671 ∨ a = 57672 ∨ a = 57673 ∨ a = 57674 ∨ a = 57675 ∨ a = 57676 ∨ a = 57677 ∨ a = 57678 ∨ a = 57679 ∨ a = 57680 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target57665]
    exact ⟨move57665, price19061⟩
  · unfold CheckedAddress
    rw [target57666]
    exact ⟨move57666, price19061⟩
  · unfold CheckedAddress
    rw [target57667]
    exact ⟨move57667, price19069⟩
  · unfold CheckedAddress
    rw [target57668]
    exact ⟨move57668, price19053⟩
  · unfold CheckedAddress
    rw [target57669]
    exact ⟨move57669, price19051⟩
  · unfold CheckedAddress
    rw [target57670]
    exact ⟨move57670, price19069⟩
  · unfold CheckedAddress
    rw [target57671]
    exact ⟨move57671, price19053⟩
  · unfold CheckedAddress
    rw [target57672]
    exact ⟨move57672, price19051⟩
  · unfold CheckedAddress
    rw [target57673]
    exact ⟨move57673, price19085⟩
  · unfold CheckedAddress
    rw [target57674]
    exact ⟨move57674, price19085⟩
  · unfold CheckedAddress
    rw [target57675]
    exact ⟨move57675, price19083⟩
  · unfold CheckedAddress
    rw [target57676]
    exact ⟨move57676, price19083⟩
  · unfold CheckedAddress
    rw [target57677]
    exact ⟨move57677, price19083⟩
  · unfold CheckedAddress
    rw [target57678]
    exact ⟨move57678, price19083⟩
  · unfold CheckedAddress
    rw [target57679]
    exact ⟨move57679, price19085⟩
  · unfold CheckedAddress
    rw [target57680]
    exact ⟨move57680, price19085⟩

end Levine.RankThreeLowCharts.Chart286
