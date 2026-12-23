import Levine.RankThreeLowCharts.Chart637SharedShards.Input
import Levine.RankThreeLowCharts.Chart637SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart637SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart637SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart637SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart637SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart637SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart637SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart637SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart637SharedShards.Prices015
import Levine.RankThreeLowCharts.Chart637SharedShards.Prices016

namespace Levine.RankThreeLowCharts.Chart637
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move88749 : moveTest 88749 = true := by kernel_check_true
private theorem target88749 : target (flat 88749) = 36216 := of_decide_eq_true (by kernel_check_true)

private theorem move88750 : moveTest 88750 = true := by kernel_check_true
private theorem target88750 : target (flat 88750) = 36217 := of_decide_eq_true (by kernel_check_true)

private theorem move88751 : moveTest 88751 = true := by kernel_check_true
private theorem target88751 : target (flat 88751) = 36150 := of_decide_eq_true (by kernel_check_true)

private theorem move88752 : moveTest 88752 = true := by kernel_check_true
private theorem target88752 : target (flat 88752) = 36184 := of_decide_eq_true (by kernel_check_true)

private theorem move88753 : moveTest 88753 = true := by kernel_check_true
private theorem target88753 : target (flat 88753) = 36185 := of_decide_eq_true (by kernel_check_true)

private theorem move88754 : moveTest 88754 = true := by kernel_check_true
private theorem target88754 : target (flat 88754) = 36127 := of_decide_eq_true (by kernel_check_true)

private theorem move88755 : moveTest 88755 = true := by kernel_check_true
private theorem target88755 : target (flat 88755) = 36192 := of_decide_eq_true (by kernel_check_true)

private theorem move88756 : moveTest 88756 = true := by kernel_check_true
private theorem target88756 : target (flat 88756) = 36196 := of_decide_eq_true (by kernel_check_true)

private theorem move88757 : moveTest 88757 = true := by kernel_check_true
private theorem target88757 : target (flat 88757) = 36209 := of_decide_eq_true (by kernel_check_true)

private theorem move88758 : moveTest 88758 = true := by kernel_check_true
private theorem target88758 : target (flat 88758) = 36191 := of_decide_eq_true (by kernel_check_true)

private theorem move88759 : moveTest 88759 = true := by kernel_check_true
private theorem target88759 : target (flat 88759) = 36157 := of_decide_eq_true (by kernel_check_true)

private theorem move88760 : moveTest 88760 = true := by kernel_check_true
private theorem target88760 : target (flat 88760) = 36202 := of_decide_eq_true (by kernel_check_true)

private theorem move88761 : moveTest 88761 = true := by kernel_check_true
private theorem target88761 : target (flat 88761) = 36201 := of_decide_eq_true (by kernel_check_true)

private theorem move88762 : moveTest 88762 = true := by kernel_check_true
private theorem target88762 : target (flat 88762) = 36158 := of_decide_eq_true (by kernel_check_true)

private theorem move88763 : moveTest 88763 = true := by kernel_check_true
private theorem target88763 : target (flat 88763) = 36198 := of_decide_eq_true (by kernel_check_true)

private theorem move88764 : moveTest 88764 = true := by kernel_check_true
private theorem target88764 : target (flat 88764) = 36119 := of_decide_eq_true (by kernel_check_true)

theorem moves7 (a : ℕ) (lo : 88749 ≤ a) (hi : a < 88765) :
    CheckedAddress a := by
  have choice : a = 88749 ∨ a = 88750 ∨ a = 88751 ∨ a = 88752 ∨ a = 88753 ∨ a = 88754 ∨ a = 88755 ∨ a = 88756 ∨ a = 88757 ∨ a = 88758 ∨ a = 88759 ∨ a = 88760 ∨ a = 88761 ∨ a = 88762 ∨ a = 88763 ∨ a = 88764 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target88749]
    exact ⟨move88749, price36216⟩
  · unfold CheckedAddress
    rw [target88750]
    exact ⟨move88750, price36217⟩
  · unfold CheckedAddress
    rw [target88751]
    exact ⟨move88751, price36150⟩
  · unfold CheckedAddress
    rw [target88752]
    exact ⟨move88752, price36184⟩
  · unfold CheckedAddress
    rw [target88753]
    exact ⟨move88753, price36185⟩
  · unfold CheckedAddress
    rw [target88754]
    exact ⟨move88754, price36127⟩
  · unfold CheckedAddress
    rw [target88755]
    exact ⟨move88755, price36192⟩
  · unfold CheckedAddress
    rw [target88756]
    exact ⟨move88756, price36196⟩
  · unfold CheckedAddress
    rw [target88757]
    exact ⟨move88757, price36209⟩
  · unfold CheckedAddress
    rw [target88758]
    exact ⟨move88758, price36191⟩
  · unfold CheckedAddress
    rw [target88759]
    exact ⟨move88759, price36157⟩
  · unfold CheckedAddress
    rw [target88760]
    exact ⟨move88760, price36202⟩
  · unfold CheckedAddress
    rw [target88761]
    exact ⟨move88761, price36201⟩
  · unfold CheckedAddress
    rw [target88762]
    exact ⟨move88762, price36158⟩
  · unfold CheckedAddress
    rw [target88763]
    exact ⟨move88763, price36198⟩
  · unfold CheckedAddress
    rw [target88764]
    exact ⟨move88764, price36119⟩

end Levine.RankThreeLowCharts.Chart637
