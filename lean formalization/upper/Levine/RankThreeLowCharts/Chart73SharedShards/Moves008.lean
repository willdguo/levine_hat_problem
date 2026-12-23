import Levine.RankThreeLowCharts.Chart73SharedShards.Input
import Levine.RankThreeLowCharts.Chart73SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart73SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart73SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart73SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart73SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart73SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart73SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart73SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart73SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart73SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart73SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart73SharedShards.Prices015
import Levine.RankThreeLowCharts.Chart73SharedShards.Prices017

namespace Levine.RankThreeLowCharts.Chart73
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move27671 : moveTest 27671 = true := by kernel_check_true
private theorem target27671 : target (flat 27671) = 6791 := of_decide_eq_true (by kernel_check_true)

private theorem move27672 : moveTest 27672 = true := by kernel_check_true
private theorem target27672 : target (flat 27672) = 6728 := of_decide_eq_true (by kernel_check_true)

private theorem move27673 : moveTest 27673 = true := by kernel_check_true
private theorem target27673 : target (flat 27673) = 6732 := of_decide_eq_true (by kernel_check_true)

private theorem move27674 : moveTest 27674 = true := by kernel_check_true
private theorem target27674 : target (flat 27674) = 6756 := of_decide_eq_true (by kernel_check_true)

private theorem move27675 : moveTest 27675 = true := by kernel_check_true
private theorem target27675 : target (flat 27675) = 6752 := of_decide_eq_true (by kernel_check_true)

private theorem move27676 : moveTest 27676 = true := by kernel_check_true
private theorem target27676 : target (flat 27676) = 6742 := of_decide_eq_true (by kernel_check_true)

private theorem move27677 : moveTest 27677 = true := by kernel_check_true
private theorem target27677 : target (flat 27677) = 6766 := of_decide_eq_true (by kernel_check_true)

private theorem move27678 : moveTest 27678 = true := by kernel_check_true
private theorem target27678 : target (flat 27678) = 6776 := of_decide_eq_true (by kernel_check_true)

private theorem move27679 : moveTest 27679 = true := by kernel_check_true
private theorem target27679 : target (flat 27679) = 6828 := of_decide_eq_true (by kernel_check_true)

private theorem move27680 : moveTest 27680 = true := by kernel_check_true
private theorem target27680 : target (flat 27680) = 6819 := of_decide_eq_true (by kernel_check_true)

private theorem move27681 : moveTest 27681 = true := by kernel_check_true
private theorem target27681 : target (flat 27681) = 6804 := of_decide_eq_true (by kernel_check_true)

private theorem move27682 : moveTest 27682 = true := by kernel_check_true
private theorem target27682 : target (flat 27682) = 6745 := of_decide_eq_true (by kernel_check_true)

private theorem move27683 : moveTest 27683 = true := by kernel_check_true
private theorem target27683 : target (flat 27683) = 6769 := of_decide_eq_true (by kernel_check_true)

private theorem move27684 : moveTest 27684 = true := by kernel_check_true
private theorem target27684 : target (flat 27684) = 6821 := of_decide_eq_true (by kernel_check_true)

private theorem move27685 : moveTest 27685 = true := by kernel_check_true
private theorem target27685 : target (flat 27685) = 6807 := of_decide_eq_true (by kernel_check_true)

private theorem move27686 : moveTest 27686 = true := by kernel_check_true
private theorem target27686 : target (flat 27686) = 6791 := of_decide_eq_true (by kernel_check_true)

theorem moves8 (a : ℕ) (lo : 27671 ≤ a) (hi : a < 27687) :
    CheckedAddress a := by
  have choice : a = 27671 ∨ a = 27672 ∨ a = 27673 ∨ a = 27674 ∨ a = 27675 ∨ a = 27676 ∨ a = 27677 ∨ a = 27678 ∨ a = 27679 ∨ a = 27680 ∨ a = 27681 ∨ a = 27682 ∨ a = 27683 ∨ a = 27684 ∨ a = 27685 ∨ a = 27686 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target27671]
    exact ⟨move27671, price6791⟩
  · unfold CheckedAddress
    rw [target27672]
    exact ⟨move27672, price6728⟩
  · unfold CheckedAddress
    rw [target27673]
    exact ⟨move27673, price6732⟩
  · unfold CheckedAddress
    rw [target27674]
    exact ⟨move27674, price6756⟩
  · unfold CheckedAddress
    rw [target27675]
    exact ⟨move27675, price6752⟩
  · unfold CheckedAddress
    rw [target27676]
    exact ⟨move27676, price6742⟩
  · unfold CheckedAddress
    rw [target27677]
    exact ⟨move27677, price6766⟩
  · unfold CheckedAddress
    rw [target27678]
    exact ⟨move27678, price6776⟩
  · unfold CheckedAddress
    rw [target27679]
    exact ⟨move27679, price6828⟩
  · unfold CheckedAddress
    rw [target27680]
    exact ⟨move27680, price6819⟩
  · unfold CheckedAddress
    rw [target27681]
    exact ⟨move27681, price6804⟩
  · unfold CheckedAddress
    rw [target27682]
    exact ⟨move27682, price6745⟩
  · unfold CheckedAddress
    rw [target27683]
    exact ⟨move27683, price6769⟩
  · unfold CheckedAddress
    rw [target27684]
    exact ⟨move27684, price6821⟩
  · unfold CheckedAddress
    rw [target27685]
    exact ⟨move27685, price6807⟩
  · unfold CheckedAddress
    rw [target27686]
    exact ⟨move27686, price6791⟩

end Levine.RankThreeLowCharts.Chart73
