import Levine.RankThreeLowCharts.Chart276SharedShards.Input
import Levine.RankThreeLowCharts.Chart276SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart276SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart276SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart276SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart276SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart276SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart276SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart276SharedShards.Prices014

namespace Levine.RankThreeLowCharts.Chart276
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move56651 : moveTest 56651 = true := by kernel_check_true
private theorem target56651 : target (flat 56651) = 18754 := of_decide_eq_true (by kernel_check_true)

private theorem move56652 : moveTest 56652 = true := by kernel_check_true
private theorem target56652 : target (flat 56652) = 18746 := of_decide_eq_true (by kernel_check_true)

private theorem move56653 : moveTest 56653 = true := by kernel_check_true
private theorem target56653 : target (flat 56653) = 18749 := of_decide_eq_true (by kernel_check_true)

private theorem move56654 : moveTest 56654 = true := by kernel_check_true
private theorem target56654 : target (flat 56654) = 18751 := of_decide_eq_true (by kernel_check_true)

private theorem move56655 : moveTest 56655 = true := by kernel_check_true
private theorem target56655 : target (flat 56655) = 18745 := of_decide_eq_true (by kernel_check_true)

private theorem move56656 : moveTest 56656 = true := by kernel_check_true
private theorem target56656 : target (flat 56656) = 18717 := of_decide_eq_true (by kernel_check_true)

private theorem move56657 : moveTest 56657 = true := by kernel_check_true
private theorem target56657 : target (flat 56657) = 18756 := of_decide_eq_true (by kernel_check_true)

private theorem move56658 : moveTest 56658 = true := by kernel_check_true
private theorem target56658 : target (flat 56658) = 18792 := of_decide_eq_true (by kernel_check_true)

private theorem move56659 : moveTest 56659 = true := by kernel_check_true
private theorem target56659 : target (flat 56659) = 18795 := of_decide_eq_true (by kernel_check_true)

private theorem move56660 : moveTest 56660 = true := by kernel_check_true
private theorem target56660 : target (flat 56660) = 18753 := of_decide_eq_true (by kernel_check_true)

private theorem move56661 : moveTest 56661 = true := by kernel_check_true
private theorem target56661 : target (flat 56661) = 18744 := of_decide_eq_true (by kernel_check_true)

private theorem move56662 : moveTest 56662 = true := by kernel_check_true
private theorem target56662 : target (flat 56662) = 18758 := of_decide_eq_true (by kernel_check_true)

private theorem move56663 : moveTest 56663 = true := by kernel_check_true
private theorem target56663 : target (flat 56663) = 18726 := of_decide_eq_true (by kernel_check_true)

private theorem move56664 : moveTest 56664 = true := by kernel_check_true
private theorem target56664 : target (flat 56664) = 18757 := of_decide_eq_true (by kernel_check_true)

private theorem move56665 : moveTest 56665 = true := by kernel_check_true
private theorem target56665 : target (flat 56665) = 18742 := of_decide_eq_true (by kernel_check_true)

private theorem move56666 : moveTest 56666 = true := by kernel_check_true
private theorem target56666 : target (flat 56666) = 18752 := of_decide_eq_true (by kernel_check_true)

theorem moves7 (a : ℕ) (lo : 56651 ≤ a) (hi : a < 56667) :
    CheckedAddress a := by
  have choice : a = 56651 ∨ a = 56652 ∨ a = 56653 ∨ a = 56654 ∨ a = 56655 ∨ a = 56656 ∨ a = 56657 ∨ a = 56658 ∨ a = 56659 ∨ a = 56660 ∨ a = 56661 ∨ a = 56662 ∨ a = 56663 ∨ a = 56664 ∨ a = 56665 ∨ a = 56666 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target56651]
    exact ⟨move56651, price18754⟩
  · unfold CheckedAddress
    rw [target56652]
    exact ⟨move56652, price18746⟩
  · unfold CheckedAddress
    rw [target56653]
    exact ⟨move56653, price18749⟩
  · unfold CheckedAddress
    rw [target56654]
    exact ⟨move56654, price18751⟩
  · unfold CheckedAddress
    rw [target56655]
    exact ⟨move56655, price18745⟩
  · unfold CheckedAddress
    rw [target56656]
    exact ⟨move56656, price18717⟩
  · unfold CheckedAddress
    rw [target56657]
    exact ⟨move56657, price18756⟩
  · unfold CheckedAddress
    rw [target56658]
    exact ⟨move56658, price18792⟩
  · unfold CheckedAddress
    rw [target56659]
    exact ⟨move56659, price18795⟩
  · unfold CheckedAddress
    rw [target56660]
    exact ⟨move56660, price18753⟩
  · unfold CheckedAddress
    rw [target56661]
    exact ⟨move56661, price18744⟩
  · unfold CheckedAddress
    rw [target56662]
    exact ⟨move56662, price18758⟩
  · unfold CheckedAddress
    rw [target56663]
    exact ⟨move56663, price18726⟩
  · unfold CheckedAddress
    rw [target56664]
    exact ⟨move56664, price18757⟩
  · unfold CheckedAddress
    rw [target56665]
    exact ⟨move56665, price18742⟩
  · unfold CheckedAddress
    rw [target56666]
    exact ⟨move56666, price18752⟩

end Levine.RankThreeLowCharts.Chart276
