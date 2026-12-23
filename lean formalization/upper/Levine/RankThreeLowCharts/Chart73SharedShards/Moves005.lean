import Levine.RankThreeLowCharts.Chart73SharedShards.Input
import Levine.RankThreeLowCharts.Chart73SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart73SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart73SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart73SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart73SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart73SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart73SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart73SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart73SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart73SharedShards.Prices015

namespace Levine.RankThreeLowCharts.Chart73
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move27623 : moveTest 27623 = true := by kernel_check_true
private theorem target27623 : target (flat 27623) = 6763 := of_decide_eq_true (by kernel_check_true)

private theorem move27624 : moveTest 27624 = true := by kernel_check_true
private theorem target27624 : target (flat 27624) = 6817 := of_decide_eq_true (by kernel_check_true)

private theorem move27625 : moveTest 27625 = true := by kernel_check_true
private theorem target27625 : target (flat 27625) = 6801 := of_decide_eq_true (by kernel_check_true)

private theorem move27626 : moveTest 27626 = true := by kernel_check_true
private theorem target27626 : target (flat 27626) = 6783 := of_decide_eq_true (by kernel_check_true)

private theorem move27627 : moveTest 27627 = true := by kernel_check_true
private theorem target27627 : target (flat 27627) = 6737 := of_decide_eq_true (by kernel_check_true)

private theorem move27628 : moveTest 27628 = true := by kernel_check_true
private theorem target27628 : target (flat 27628) = 6761 := of_decide_eq_true (by kernel_check_true)

private theorem move27629 : moveTest 27629 = true := by kernel_check_true
private theorem target27629 : target (flat 27629) = 6815 := of_decide_eq_true (by kernel_check_true)

private theorem move27630 : moveTest 27630 = true := by kernel_check_true
private theorem target27630 : target (flat 27630) = 6800 := of_decide_eq_true (by kernel_check_true)

private theorem move27631 : moveTest 27631 = true := by kernel_check_true
private theorem target27631 : target (flat 27631) = 6781 := of_decide_eq_true (by kernel_check_true)

private theorem move27632 : moveTest 27632 = true := by kernel_check_true
private theorem target27632 : target (flat 27632) = 6726 := of_decide_eq_true (by kernel_check_true)

private theorem move27633 : moveTest 27633 = true := by kernel_check_true
private theorem target27633 : target (flat 27633) = 6730 := of_decide_eq_true (by kernel_check_true)

private theorem move27634 : moveTest 27634 = true := by kernel_check_true
private theorem target27634 : target (flat 27634) = 6754 := of_decide_eq_true (by kernel_check_true)

private theorem move27635 : moveTest 27635 = true := by kernel_check_true
private theorem target27635 : target (flat 27635) = 6750 := of_decide_eq_true (by kernel_check_true)

private theorem move27636 : moveTest 27636 = true := by kernel_check_true
private theorem target27636 : target (flat 27636) = 6734 := of_decide_eq_true (by kernel_check_true)

private theorem move27637 : moveTest 27637 = true := by kernel_check_true
private theorem target27637 : target (flat 27637) = 6758 := of_decide_eq_true (by kernel_check_true)

private theorem move27638 : moveTest 27638 = true := by kernel_check_true
private theorem target27638 : target (flat 27638) = 6774 := of_decide_eq_true (by kernel_check_true)

theorem moves5 (a : ℕ) (lo : 27623 ≤ a) (hi : a < 27639) :
    CheckedAddress a := by
  have choice : a = 27623 ∨ a = 27624 ∨ a = 27625 ∨ a = 27626 ∨ a = 27627 ∨ a = 27628 ∨ a = 27629 ∨ a = 27630 ∨ a = 27631 ∨ a = 27632 ∨ a = 27633 ∨ a = 27634 ∨ a = 27635 ∨ a = 27636 ∨ a = 27637 ∨ a = 27638 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target27623]
    exact ⟨move27623, price6763⟩
  · unfold CheckedAddress
    rw [target27624]
    exact ⟨move27624, price6817⟩
  · unfold CheckedAddress
    rw [target27625]
    exact ⟨move27625, price6801⟩
  · unfold CheckedAddress
    rw [target27626]
    exact ⟨move27626, price6783⟩
  · unfold CheckedAddress
    rw [target27627]
    exact ⟨move27627, price6737⟩
  · unfold CheckedAddress
    rw [target27628]
    exact ⟨move27628, price6761⟩
  · unfold CheckedAddress
    rw [target27629]
    exact ⟨move27629, price6815⟩
  · unfold CheckedAddress
    rw [target27630]
    exact ⟨move27630, price6800⟩
  · unfold CheckedAddress
    rw [target27631]
    exact ⟨move27631, price6781⟩
  · unfold CheckedAddress
    rw [target27632]
    exact ⟨move27632, price6726⟩
  · unfold CheckedAddress
    rw [target27633]
    exact ⟨move27633, price6730⟩
  · unfold CheckedAddress
    rw [target27634]
    exact ⟨move27634, price6754⟩
  · unfold CheckedAddress
    rw [target27635]
    exact ⟨move27635, price6750⟩
  · unfold CheckedAddress
    rw [target27636]
    exact ⟨move27636, price6734⟩
  · unfold CheckedAddress
    rw [target27637]
    exact ⟨move27637, price6758⟩
  · unfold CheckedAddress
    rw [target27638]
    exact ⟨move27638, price6774⟩

end Levine.RankThreeLowCharts.Chart73
