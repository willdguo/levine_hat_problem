import Levine.RankThreeLowCharts.Chart428SharedShards.Input
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices015
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices016

namespace Levine.RankThreeLowCharts.Chart428
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move68483 : moveTest 68483 = true := by kernel_check_true
private theorem target68483 : target (flat 68483) = 24109 := of_decide_eq_true (by kernel_check_true)

private theorem move68484 : moveTest 68484 = true := by kernel_check_true
private theorem target68484 : target (flat 68484) = 24094 := of_decide_eq_true (by kernel_check_true)

private theorem move68485 : moveTest 68485 = true := by kernel_check_true
private theorem target68485 : target (flat 68485) = 24094 := of_decide_eq_true (by kernel_check_true)

private theorem move68486 : moveTest 68486 = true := by kernel_check_true
private theorem target68486 : target (flat 68486) = 24096 := of_decide_eq_true (by kernel_check_true)

private theorem move68487 : moveTest 68487 = true := by kernel_check_true
private theorem target68487 : target (flat 68487) = 24085 := of_decide_eq_true (by kernel_check_true)

private theorem move68488 : moveTest 68488 = true := by kernel_check_true
private theorem target68488 : target (flat 68488) = 24110 := of_decide_eq_true (by kernel_check_true)

private theorem move68489 : moveTest 68489 = true := by kernel_check_true
private theorem target68489 : target (flat 68489) = 24108 := of_decide_eq_true (by kernel_check_true)

private theorem move68490 : moveTest 68490 = true := by kernel_check_true
private theorem target68490 : target (flat 68490) = 24108 := of_decide_eq_true (by kernel_check_true)

theorem moves61 (a : ℕ) (lo : 68483 ≤ a) (hi : a < 68491) :
    CheckedAddress a := by
  have choice : a = 68483 ∨ a = 68484 ∨ a = 68485 ∨ a = 68486 ∨ a = 68487 ∨ a = 68488 ∨ a = 68489 ∨ a = 68490 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target68483]
    exact ⟨move68483, price24109⟩
  · unfold CheckedAddress
    rw [target68484]
    exact ⟨move68484, price24094⟩
  · unfold CheckedAddress
    rw [target68485]
    exact ⟨move68485, price24094⟩
  · unfold CheckedAddress
    rw [target68486]
    exact ⟨move68486, price24096⟩
  · unfold CheckedAddress
    rw [target68487]
    exact ⟨move68487, price24085⟩
  · unfold CheckedAddress
    rw [target68488]
    exact ⟨move68488, price24110⟩
  · unfold CheckedAddress
    rw [target68489]
    exact ⟨move68489, price24108⟩
  · unfold CheckedAddress
    rw [target68490]
    exact ⟨move68490, price24108⟩

end Levine.RankThreeLowCharts.Chart428
