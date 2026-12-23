import Levine.RankThreeLowCharts.Chart73SharedShards.Input
import Levine.RankThreeLowCharts.Chart73SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart73SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart73SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart73SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart73SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart73SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart73SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart73SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart73SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart73SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart73SharedShards.Prices015
import Levine.RankThreeLowCharts.Chart73SharedShards.Prices017

namespace Levine.RankThreeLowCharts.Chart73
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move27687 : moveTest 27687 = true := by kernel_check_true
private theorem target27687 : target (flat 27687) = 6728 := of_decide_eq_true (by kernel_check_true)

private theorem move27688 : moveTest 27688 = true := by kernel_check_true
private theorem target27688 : target (flat 27688) = 6732 := of_decide_eq_true (by kernel_check_true)

private theorem move27689 : moveTest 27689 = true := by kernel_check_true
private theorem target27689 : target (flat 27689) = 6756 := of_decide_eq_true (by kernel_check_true)

private theorem move27690 : moveTest 27690 = true := by kernel_check_true
private theorem target27690 : target (flat 27690) = 6752 := of_decide_eq_true (by kernel_check_true)

private theorem move27691 : moveTest 27691 = true := by kernel_check_true
private theorem target27691 : target (flat 27691) = 6742 := of_decide_eq_true (by kernel_check_true)

private theorem move27692 : moveTest 27692 = true := by kernel_check_true
private theorem target27692 : target (flat 27692) = 6766 := of_decide_eq_true (by kernel_check_true)

private theorem move27693 : moveTest 27693 = true := by kernel_check_true
private theorem target27693 : target (flat 27693) = 6776 := of_decide_eq_true (by kernel_check_true)

private theorem move27694 : moveTest 27694 = true := by kernel_check_true
private theorem target27694 : target (flat 27694) = 6828 := of_decide_eq_true (by kernel_check_true)

private theorem move27695 : moveTest 27695 = true := by kernel_check_true
private theorem target27695 : target (flat 27695) = 6819 := of_decide_eq_true (by kernel_check_true)

private theorem move27696 : moveTest 27696 = true := by kernel_check_true
private theorem target27696 : target (flat 27696) = 6804 := of_decide_eq_true (by kernel_check_true)

private theorem move27697 : moveTest 27697 = true := by kernel_check_true
private theorem target27697 : target (flat 27697) = 6792 := of_decide_eq_true (by kernel_check_true)

private theorem move27698 : moveTest 27698 = true := by kernel_check_true
private theorem target27698 : target (flat 27698) = 6743 := of_decide_eq_true (by kernel_check_true)

private theorem move27699 : moveTest 27699 = true := by kernel_check_true
private theorem target27699 : target (flat 27699) = 6767 := of_decide_eq_true (by kernel_check_true)

private theorem move27700 : moveTest 27700 = true := by kernel_check_true
private theorem target27700 : target (flat 27700) = 6820 := of_decide_eq_true (by kernel_check_true)

private theorem move27701 : moveTest 27701 = true := by kernel_check_true
private theorem target27701 : target (flat 27701) = 6805 := of_decide_eq_true (by kernel_check_true)

private theorem move27702 : moveTest 27702 = true := by kernel_check_true
private theorem target27702 : target (flat 27702) = 6788 := of_decide_eq_true (by kernel_check_true)

theorem moves9 (a : ℕ) (lo : 27687 ≤ a) (hi : a < 27703) :
    CheckedAddress a := by
  have choice : a = 27687 ∨ a = 27688 ∨ a = 27689 ∨ a = 27690 ∨ a = 27691 ∨ a = 27692 ∨ a = 27693 ∨ a = 27694 ∨ a = 27695 ∨ a = 27696 ∨ a = 27697 ∨ a = 27698 ∨ a = 27699 ∨ a = 27700 ∨ a = 27701 ∨ a = 27702 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target27687]
    exact ⟨move27687, price6728⟩
  · unfold CheckedAddress
    rw [target27688]
    exact ⟨move27688, price6732⟩
  · unfold CheckedAddress
    rw [target27689]
    exact ⟨move27689, price6756⟩
  · unfold CheckedAddress
    rw [target27690]
    exact ⟨move27690, price6752⟩
  · unfold CheckedAddress
    rw [target27691]
    exact ⟨move27691, price6742⟩
  · unfold CheckedAddress
    rw [target27692]
    exact ⟨move27692, price6766⟩
  · unfold CheckedAddress
    rw [target27693]
    exact ⟨move27693, price6776⟩
  · unfold CheckedAddress
    rw [target27694]
    exact ⟨move27694, price6828⟩
  · unfold CheckedAddress
    rw [target27695]
    exact ⟨move27695, price6819⟩
  · unfold CheckedAddress
    rw [target27696]
    exact ⟨move27696, price6804⟩
  · unfold CheckedAddress
    rw [target27697]
    exact ⟨move27697, price6792⟩
  · unfold CheckedAddress
    rw [target27698]
    exact ⟨move27698, price6743⟩
  · unfold CheckedAddress
    rw [target27699]
    exact ⟨move27699, price6767⟩
  · unfold CheckedAddress
    rw [target27700]
    exact ⟨move27700, price6820⟩
  · unfold CheckedAddress
    rw [target27701]
    exact ⟨move27701, price6805⟩
  · unfold CheckedAddress
    rw [target27702]
    exact ⟨move27702, price6788⟩

end Levine.RankThreeLowCharts.Chart73
