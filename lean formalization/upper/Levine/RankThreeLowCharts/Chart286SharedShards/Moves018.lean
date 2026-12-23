import Levine.RankThreeLowCharts.Chart286SharedShards.Input
import Levine.RankThreeLowCharts.Chart286SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart286SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart286SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart286SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart286SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart286SharedShards.Prices008

namespace Levine.RankThreeLowCharts.Chart286
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move57761 : moveTest 57761 = true := by kernel_check_true
private theorem target57761 : target (flat 57761) = 19074 := of_decide_eq_true (by kernel_check_true)

private theorem move57762 : moveTest 57762 = true := by kernel_check_true
private theorem target57762 : target (flat 57762) = 19074 := of_decide_eq_true (by kernel_check_true)

private theorem move57763 : moveTest 57763 = true := by kernel_check_true
private theorem target57763 : target (flat 57763) = 19076 := of_decide_eq_true (by kernel_check_true)

private theorem move57764 : moveTest 57764 = true := by kernel_check_true
private theorem target57764 : target (flat 57764) = 19076 := of_decide_eq_true (by kernel_check_true)

private theorem move57765 : moveTest 57765 = true := by kernel_check_true
private theorem target57765 : target (flat 57765) = 19060 := of_decide_eq_true (by kernel_check_true)

private theorem move57766 : moveTest 57766 = true := by kernel_check_true
private theorem target57766 : target (flat 57766) = 19060 := of_decide_eq_true (by kernel_check_true)

private theorem move57767 : moveTest 57767 = true := by kernel_check_true
private theorem target57767 : target (flat 57767) = 19080 := of_decide_eq_true (by kernel_check_true)

private theorem move57768 : moveTest 57768 = true := by kernel_check_true
private theorem target57768 : target (flat 57768) = 19080 := of_decide_eq_true (by kernel_check_true)

private theorem move57769 : moveTest 57769 = true := by kernel_check_true
private theorem target57769 : target (flat 57769) = 19078 := of_decide_eq_true (by kernel_check_true)

private theorem move57770 : moveTest 57770 = true := by kernel_check_true
private theorem target57770 : target (flat 57770) = 19078 := of_decide_eq_true (by kernel_check_true)

private theorem move57771 : moveTest 57771 = true := by kernel_check_true
private theorem target57771 : target (flat 57771) = 19039 := of_decide_eq_true (by kernel_check_true)

private theorem move57772 : moveTest 57772 = true := by kernel_check_true
private theorem target57772 : target (flat 57772) = 19039 := of_decide_eq_true (by kernel_check_true)

private theorem move57773 : moveTest 57773 = true := by kernel_check_true
private theorem target57773 : target (flat 57773) = 19034 := of_decide_eq_true (by kernel_check_true)

private theorem move57774 : moveTest 57774 = true := by kernel_check_true
private theorem target57774 : target (flat 57774) = 19046 := of_decide_eq_true (by kernel_check_true)

private theorem move57775 : moveTest 57775 = true := by kernel_check_true
private theorem target57775 : target (flat 57775) = 19034 := of_decide_eq_true (by kernel_check_true)

private theorem move57776 : moveTest 57776 = true := by kernel_check_true
private theorem target57776 : target (flat 57776) = 19046 := of_decide_eq_true (by kernel_check_true)

theorem moves18 (a : ℕ) (lo : 57761 ≤ a) (hi : a < 57777) :
    CheckedAddress a := by
  have choice : a = 57761 ∨ a = 57762 ∨ a = 57763 ∨ a = 57764 ∨ a = 57765 ∨ a = 57766 ∨ a = 57767 ∨ a = 57768 ∨ a = 57769 ∨ a = 57770 ∨ a = 57771 ∨ a = 57772 ∨ a = 57773 ∨ a = 57774 ∨ a = 57775 ∨ a = 57776 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target57761]
    exact ⟨move57761, price19074⟩
  · unfold CheckedAddress
    rw [target57762]
    exact ⟨move57762, price19074⟩
  · unfold CheckedAddress
    rw [target57763]
    exact ⟨move57763, price19076⟩
  · unfold CheckedAddress
    rw [target57764]
    exact ⟨move57764, price19076⟩
  · unfold CheckedAddress
    rw [target57765]
    exact ⟨move57765, price19060⟩
  · unfold CheckedAddress
    rw [target57766]
    exact ⟨move57766, price19060⟩
  · unfold CheckedAddress
    rw [target57767]
    exact ⟨move57767, price19080⟩
  · unfold CheckedAddress
    rw [target57768]
    exact ⟨move57768, price19080⟩
  · unfold CheckedAddress
    rw [target57769]
    exact ⟨move57769, price19078⟩
  · unfold CheckedAddress
    rw [target57770]
    exact ⟨move57770, price19078⟩
  · unfold CheckedAddress
    rw [target57771]
    exact ⟨move57771, price19039⟩
  · unfold CheckedAddress
    rw [target57772]
    exact ⟨move57772, price19039⟩
  · unfold CheckedAddress
    rw [target57773]
    exact ⟨move57773, price19034⟩
  · unfold CheckedAddress
    rw [target57774]
    exact ⟨move57774, price19046⟩
  · unfold CheckedAddress
    rw [target57775]
    exact ⟨move57775, price19034⟩
  · unfold CheckedAddress
    rw [target57776]
    exact ⟨move57776, price19046⟩

end Levine.RankThreeLowCharts.Chart286
