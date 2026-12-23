import Levine.RankThreeLowCharts.Chart637SharedShards.Input
import Levine.RankThreeLowCharts.Chart637SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart637SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart637SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart637SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart637SharedShards.Prices012

namespace Levine.RankThreeLowCharts.Chart637
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move88765 : moveTest 88765 = true := by kernel_check_true
private theorem target88765 : target (flat 88765) = 36154 := of_decide_eq_true (by kernel_check_true)

private theorem move88766 : moveTest 88766 = true := by kernel_check_true
private theorem target88766 : target (flat 88766) = 36150 := of_decide_eq_true (by kernel_check_true)

private theorem move88767 : moveTest 88767 = true := by kernel_check_true
private theorem target88767 : target (flat 88767) = 36154 := of_decide_eq_true (by kernel_check_true)

private theorem move88768 : moveTest 88768 = true := by kernel_check_true
private theorem target88768 : target (flat 88768) = 36151 := of_decide_eq_true (by kernel_check_true)

private theorem move88769 : moveTest 88769 = true := by kernel_check_true
private theorem target88769 : target (flat 88769) = 36156 := of_decide_eq_true (by kernel_check_true)

private theorem move88770 : moveTest 88770 = true := by kernel_check_true
private theorem target88770 : target (flat 88770) = 36155 := of_decide_eq_true (by kernel_check_true)

private theorem move88771 : moveTest 88771 = true := by kernel_check_true
private theorem target88771 : target (flat 88771) = 36126 := of_decide_eq_true (by kernel_check_true)

private theorem move88772 : moveTest 88772 = true := by kernel_check_true
private theorem target88772 : target (flat 88772) = 36189 := of_decide_eq_true (by kernel_check_true)

private theorem move88773 : moveTest 88773 = true := by kernel_check_true
private theorem target88773 : target (flat 88773) = 36185 := of_decide_eq_true (by kernel_check_true)

private theorem move88774 : moveTest 88774 = true := by kernel_check_true
private theorem target88774 : target (flat 88774) = 36190 := of_decide_eq_true (by kernel_check_true)

private theorem move88775 : moveTest 88775 = true := by kernel_check_true
private theorem target88775 : target (flat 88775) = 36155 := of_decide_eq_true (by kernel_check_true)

private theorem move88776 : moveTest 88776 = true := by kernel_check_true
private theorem target88776 : target (flat 88776) = 36156 := of_decide_eq_true (by kernel_check_true)

private theorem move88777 : moveTest 88777 = true := by kernel_check_true
private theorem target88777 : target (flat 88777) = 36126 := of_decide_eq_true (by kernel_check_true)

private theorem move88778 : moveTest 88778 = true := by kernel_check_true
private theorem target88778 : target (flat 88778) = 36190 := of_decide_eq_true (by kernel_check_true)

private theorem move88779 : moveTest 88779 = true := by kernel_check_true
private theorem target88779 : target (flat 88779) = 36184 := of_decide_eq_true (by kernel_check_true)

private theorem move88780 : moveTest 88780 = true := by kernel_check_true
private theorem target88780 : target (flat 88780) = 36189 := of_decide_eq_true (by kernel_check_true)

theorem moves8 (a : ℕ) (lo : 88765 ≤ a) (hi : a < 88781) :
    CheckedAddress a := by
  have choice : a = 88765 ∨ a = 88766 ∨ a = 88767 ∨ a = 88768 ∨ a = 88769 ∨ a = 88770 ∨ a = 88771 ∨ a = 88772 ∨ a = 88773 ∨ a = 88774 ∨ a = 88775 ∨ a = 88776 ∨ a = 88777 ∨ a = 88778 ∨ a = 88779 ∨ a = 88780 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target88765]
    exact ⟨move88765, price36154⟩
  · unfold CheckedAddress
    rw [target88766]
    exact ⟨move88766, price36150⟩
  · unfold CheckedAddress
    rw [target88767]
    exact ⟨move88767, price36154⟩
  · unfold CheckedAddress
    rw [target88768]
    exact ⟨move88768, price36151⟩
  · unfold CheckedAddress
    rw [target88769]
    exact ⟨move88769, price36156⟩
  · unfold CheckedAddress
    rw [target88770]
    exact ⟨move88770, price36155⟩
  · unfold CheckedAddress
    rw [target88771]
    exact ⟨move88771, price36126⟩
  · unfold CheckedAddress
    rw [target88772]
    exact ⟨move88772, price36189⟩
  · unfold CheckedAddress
    rw [target88773]
    exact ⟨move88773, price36185⟩
  · unfold CheckedAddress
    rw [target88774]
    exact ⟨move88774, price36190⟩
  · unfold CheckedAddress
    rw [target88775]
    exact ⟨move88775, price36155⟩
  · unfold CheckedAddress
    rw [target88776]
    exact ⟨move88776, price36156⟩
  · unfold CheckedAddress
    rw [target88777]
    exact ⟨move88777, price36126⟩
  · unfold CheckedAddress
    rw [target88778]
    exact ⟨move88778, price36190⟩
  · unfold CheckedAddress
    rw [target88779]
    exact ⟨move88779, price36184⟩
  · unfold CheckedAddress
    rw [target88780]
    exact ⟨move88780, price36189⟩

end Levine.RankThreeLowCharts.Chart637
