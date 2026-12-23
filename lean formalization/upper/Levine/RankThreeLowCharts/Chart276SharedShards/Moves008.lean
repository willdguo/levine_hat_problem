import Levine.RankThreeLowCharts.Chart276SharedShards.Input
import Levine.RankThreeLowCharts.Chart276SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart276SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart276SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart276SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart276SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart276SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart276SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart276SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart276SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart276SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart276SharedShards.Prices013

namespace Levine.RankThreeLowCharts.Chart276
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move56667 : moveTest 56667 = true := by kernel_check_true
private theorem target56667 : target (flat 56667) = 18732 := of_decide_eq_true (by kernel_check_true)

private theorem move56668 : moveTest 56668 = true := by kernel_check_true
private theorem target56668 : target (flat 56668) = 18719 := of_decide_eq_true (by kernel_check_true)

private theorem move56669 : moveTest 56669 = true := by kernel_check_true
private theorem target56669 : target (flat 56669) = 18773 := of_decide_eq_true (by kernel_check_true)

private theorem move56670 : moveTest 56670 = true := by kernel_check_true
private theorem target56670 : target (flat 56670) = 18762 := of_decide_eq_true (by kernel_check_true)

private theorem move56671 : moveTest 56671 = true := by kernel_check_true
private theorem target56671 : target (flat 56671) = 18787 := of_decide_eq_true (by kernel_check_true)

private theorem move56672 : moveTest 56672 = true := by kernel_check_true
private theorem target56672 : target (flat 56672) = 18777 := of_decide_eq_true (by kernel_check_true)

private theorem move56673 : moveTest 56673 = true := by kernel_check_true
private theorem target56673 : target (flat 56673) = 18768 := of_decide_eq_true (by kernel_check_true)

private theorem move56674 : moveTest 56674 = true := by kernel_check_true
private theorem target56674 : target (flat 56674) = 18709 := of_decide_eq_true (by kernel_check_true)

private theorem move56675 : moveTest 56675 = true := by kernel_check_true
private theorem target56675 : target (flat 56675) = 18739 := of_decide_eq_true (by kernel_check_true)

private theorem move56676 : moveTest 56676 = true := by kernel_check_true
private theorem target56676 : target (flat 56676) = 18731 := of_decide_eq_true (by kernel_check_true)

private theorem move56677 : moveTest 56677 = true := by kernel_check_true
private theorem target56677 : target (flat 56677) = 18734 := of_decide_eq_true (by kernel_check_true)

private theorem move56678 : moveTest 56678 = true := by kernel_check_true
private theorem target56678 : target (flat 56678) = 18741 := of_decide_eq_true (by kernel_check_true)

private theorem move56679 : moveTest 56679 = true := by kernel_check_true
private theorem target56679 : target (flat 56679) = 18722 := of_decide_eq_true (by kernel_check_true)

private theorem move56680 : moveTest 56680 = true := by kernel_check_true
private theorem target56680 : target (flat 56680) = 18775 := of_decide_eq_true (by kernel_check_true)

private theorem move56681 : moveTest 56681 = true := by kernel_check_true
private theorem target56681 : target (flat 56681) = 18761 := of_decide_eq_true (by kernel_check_true)

private theorem move56682 : moveTest 56682 = true := by kernel_check_true
private theorem target56682 : target (flat 56682) = 18737 := of_decide_eq_true (by kernel_check_true)

theorem moves8 (a : ℕ) (lo : 56667 ≤ a) (hi : a < 56683) :
    CheckedAddress a := by
  have choice : a = 56667 ∨ a = 56668 ∨ a = 56669 ∨ a = 56670 ∨ a = 56671 ∨ a = 56672 ∨ a = 56673 ∨ a = 56674 ∨ a = 56675 ∨ a = 56676 ∨ a = 56677 ∨ a = 56678 ∨ a = 56679 ∨ a = 56680 ∨ a = 56681 ∨ a = 56682 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target56667]
    exact ⟨move56667, price18732⟩
  · unfold CheckedAddress
    rw [target56668]
    exact ⟨move56668, price18719⟩
  · unfold CheckedAddress
    rw [target56669]
    exact ⟨move56669, price18773⟩
  · unfold CheckedAddress
    rw [target56670]
    exact ⟨move56670, price18762⟩
  · unfold CheckedAddress
    rw [target56671]
    exact ⟨move56671, price18787⟩
  · unfold CheckedAddress
    rw [target56672]
    exact ⟨move56672, price18777⟩
  · unfold CheckedAddress
    rw [target56673]
    exact ⟨move56673, price18768⟩
  · unfold CheckedAddress
    rw [target56674]
    exact ⟨move56674, price18709⟩
  · unfold CheckedAddress
    rw [target56675]
    exact ⟨move56675, price18739⟩
  · unfold CheckedAddress
    rw [target56676]
    exact ⟨move56676, price18731⟩
  · unfold CheckedAddress
    rw [target56677]
    exact ⟨move56677, price18734⟩
  · unfold CheckedAddress
    rw [target56678]
    exact ⟨move56678, price18741⟩
  · unfold CheckedAddress
    rw [target56679]
    exact ⟨move56679, price18722⟩
  · unfold CheckedAddress
    rw [target56680]
    exact ⟨move56680, price18775⟩
  · unfold CheckedAddress
    rw [target56681]
    exact ⟨move56681, price18761⟩
  · unfold CheckedAddress
    rw [target56682]
    exact ⟨move56682, price18737⟩

end Levine.RankThreeLowCharts.Chart276
