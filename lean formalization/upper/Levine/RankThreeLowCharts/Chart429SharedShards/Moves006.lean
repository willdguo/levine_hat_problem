import Levine.RankThreeLowCharts.Chart429SharedShards.Input
import Levine.RankThreeLowCharts.Chart429SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart429SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart429SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart429SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart429SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart429SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart429SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart429SharedShards.Prices007

namespace Levine.RankThreeLowCharts.Chart429
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move68763 : moveTest 68763 = true := by kernel_check_true
private theorem target68763 : target (flat 68763) = 24151 := of_decide_eq_true (by kernel_check_true)

private theorem move68764 : moveTest 68764 = true := by kernel_check_true
private theorem target68764 : target (flat 68764) = 24139 := of_decide_eq_true (by kernel_check_true)

private theorem move68765 : moveTest 68765 = true := by kernel_check_true
private theorem target68765 : target (flat 68765) = 24157 := of_decide_eq_true (by kernel_check_true)

private theorem move68766 : moveTest 68766 = true := by kernel_check_true
private theorem target68766 : target (flat 68766) = 24112 := of_decide_eq_true (by kernel_check_true)

private theorem move68767 : moveTest 68767 = true := by kernel_check_true
private theorem target68767 : target (flat 68767) = 24111 := of_decide_eq_true (by kernel_check_true)

private theorem move68768 : moveTest 68768 = true := by kernel_check_true
private theorem target68768 : target (flat 68768) = 24119 := of_decide_eq_true (by kernel_check_true)

private theorem move68769 : moveTest 68769 = true := by kernel_check_true
private theorem target68769 : target (flat 68769) = 24141 := of_decide_eq_true (by kernel_check_true)

private theorem move68770 : moveTest 68770 = true := by kernel_check_true
private theorem target68770 : target (flat 68770) = 24144 := of_decide_eq_true (by kernel_check_true)

private theorem move68771 : moveTest 68771 = true := by kernel_check_true
private theorem target68771 : target (flat 68771) = 24143 := of_decide_eq_true (by kernel_check_true)

private theorem move68772 : moveTest 68772 = true := by kernel_check_true
private theorem target68772 : target (flat 68772) = 24125 := of_decide_eq_true (by kernel_check_true)

private theorem move68773 : moveTest 68773 = true := by kernel_check_true
private theorem target68773 : target (flat 68773) = 24133 := of_decide_eq_true (by kernel_check_true)

private theorem move68774 : moveTest 68774 = true := by kernel_check_true
private theorem target68774 : target (flat 68774) = 24114 := of_decide_eq_true (by kernel_check_true)

private theorem move68775 : moveTest 68775 = true := by kernel_check_true
private theorem target68775 : target (flat 68775) = 24150 := of_decide_eq_true (by kernel_check_true)

private theorem move68776 : moveTest 68776 = true := by kernel_check_true
private theorem target68776 : target (flat 68776) = 24115 := of_decide_eq_true (by kernel_check_true)

private theorem move68777 : moveTest 68777 = true := by kernel_check_true
private theorem target68777 : target (flat 68777) = 24138 := of_decide_eq_true (by kernel_check_true)

private theorem move68778 : moveTest 68778 = true := by kernel_check_true
private theorem target68778 : target (flat 68778) = 24156 := of_decide_eq_true (by kernel_check_true)

theorem moves6 (a : ℕ) (lo : 68763 ≤ a) (hi : a < 68779) :
    CheckedAddress a := by
  have choice : a = 68763 ∨ a = 68764 ∨ a = 68765 ∨ a = 68766 ∨ a = 68767 ∨ a = 68768 ∨ a = 68769 ∨ a = 68770 ∨ a = 68771 ∨ a = 68772 ∨ a = 68773 ∨ a = 68774 ∨ a = 68775 ∨ a = 68776 ∨ a = 68777 ∨ a = 68778 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target68763]
    exact ⟨move68763, price24151⟩
  · unfold CheckedAddress
    rw [target68764]
    exact ⟨move68764, price24139⟩
  · unfold CheckedAddress
    rw [target68765]
    exact ⟨move68765, price24157⟩
  · unfold CheckedAddress
    rw [target68766]
    exact ⟨move68766, price24112⟩
  · unfold CheckedAddress
    rw [target68767]
    exact ⟨move68767, price24111⟩
  · unfold CheckedAddress
    rw [target68768]
    exact ⟨move68768, price24119⟩
  · unfold CheckedAddress
    rw [target68769]
    exact ⟨move68769, price24141⟩
  · unfold CheckedAddress
    rw [target68770]
    exact ⟨move68770, price24144⟩
  · unfold CheckedAddress
    rw [target68771]
    exact ⟨move68771, price24143⟩
  · unfold CheckedAddress
    rw [target68772]
    exact ⟨move68772, price24125⟩
  · unfold CheckedAddress
    rw [target68773]
    exact ⟨move68773, price24133⟩
  · unfold CheckedAddress
    rw [target68774]
    exact ⟨move68774, price24114⟩
  · unfold CheckedAddress
    rw [target68775]
    exact ⟨move68775, price24150⟩
  · unfold CheckedAddress
    rw [target68776]
    exact ⟨move68776, price24115⟩
  · unfold CheckedAddress
    rw [target68777]
    exact ⟨move68777, price24138⟩
  · unfold CheckedAddress
    rw [target68778]
    exact ⟨move68778, price24156⟩

end Levine.RankThreeLowCharts.Chart429
