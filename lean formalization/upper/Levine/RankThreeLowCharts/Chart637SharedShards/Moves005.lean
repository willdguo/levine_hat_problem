import Levine.RankThreeLowCharts.Chart637SharedShards.Input
import Levine.RankThreeLowCharts.Chart637SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart637SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart637SharedShards.Prices007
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

private theorem move88717 : moveTest 88717 = true := by kernel_check_true
private theorem target88717 : target (flat 88717) = 36130 := of_decide_eq_true (by kernel_check_true)

private theorem move88718 : moveTest 88718 = true := by kernel_check_true
private theorem target88718 : target (flat 88718) = 36212 := of_decide_eq_true (by kernel_check_true)

private theorem move88719 : moveTest 88719 = true := by kernel_check_true
private theorem target88719 : target (flat 88719) = 36194 := of_decide_eq_true (by kernel_check_true)

private theorem move88720 : moveTest 88720 = true := by kernel_check_true
private theorem target88720 : target (flat 88720) = 36204 := of_decide_eq_true (by kernel_check_true)

private theorem move88721 : moveTest 88721 = true := by kernel_check_true
private theorem target88721 : target (flat 88721) = 36160 := of_decide_eq_true (by kernel_check_true)

private theorem move88722 : moveTest 88722 = true := by kernel_check_true
private theorem target88722 : target (flat 88722) = 36161 := of_decide_eq_true (by kernel_check_true)

private theorem move88723 : moveTest 88723 = true := by kernel_check_true
private theorem target88723 : target (flat 88723) = 36205 := of_decide_eq_true (by kernel_check_true)

private theorem move88724 : moveTest 88724 = true := by kernel_check_true
private theorem target88724 : target (flat 88724) = 36200 := of_decide_eq_true (by kernel_check_true)

private theorem move88725 : moveTest 88725 = true := by kernel_check_true
private theorem target88725 : target (flat 88725) = 36217 := of_decide_eq_true (by kernel_check_true)

private theorem move88726 : moveTest 88726 = true := by kernel_check_true
private theorem target88726 : target (flat 88726) = 36218 := of_decide_eq_true (by kernel_check_true)

private theorem move88727 : moveTest 88727 = true := by kernel_check_true
private theorem target88727 : target (flat 88727) = 36205 := of_decide_eq_true (by kernel_check_true)

private theorem move88728 : moveTest 88728 = true := by kernel_check_true
private theorem target88728 : target (flat 88728) = 36161 := of_decide_eq_true (by kernel_check_true)

private theorem move88729 : moveTest 88729 = true := by kernel_check_true
private theorem target88729 : target (flat 88729) = 36218 := of_decide_eq_true (by kernel_check_true)

private theorem move88730 : moveTest 88730 = true := by kernel_check_true
private theorem target88730 : target (flat 88730) = 36152 := of_decide_eq_true (by kernel_check_true)

private theorem move88731 : moveTest 88731 = true := by kernel_check_true
private theorem target88731 : target (flat 88731) = 36186 := of_decide_eq_true (by kernel_check_true)

private theorem move88732 : moveTest 88732 = true := by kernel_check_true
private theorem target88732 : target (flat 88732) = 36186 := of_decide_eq_true (by kernel_check_true)

theorem moves5 (a : ℕ) (lo : 88717 ≤ a) (hi : a < 88733) :
    CheckedAddress a := by
  have choice : a = 88717 ∨ a = 88718 ∨ a = 88719 ∨ a = 88720 ∨ a = 88721 ∨ a = 88722 ∨ a = 88723 ∨ a = 88724 ∨ a = 88725 ∨ a = 88726 ∨ a = 88727 ∨ a = 88728 ∨ a = 88729 ∨ a = 88730 ∨ a = 88731 ∨ a = 88732 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target88717]
    exact ⟨move88717, price36130⟩
  · unfold CheckedAddress
    rw [target88718]
    exact ⟨move88718, price36212⟩
  · unfold CheckedAddress
    rw [target88719]
    exact ⟨move88719, price36194⟩
  · unfold CheckedAddress
    rw [target88720]
    exact ⟨move88720, price36204⟩
  · unfold CheckedAddress
    rw [target88721]
    exact ⟨move88721, price36160⟩
  · unfold CheckedAddress
    rw [target88722]
    exact ⟨move88722, price36161⟩
  · unfold CheckedAddress
    rw [target88723]
    exact ⟨move88723, price36205⟩
  · unfold CheckedAddress
    rw [target88724]
    exact ⟨move88724, price36200⟩
  · unfold CheckedAddress
    rw [target88725]
    exact ⟨move88725, price36217⟩
  · unfold CheckedAddress
    rw [target88726]
    exact ⟨move88726, price36218⟩
  · unfold CheckedAddress
    rw [target88727]
    exact ⟨move88727, price36205⟩
  · unfold CheckedAddress
    rw [target88728]
    exact ⟨move88728, price36161⟩
  · unfold CheckedAddress
    rw [target88729]
    exact ⟨move88729, price36218⟩
  · unfold CheckedAddress
    rw [target88730]
    exact ⟨move88730, price36152⟩
  · unfold CheckedAddress
    rw [target88731]
    exact ⟨move88731, price36186⟩
  · unfold CheckedAddress
    rw [target88732]
    exact ⟨move88732, price36186⟩

end Levine.RankThreeLowCharts.Chart637
