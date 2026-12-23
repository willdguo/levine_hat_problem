import Levine.RankThreeLowCharts.Chart286SharedShards.Input
import Levine.RankThreeLowCharts.Chart286SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart286SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart286SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart286SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart286SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart286SharedShards.Prices006

namespace Levine.RankThreeLowCharts.Chart286
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move57633 : moveTest 57633 = true := by kernel_check_true
private theorem target57633 : target (flat 57633) = 19063 := of_decide_eq_true (by kernel_check_true)

private theorem move57634 : moveTest 57634 = true := by kernel_check_true
private theorem target57634 : target (flat 57634) = 19044 := of_decide_eq_true (by kernel_check_true)

private theorem move57635 : moveTest 57635 = true := by kernel_check_true
private theorem target57635 : target (flat 57635) = 19031 := of_decide_eq_true (by kernel_check_true)

private theorem move57636 : moveTest 57636 = true := by kernel_check_true
private theorem target57636 : target (flat 57636) = 19063 := of_decide_eq_true (by kernel_check_true)

private theorem move57637 : moveTest 57637 = true := by kernel_check_true
private theorem target57637 : target (flat 57637) = 19055 := of_decide_eq_true (by kernel_check_true)

private theorem move57638 : moveTest 57638 = true := by kernel_check_true
private theorem target57638 : target (flat 57638) = 19055 := of_decide_eq_true (by kernel_check_true)

private theorem move57639 : moveTest 57639 = true := by kernel_check_true
private theorem target57639 : target (flat 57639) = 19043 := of_decide_eq_true (by kernel_check_true)

private theorem move57640 : moveTest 57640 = true := by kernel_check_true
private theorem target57640 : target (flat 57640) = 19043 := of_decide_eq_true (by kernel_check_true)

private theorem move57641 : moveTest 57641 = true := by kernel_check_true
private theorem target57641 : target (flat 57641) = 19035 := of_decide_eq_true (by kernel_check_true)

private theorem move57642 : moveTest 57642 = true := by kernel_check_true
private theorem target57642 : target (flat 57642) = 19033 := of_decide_eq_true (by kernel_check_true)

private theorem move57643 : moveTest 57643 = true := by kernel_check_true
private theorem target57643 : target (flat 57643) = 19070 := of_decide_eq_true (by kernel_check_true)

private theorem move57644 : moveTest 57644 = true := by kernel_check_true
private theorem target57644 : target (flat 57644) = 19035 := of_decide_eq_true (by kernel_check_true)

private theorem move57645 : moveTest 57645 = true := by kernel_check_true
private theorem target57645 : target (flat 57645) = 19033 := of_decide_eq_true (by kernel_check_true)

private theorem move57646 : moveTest 57646 = true := by kernel_check_true
private theorem target57646 : target (flat 57646) = 19070 := of_decide_eq_true (by kernel_check_true)

private theorem move57647 : moveTest 57647 = true := by kernel_check_true
private theorem target57647 : target (flat 57647) = 19068 := of_decide_eq_true (by kernel_check_true)

private theorem move57648 : moveTest 57648 = true := by kernel_check_true
private theorem target57648 : target (flat 57648) = 19068 := of_decide_eq_true (by kernel_check_true)

theorem moves10 (a : ℕ) (lo : 57633 ≤ a) (hi : a < 57649) :
    CheckedAddress a := by
  have choice : a = 57633 ∨ a = 57634 ∨ a = 57635 ∨ a = 57636 ∨ a = 57637 ∨ a = 57638 ∨ a = 57639 ∨ a = 57640 ∨ a = 57641 ∨ a = 57642 ∨ a = 57643 ∨ a = 57644 ∨ a = 57645 ∨ a = 57646 ∨ a = 57647 ∨ a = 57648 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target57633]
    exact ⟨move57633, price19063⟩
  · unfold CheckedAddress
    rw [target57634]
    exact ⟨move57634, price19044⟩
  · unfold CheckedAddress
    rw [target57635]
    exact ⟨move57635, price19031⟩
  · unfold CheckedAddress
    rw [target57636]
    exact ⟨move57636, price19063⟩
  · unfold CheckedAddress
    rw [target57637]
    exact ⟨move57637, price19055⟩
  · unfold CheckedAddress
    rw [target57638]
    exact ⟨move57638, price19055⟩
  · unfold CheckedAddress
    rw [target57639]
    exact ⟨move57639, price19043⟩
  · unfold CheckedAddress
    rw [target57640]
    exact ⟨move57640, price19043⟩
  · unfold CheckedAddress
    rw [target57641]
    exact ⟨move57641, price19035⟩
  · unfold CheckedAddress
    rw [target57642]
    exact ⟨move57642, price19033⟩
  · unfold CheckedAddress
    rw [target57643]
    exact ⟨move57643, price19070⟩
  · unfold CheckedAddress
    rw [target57644]
    exact ⟨move57644, price19035⟩
  · unfold CheckedAddress
    rw [target57645]
    exact ⟨move57645, price19033⟩
  · unfold CheckedAddress
    rw [target57646]
    exact ⟨move57646, price19070⟩
  · unfold CheckedAddress
    rw [target57647]
    exact ⟨move57647, price19068⟩
  · unfold CheckedAddress
    rw [target57648]
    exact ⟨move57648, price19068⟩

end Levine.RankThreeLowCharts.Chart286
