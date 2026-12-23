import Levine.RankThreeLowCharts.Chart373SharedShards.Input
import Levine.RankThreeLowCharts.Chart373SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart373SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart373SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart373SharedShards.Prices006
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

private theorem move65635 : moveTest 65635 = true := by kernel_check_true
private theorem target65635 : target (flat 65635) = 22625 := of_decide_eq_true (by kernel_check_true)

private theorem move65636 : moveTest 65636 = true := by kernel_check_true
private theorem target65636 : target (flat 65636) = 22647 := of_decide_eq_true (by kernel_check_true)

private theorem move65637 : moveTest 65637 = true := by kernel_check_true
private theorem target65637 : target (flat 65637) = 22603 := of_decide_eq_true (by kernel_check_true)

private theorem move65638 : moveTest 65638 = true := by kernel_check_true
private theorem target65638 : target (flat 65638) = 22637 := of_decide_eq_true (by kernel_check_true)

private theorem move65639 : moveTest 65639 = true := by kernel_check_true
private theorem target65639 : target (flat 65639) = 22593 := of_decide_eq_true (by kernel_check_true)

private theorem move65640 : moveTest 65640 = true := by kernel_check_true
private theorem target65640 : target (flat 65640) = 22645 := of_decide_eq_true (by kernel_check_true)

private theorem move65641 : moveTest 65641 = true := by kernel_check_true
private theorem target65641 : target (flat 65641) = 22589 := of_decide_eq_true (by kernel_check_true)

private theorem move65642 : moveTest 65642 = true := by kernel_check_true
private theorem target65642 : target (flat 65642) = 22633 := of_decide_eq_true (by kernel_check_true)

theorem moves17 (a : ℕ) (lo : 65635 ≤ a) (hi : a < 65643) :
    CheckedAddress a := by
  have choice : a = 65635 ∨ a = 65636 ∨ a = 65637 ∨ a = 65638 ∨ a = 65639 ∨ a = 65640 ∨ a = 65641 ∨ a = 65642 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target65635]
    exact ⟨move65635, price22625⟩
  · unfold CheckedAddress
    rw [target65636]
    exact ⟨move65636, price22647⟩
  · unfold CheckedAddress
    rw [target65637]
    exact ⟨move65637, price22603⟩
  · unfold CheckedAddress
    rw [target65638]
    exact ⟨move65638, price22637⟩
  · unfold CheckedAddress
    rw [target65639]
    exact ⟨move65639, price22593⟩
  · unfold CheckedAddress
    rw [target65640]
    exact ⟨move65640, price22645⟩
  · unfold CheckedAddress
    rw [target65641]
    exact ⟨move65641, price22589⟩
  · unfold CheckedAddress
    rw [target65642]
    exact ⟨move65642, price22633⟩

end Levine.RankThreeLowCharts.Chart373
