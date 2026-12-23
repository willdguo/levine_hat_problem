import Levine.RankThreeLowCharts.Chart306SharedShards.Input
import Levine.RankThreeLowCharts.Chart306SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart306SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart306SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart306SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart306SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart306SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart306SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart306SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart306SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart306SharedShards.Prices015

namespace Levine.RankThreeLowCharts.Chart306
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move59762 : moveTest 59762 = true := by kernel_check_true
private theorem target59762 : target (flat 59762) = 19810 := of_decide_eq_true (by kernel_check_true)

private theorem move59763 : moveTest 59763 = true := by kernel_check_true
private theorem target59763 : target (flat 59763) = 19825 := of_decide_eq_true (by kernel_check_true)

private theorem move59764 : moveTest 59764 = true := by kernel_check_true
private theorem target59764 : target (flat 59764) = 19813 := of_decide_eq_true (by kernel_check_true)

private theorem move59765 : moveTest 59765 = true := by kernel_check_true
private theorem target59765 : target (flat 59765) = 19868 := of_decide_eq_true (by kernel_check_true)

private theorem move59766 : moveTest 59766 = true := by kernel_check_true
private theorem target59766 : target (flat 59766) = 19852 := of_decide_eq_true (by kernel_check_true)

private theorem move59767 : moveTest 59767 = true := by kernel_check_true
private theorem target59767 : target (flat 59767) = 19879 := of_decide_eq_true (by kernel_check_true)

private theorem move59768 : moveTest 59768 = true := by kernel_check_true
private theorem target59768 : target (flat 59768) = 19868 := of_decide_eq_true (by kernel_check_true)

private theorem move59769 : moveTest 59769 = true := by kernel_check_true
private theorem target59769 : target (flat 59769) = 19857 := of_decide_eq_true (by kernel_check_true)

private theorem move59770 : moveTest 59770 = true := by kernel_check_true
private theorem target59770 : target (flat 59770) = 19850 := of_decide_eq_true (by kernel_check_true)

private theorem move59771 : moveTest 59771 = true := by kernel_check_true
private theorem target59771 : target (flat 59771) = 19903 := of_decide_eq_true (by kernel_check_true)

private theorem move59772 : moveTest 59772 = true := by kernel_check_true
private theorem target59772 : target (flat 59772) = 19877 := of_decide_eq_true (by kernel_check_true)

private theorem move59773 : moveTest 59773 = true := by kernel_check_true
private theorem target59773 : target (flat 59773) = 19844 := of_decide_eq_true (by kernel_check_true)

private theorem move59774 : moveTest 59774 = true := by kernel_check_true
private theorem target59774 : target (flat 59774) = 19893 := of_decide_eq_true (by kernel_check_true)

private theorem move59775 : moveTest 59775 = true := by kernel_check_true
private theorem target59775 : target (flat 59775) = 19866 := of_decide_eq_true (by kernel_check_true)

private theorem move59776 : moveTest 59776 = true := by kernel_check_true
private theorem target59776 : target (flat 59776) = 19850 := of_decide_eq_true (by kernel_check_true)

private theorem move59777 : moveTest 59777 = true := by kernel_check_true
private theorem target59777 : target (flat 59777) = 19903 := of_decide_eq_true (by kernel_check_true)

theorem moves4 (a : ℕ) (lo : 59762 ≤ a) (hi : a < 59778) :
    CheckedAddress a := by
  have choice : a = 59762 ∨ a = 59763 ∨ a = 59764 ∨ a = 59765 ∨ a = 59766 ∨ a = 59767 ∨ a = 59768 ∨ a = 59769 ∨ a = 59770 ∨ a = 59771 ∨ a = 59772 ∨ a = 59773 ∨ a = 59774 ∨ a = 59775 ∨ a = 59776 ∨ a = 59777 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target59762]
    exact ⟨move59762, price19810⟩
  · unfold CheckedAddress
    rw [target59763]
    exact ⟨move59763, price19825⟩
  · unfold CheckedAddress
    rw [target59764]
    exact ⟨move59764, price19813⟩
  · unfold CheckedAddress
    rw [target59765]
    exact ⟨move59765, price19868⟩
  · unfold CheckedAddress
    rw [target59766]
    exact ⟨move59766, price19852⟩
  · unfold CheckedAddress
    rw [target59767]
    exact ⟨move59767, price19879⟩
  · unfold CheckedAddress
    rw [target59768]
    exact ⟨move59768, price19868⟩
  · unfold CheckedAddress
    rw [target59769]
    exact ⟨move59769, price19857⟩
  · unfold CheckedAddress
    rw [target59770]
    exact ⟨move59770, price19850⟩
  · unfold CheckedAddress
    rw [target59771]
    exact ⟨move59771, price19903⟩
  · unfold CheckedAddress
    rw [target59772]
    exact ⟨move59772, price19877⟩
  · unfold CheckedAddress
    rw [target59773]
    exact ⟨move59773, price19844⟩
  · unfold CheckedAddress
    rw [target59774]
    exact ⟨move59774, price19893⟩
  · unfold CheckedAddress
    rw [target59775]
    exact ⟨move59775, price19866⟩
  · unfold CheckedAddress
    rw [target59776]
    exact ⟨move59776, price19850⟩
  · unfold CheckedAddress
    rw [target59777]
    exact ⟨move59777, price19903⟩

end Levine.RankThreeLowCharts.Chart306
