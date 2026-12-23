import Levine.RankThreeLowCharts.Chart1048SharedShards.Input
import Levine.RankThreeLowCharts.Chart1048SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart1048SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart1048SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart1048SharedShards.Prices015

namespace Levine.RankThreeLowCharts.Chart1048
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move107635 : moveTest 107635 = true := by kernel_check_true
private theorem target107635 : target (flat 107635) = 45419 := of_decide_eq_true (by kernel_check_true)

private theorem move107636 : moveTest 107636 = true := by kernel_check_true
private theorem target107636 : target (flat 107636) = 45418 := of_decide_eq_true (by kernel_check_true)

private theorem move107637 : moveTest 107637 = true := by kernel_check_true
private theorem target107637 : target (flat 107637) = 45419 := of_decide_eq_true (by kernel_check_true)

private theorem move107638 : moveTest 107638 = true := by kernel_check_true
private theorem target107638 : target (flat 107638) = 45418 := of_decide_eq_true (by kernel_check_true)

private theorem move107639 : moveTest 107639 = true := by kernel_check_true
private theorem target107639 : target (flat 107639) = 45395 := of_decide_eq_true (by kernel_check_true)

private theorem move107640 : moveTest 107640 = true := by kernel_check_true
private theorem target107640 : target (flat 107640) = 45402 := of_decide_eq_true (by kernel_check_true)

private theorem move107641 : moveTest 107641 = true := by kernel_check_true
private theorem target107641 : target (flat 107641) = 45406 := of_decide_eq_true (by kernel_check_true)

private theorem move107642 : moveTest 107642 = true := by kernel_check_true
private theorem target107642 : target (flat 107642) = 45394 := of_decide_eq_true (by kernel_check_true)

theorem moves6 (a : ℕ) (lo : 107635 ≤ a) (hi : a < 107643) :
    CheckedAddress a := by
  have choice : a = 107635 ∨ a = 107636 ∨ a = 107637 ∨ a = 107638 ∨ a = 107639 ∨ a = 107640 ∨ a = 107641 ∨ a = 107642 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target107635]
    exact ⟨move107635, price45419⟩
  · unfold CheckedAddress
    rw [target107636]
    exact ⟨move107636, price45418⟩
  · unfold CheckedAddress
    rw [target107637]
    exact ⟨move107637, price45419⟩
  · unfold CheckedAddress
    rw [target107638]
    exact ⟨move107638, price45418⟩
  · unfold CheckedAddress
    rw [target107639]
    exact ⟨move107639, price45395⟩
  · unfold CheckedAddress
    rw [target107640]
    exact ⟨move107640, price45402⟩
  · unfold CheckedAddress
    rw [target107641]
    exact ⟨move107641, price45406⟩
  · unfold CheckedAddress
    rw [target107642]
    exact ⟨move107642, price45394⟩

end Levine.RankThreeLowCharts.Chart1048
