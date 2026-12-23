import Levine.RankThreeLowCharts.Chart576SharedShards.Input
import Levine.RankThreeLowCharts.Chart576SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart576SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart576SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart576SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart576SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart576SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart576SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart576SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart576SharedShards.Prices015

namespace Levine.RankThreeLowCharts.Chart576
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move85635 : moveTest 85635 = true := by kernel_check_true
private theorem target85635 : target (flat 85635) = 34517 := of_decide_eq_true (by kernel_check_true)

private theorem move85636 : moveTest 85636 = true := by kernel_check_true
private theorem target85636 : target (flat 85636) = 34537 := of_decide_eq_true (by kernel_check_true)

private theorem move85637 : moveTest 85637 = true := by kernel_check_true
private theorem target85637 : target (flat 85637) = 34536 := of_decide_eq_true (by kernel_check_true)

private theorem move85638 : moveTest 85638 = true := by kernel_check_true
private theorem target85638 : target (flat 85638) = 34546 := of_decide_eq_true (by kernel_check_true)

private theorem move85639 : moveTest 85639 = true := by kernel_check_true
private theorem target85639 : target (flat 85639) = 34557 := of_decide_eq_true (by kernel_check_true)

private theorem move85640 : moveTest 85640 = true := by kernel_check_true
private theorem target85640 : target (flat 85640) = 34516 := of_decide_eq_true (by kernel_check_true)

private theorem move85641 : moveTest 85641 = true := by kernel_check_true
private theorem target85641 : target (flat 85641) = 34535 := of_decide_eq_true (by kernel_check_true)

private theorem move85642 : moveTest 85642 = true := by kernel_check_true
private theorem target85642 : target (flat 85642) = 34514 := of_decide_eq_true (by kernel_check_true)

private theorem move85643 : moveTest 85643 = true := by kernel_check_true
private theorem target85643 : target (flat 85643) = 34512 := of_decide_eq_true (by kernel_check_true)

private theorem move85644 : moveTest 85644 = true := by kernel_check_true
private theorem target85644 : target (flat 85644) = 34474 := of_decide_eq_true (by kernel_check_true)

private theorem move85645 : moveTest 85645 = true := by kernel_check_true
private theorem target85645 : target (flat 85645) = 34505 := of_decide_eq_true (by kernel_check_true)

private theorem move85646 : moveTest 85646 = true := by kernel_check_true
private theorem target85646 : target (flat 85646) = 34538 := of_decide_eq_true (by kernel_check_true)

private theorem move85647 : moveTest 85647 = true := by kernel_check_true
private theorem target85647 : target (flat 85647) = 34533 := of_decide_eq_true (by kernel_check_true)

private theorem move85648 : moveTest 85648 = true := by kernel_check_true
private theorem target85648 : target (flat 85648) = 34531 := of_decide_eq_true (by kernel_check_true)

private theorem move85649 : moveTest 85649 = true := by kernel_check_true
private theorem target85649 : target (flat 85649) = 34557 := of_decide_eq_true (by kernel_check_true)

private theorem move85650 : moveTest 85650 = true := by kernel_check_true
private theorem target85650 : target (flat 85650) = 34546 := of_decide_eq_true (by kernel_check_true)

theorem moves2 (a : ℕ) (lo : 85635 ≤ a) (hi : a < 85651) :
    CheckedAddress a := by
  have choice : a = 85635 ∨ a = 85636 ∨ a = 85637 ∨ a = 85638 ∨ a = 85639 ∨ a = 85640 ∨ a = 85641 ∨ a = 85642 ∨ a = 85643 ∨ a = 85644 ∨ a = 85645 ∨ a = 85646 ∨ a = 85647 ∨ a = 85648 ∨ a = 85649 ∨ a = 85650 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target85635]
    exact ⟨move85635, price34517⟩
  · unfold CheckedAddress
    rw [target85636]
    exact ⟨move85636, price34537⟩
  · unfold CheckedAddress
    rw [target85637]
    exact ⟨move85637, price34536⟩
  · unfold CheckedAddress
    rw [target85638]
    exact ⟨move85638, price34546⟩
  · unfold CheckedAddress
    rw [target85639]
    exact ⟨move85639, price34557⟩
  · unfold CheckedAddress
    rw [target85640]
    exact ⟨move85640, price34516⟩
  · unfold CheckedAddress
    rw [target85641]
    exact ⟨move85641, price34535⟩
  · unfold CheckedAddress
    rw [target85642]
    exact ⟨move85642, price34514⟩
  · unfold CheckedAddress
    rw [target85643]
    exact ⟨move85643, price34512⟩
  · unfold CheckedAddress
    rw [target85644]
    exact ⟨move85644, price34474⟩
  · unfold CheckedAddress
    rw [target85645]
    exact ⟨move85645, price34505⟩
  · unfold CheckedAddress
    rw [target85646]
    exact ⟨move85646, price34538⟩
  · unfold CheckedAddress
    rw [target85647]
    exact ⟨move85647, price34533⟩
  · unfold CheckedAddress
    rw [target85648]
    exact ⟨move85648, price34531⟩
  · unfold CheckedAddress
    rw [target85649]
    exact ⟨move85649, price34557⟩
  · unfold CheckedAddress
    rw [target85650]
    exact ⟨move85650, price34546⟩

end Levine.RankThreeLowCharts.Chart576
