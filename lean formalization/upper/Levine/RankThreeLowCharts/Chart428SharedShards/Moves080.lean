import Levine.RankThreeLowCharts.Chart428SharedShards.Input
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices015

namespace Levine.RankThreeLowCharts.Chart428
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move68635 : moveTest 68635 = true := by kernel_check_true
private theorem target68635 : target (flat 68635) = 24089 := of_decide_eq_true (by kernel_check_true)

private theorem move68636 : moveTest 68636 = true := by kernel_check_true
private theorem target68636 : target (flat 68636) = 24087 := of_decide_eq_true (by kernel_check_true)

private theorem move68637 : moveTest 68637 = true := by kernel_check_true
private theorem target68637 : target (flat 68637) = 24087 := of_decide_eq_true (by kernel_check_true)

private theorem move68638 : moveTest 68638 = true := by kernel_check_true
private theorem target68638 : target (flat 68638) = 24084 := of_decide_eq_true (by kernel_check_true)

private theorem move68639 : moveTest 68639 = true := by kernel_check_true
private theorem target68639 : target (flat 68639) = 24095 := of_decide_eq_true (by kernel_check_true)

private theorem move68640 : moveTest 68640 = true := by kernel_check_true
private theorem target68640 : target (flat 68640) = 24095 := of_decide_eq_true (by kernel_check_true)

private theorem move68641 : moveTest 68641 = true := by kernel_check_true
private theorem target68641 : target (flat 68641) = 24086 := of_decide_eq_true (by kernel_check_true)

private theorem move68642 : moveTest 68642 = true := by kernel_check_true
private theorem target68642 : target (flat 68642) = 24108 := of_decide_eq_true (by kernel_check_true)

theorem moves80 (a : ℕ) (lo : 68635 ≤ a) (hi : a < 68643) :
    CheckedAddress a := by
  have choice : a = 68635 ∨ a = 68636 ∨ a = 68637 ∨ a = 68638 ∨ a = 68639 ∨ a = 68640 ∨ a = 68641 ∨ a = 68642 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target68635]
    exact ⟨move68635, price24089⟩
  · unfold CheckedAddress
    rw [target68636]
    exact ⟨move68636, price24087⟩
  · unfold CheckedAddress
    rw [target68637]
    exact ⟨move68637, price24087⟩
  · unfold CheckedAddress
    rw [target68638]
    exact ⟨move68638, price24084⟩
  · unfold CheckedAddress
    rw [target68639]
    exact ⟨move68639, price24095⟩
  · unfold CheckedAddress
    rw [target68640]
    exact ⟨move68640, price24095⟩
  · unfold CheckedAddress
    rw [target68641]
    exact ⟨move68641, price24086⟩
  · unfold CheckedAddress
    rw [target68642]
    exact ⟨move68642, price24108⟩

end Levine.RankThreeLowCharts.Chart428
