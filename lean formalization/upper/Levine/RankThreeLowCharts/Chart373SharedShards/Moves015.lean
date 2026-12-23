import Levine.RankThreeLowCharts.Chart373SharedShards.Input
import Levine.RankThreeLowCharts.Chart373SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart373SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart373SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart373SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart373SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart373SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart373SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart373SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart373SharedShards.Prices010

namespace Levine.RankThreeLowCharts.Chart373
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move65603 : moveTest 65603 = true := by kernel_check_true
private theorem target65603 : target (flat 65603) = 22609 := of_decide_eq_true (by kernel_check_true)

private theorem move65604 : moveTest 65604 = true := by kernel_check_true
private theorem target65604 : target (flat 65604) = 22643 := of_decide_eq_true (by kernel_check_true)

private theorem move65605 : moveTest 65605 = true := by kernel_check_true
private theorem target65605 : target (flat 65605) = 22649 := of_decide_eq_true (by kernel_check_true)

private theorem move65606 : moveTest 65606 = true := by kernel_check_true
private theorem target65606 : target (flat 65606) = 22621 := of_decide_eq_true (by kernel_check_true)

private theorem move65607 : moveTest 65607 = true := by kernel_check_true
private theorem target65607 : target (flat 65607) = 22631 := of_decide_eq_true (by kernel_check_true)

private theorem move65608 : moveTest 65608 = true := by kernel_check_true
private theorem target65608 : target (flat 65608) = 22635 := of_decide_eq_true (by kernel_check_true)

private theorem move65609 : moveTest 65609 = true := by kernel_check_true
private theorem target65609 : target (flat 65609) = 22589 := of_decide_eq_true (by kernel_check_true)

private theorem move65610 : moveTest 65610 = true := by kernel_check_true
private theorem target65610 : target (flat 65610) = 22593 := of_decide_eq_true (by kernel_check_true)

private theorem move65611 : moveTest 65611 = true := by kernel_check_true
private theorem target65611 : target (flat 65611) = 22645 := of_decide_eq_true (by kernel_check_true)

private theorem move65612 : moveTest 65612 = true := by kernel_check_true
private theorem target65612 : target (flat 65612) = 22633 := of_decide_eq_true (by kernel_check_true)

private theorem move65613 : moveTest 65613 = true := by kernel_check_true
private theorem target65613 : target (flat 65613) = 22587 := of_decide_eq_true (by kernel_check_true)

private theorem move65614 : moveTest 65614 = true := by kernel_check_true
private theorem target65614 : target (flat 65614) = 22595 := of_decide_eq_true (by kernel_check_true)

private theorem move65615 : moveTest 65615 = true := by kernel_check_true
private theorem target65615 : target (flat 65615) = 22613 := of_decide_eq_true (by kernel_check_true)

private theorem move65616 : moveTest 65616 = true := by kernel_check_true
private theorem target65616 : target (flat 65616) = 22591 := of_decide_eq_true (by kernel_check_true)

private theorem move65617 : moveTest 65617 = true := by kernel_check_true
private theorem target65617 : target (flat 65617) = 22612 := of_decide_eq_true (by kernel_check_true)

private theorem move65618 : moveTest 65618 = true := by kernel_check_true
private theorem target65618 : target (flat 65618) = 22605 := of_decide_eq_true (by kernel_check_true)

theorem moves15 (a : ℕ) (lo : 65603 ≤ a) (hi : a < 65619) :
    CheckedAddress a := by
  have choice : a = 65603 ∨ a = 65604 ∨ a = 65605 ∨ a = 65606 ∨ a = 65607 ∨ a = 65608 ∨ a = 65609 ∨ a = 65610 ∨ a = 65611 ∨ a = 65612 ∨ a = 65613 ∨ a = 65614 ∨ a = 65615 ∨ a = 65616 ∨ a = 65617 ∨ a = 65618 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target65603]
    exact ⟨move65603, price22609⟩
  · unfold CheckedAddress
    rw [target65604]
    exact ⟨move65604, price22643⟩
  · unfold CheckedAddress
    rw [target65605]
    exact ⟨move65605, price22649⟩
  · unfold CheckedAddress
    rw [target65606]
    exact ⟨move65606, price22621⟩
  · unfold CheckedAddress
    rw [target65607]
    exact ⟨move65607, price22631⟩
  · unfold CheckedAddress
    rw [target65608]
    exact ⟨move65608, price22635⟩
  · unfold CheckedAddress
    rw [target65609]
    exact ⟨move65609, price22589⟩
  · unfold CheckedAddress
    rw [target65610]
    exact ⟨move65610, price22593⟩
  · unfold CheckedAddress
    rw [target65611]
    exact ⟨move65611, price22645⟩
  · unfold CheckedAddress
    rw [target65612]
    exact ⟨move65612, price22633⟩
  · unfold CheckedAddress
    rw [target65613]
    exact ⟨move65613, price22587⟩
  · unfold CheckedAddress
    rw [target65614]
    exact ⟨move65614, price22595⟩
  · unfold CheckedAddress
    rw [target65615]
    exact ⟨move65615, price22613⟩
  · unfold CheckedAddress
    rw [target65616]
    exact ⟨move65616, price22591⟩
  · unfold CheckedAddress
    rw [target65617]
    exact ⟨move65617, price22612⟩
  · unfold CheckedAddress
    rw [target65618]
    exact ⟨move65618, price22605⟩

end Levine.RankThreeLowCharts.Chart373
