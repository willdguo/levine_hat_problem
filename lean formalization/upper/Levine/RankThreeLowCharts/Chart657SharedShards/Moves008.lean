import Levine.RankThreeLowCharts.Chart657SharedShards.Input
import Levine.RankThreeLowCharts.Chart657SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart657SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart657SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart657SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart657SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart657SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart657SharedShards.Prices018

namespace Levine.RankThreeLowCharts.Chart657
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move89657 : moveTest 89657 = true := by kernel_check_true
private theorem target89657 : target (flat 89657) = 36696 := of_decide_eq_true (by kernel_check_true)

private theorem move89658 : moveTest 89658 = true := by kernel_check_true
private theorem target89658 : target (flat 89658) = 36682 := of_decide_eq_true (by kernel_check_true)

private theorem move89659 : moveTest 89659 = true := by kernel_check_true
private theorem target89659 : target (flat 89659) = 36665 := of_decide_eq_true (by kernel_check_true)

private theorem move89660 : moveTest 89660 = true := by kernel_check_true
private theorem target89660 : target (flat 89660) = 36678 := of_decide_eq_true (by kernel_check_true)

private theorem move89661 : moveTest 89661 = true := by kernel_check_true
private theorem target89661 : target (flat 89661) = 36680 := of_decide_eq_true (by kernel_check_true)

private theorem move89662 : moveTest 89662 = true := by kernel_check_true
private theorem target89662 : target (flat 89662) = 36670 := of_decide_eq_true (by kernel_check_true)

private theorem move89663 : moveTest 89663 = true := by kernel_check_true
private theorem target89663 : target (flat 89663) = 36673 := of_decide_eq_true (by kernel_check_true)

private theorem move89664 : moveTest 89664 = true := by kernel_check_true
private theorem target89664 : target (flat 89664) = 36679 := of_decide_eq_true (by kernel_check_true)

theorem moves8 (a : ℕ) (lo : 89657 ≤ a) (hi : a < 89665) :
    CheckedAddress a := by
  have choice : a = 89657 ∨ a = 89658 ∨ a = 89659 ∨ a = 89660 ∨ a = 89661 ∨ a = 89662 ∨ a = 89663 ∨ a = 89664 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target89657]
    exact ⟨move89657, price36696⟩
  · unfold CheckedAddress
    rw [target89658]
    exact ⟨move89658, price36682⟩
  · unfold CheckedAddress
    rw [target89659]
    exact ⟨move89659, price36665⟩
  · unfold CheckedAddress
    rw [target89660]
    exact ⟨move89660, price36678⟩
  · unfold CheckedAddress
    rw [target89661]
    exact ⟨move89661, price36680⟩
  · unfold CheckedAddress
    rw [target89662]
    exact ⟨move89662, price36670⟩
  · unfold CheckedAddress
    rw [target89663]
    exact ⟨move89663, price36673⟩
  · unfold CheckedAddress
    rw [target89664]
    exact ⟨move89664, price36679⟩

end Levine.RankThreeLowCharts.Chart657
