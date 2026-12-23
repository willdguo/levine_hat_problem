import Levine.RankThreeLowCharts.Chart73SharedShards.Input
import Levine.RankThreeLowCharts.Chart73SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart73SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart73SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart73SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart73SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart73SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart73SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart73SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart73SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart73SharedShards.Prices015

namespace Levine.RankThreeLowCharts.Chart73
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move27655 : moveTest 27655 = true := by kernel_check_true
private theorem target27655 : target (flat 27655) = 6782 := of_decide_eq_true (by kernel_check_true)

private theorem move27656 : moveTest 27656 = true := by kernel_check_true
private theorem target27656 : target (flat 27656) = 6735 := of_decide_eq_true (by kernel_check_true)

private theorem move27657 : moveTest 27657 = true := by kernel_check_true
private theorem target27657 : target (flat 27657) = 6759 := of_decide_eq_true (by kernel_check_true)

private theorem move27658 : moveTest 27658 = true := by kernel_check_true
private theorem target27658 : target (flat 27658) = 6813 := of_decide_eq_true (by kernel_check_true)

private theorem move27659 : moveTest 27659 = true := by kernel_check_true
private theorem target27659 : target (flat 27659) = 6798 := of_decide_eq_true (by kernel_check_true)

private theorem move27660 : moveTest 27660 = true := by kernel_check_true
private theorem target27660 : target (flat 27660) = 6778 := of_decide_eq_true (by kernel_check_true)

private theorem move27661 : moveTest 27661 = true := by kernel_check_true
private theorem target27661 : target (flat 27661) = 6782 := of_decide_eq_true (by kernel_check_true)

private theorem move27662 : moveTest 27662 = true := by kernel_check_true
private theorem target27662 : target (flat 27662) = 6735 := of_decide_eq_true (by kernel_check_true)

private theorem move27663 : moveTest 27663 = true := by kernel_check_true
private theorem target27663 : target (flat 27663) = 6759 := of_decide_eq_true (by kernel_check_true)

private theorem move27664 : moveTest 27664 = true := by kernel_check_true
private theorem target27664 : target (flat 27664) = 6813 := of_decide_eq_true (by kernel_check_true)

private theorem move27665 : moveTest 27665 = true := by kernel_check_true
private theorem target27665 : target (flat 27665) = 6798 := of_decide_eq_true (by kernel_check_true)

private theorem move27666 : moveTest 27666 = true := by kernel_check_true
private theorem target27666 : target (flat 27666) = 6778 := of_decide_eq_true (by kernel_check_true)

private theorem move27667 : moveTest 27667 = true := by kernel_check_true
private theorem target27667 : target (flat 27667) = 6745 := of_decide_eq_true (by kernel_check_true)

private theorem move27668 : moveTest 27668 = true := by kernel_check_true
private theorem target27668 : target (flat 27668) = 6769 := of_decide_eq_true (by kernel_check_true)

private theorem move27669 : moveTest 27669 = true := by kernel_check_true
private theorem target27669 : target (flat 27669) = 6821 := of_decide_eq_true (by kernel_check_true)

private theorem move27670 : moveTest 27670 = true := by kernel_check_true
private theorem target27670 : target (flat 27670) = 6807 := of_decide_eq_true (by kernel_check_true)

theorem moves7 (a : ℕ) (lo : 27655 ≤ a) (hi : a < 27671) :
    CheckedAddress a := by
  have choice : a = 27655 ∨ a = 27656 ∨ a = 27657 ∨ a = 27658 ∨ a = 27659 ∨ a = 27660 ∨ a = 27661 ∨ a = 27662 ∨ a = 27663 ∨ a = 27664 ∨ a = 27665 ∨ a = 27666 ∨ a = 27667 ∨ a = 27668 ∨ a = 27669 ∨ a = 27670 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target27655]
    exact ⟨move27655, price6782⟩
  · unfold CheckedAddress
    rw [target27656]
    exact ⟨move27656, price6735⟩
  · unfold CheckedAddress
    rw [target27657]
    exact ⟨move27657, price6759⟩
  · unfold CheckedAddress
    rw [target27658]
    exact ⟨move27658, price6813⟩
  · unfold CheckedAddress
    rw [target27659]
    exact ⟨move27659, price6798⟩
  · unfold CheckedAddress
    rw [target27660]
    exact ⟨move27660, price6778⟩
  · unfold CheckedAddress
    rw [target27661]
    exact ⟨move27661, price6782⟩
  · unfold CheckedAddress
    rw [target27662]
    exact ⟨move27662, price6735⟩
  · unfold CheckedAddress
    rw [target27663]
    exact ⟨move27663, price6759⟩
  · unfold CheckedAddress
    rw [target27664]
    exact ⟨move27664, price6813⟩
  · unfold CheckedAddress
    rw [target27665]
    exact ⟨move27665, price6798⟩
  · unfold CheckedAddress
    rw [target27666]
    exact ⟨move27666, price6778⟩
  · unfold CheckedAddress
    rw [target27667]
    exact ⟨move27667, price6745⟩
  · unfold CheckedAddress
    rw [target27668]
    exact ⟨move27668, price6769⟩
  · unfold CheckedAddress
    rw [target27669]
    exact ⟨move27669, price6821⟩
  · unfold CheckedAddress
    rw [target27670]
    exact ⟨move27670, price6807⟩

end Levine.RankThreeLowCharts.Chart73
