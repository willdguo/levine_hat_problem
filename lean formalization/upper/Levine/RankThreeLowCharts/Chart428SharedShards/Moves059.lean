import Levine.RankThreeLowCharts.Chart428SharedShards.Input
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices015

namespace Levine.RankThreeLowCharts.Chart428
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move68467 : moveTest 68467 = true := by kernel_check_true
private theorem target68467 : target (flat 68467) = 24096 := of_decide_eq_true (by kernel_check_true)

private theorem move68468 : moveTest 68468 = true := by kernel_check_true
private theorem target68468 : target (flat 68468) = 24092 := of_decide_eq_true (by kernel_check_true)

private theorem move68469 : moveTest 68469 = true := by kernel_check_true
private theorem target68469 : target (flat 68469) = 24109 := of_decide_eq_true (by kernel_check_true)

private theorem move68470 : moveTest 68470 = true := by kernel_check_true
private theorem target68470 : target (flat 68470) = 24109 := of_decide_eq_true (by kernel_check_true)

private theorem move68471 : moveTest 68471 = true := by kernel_check_true
private theorem target68471 : target (flat 68471) = 24094 := of_decide_eq_true (by kernel_check_true)

private theorem move68472 : moveTest 68472 = true := by kernel_check_true
private theorem target68472 : target (flat 68472) = 24094 := of_decide_eq_true (by kernel_check_true)

private theorem move68473 : moveTest 68473 = true := by kernel_check_true
private theorem target68473 : target (flat 68473) = 24096 := of_decide_eq_true (by kernel_check_true)

private theorem move68474 : moveTest 68474 = true := by kernel_check_true
private theorem target68474 : target (flat 68474) = 24085 := of_decide_eq_true (by kernel_check_true)

theorem moves59 (a : ℕ) (lo : 68467 ≤ a) (hi : a < 68475) :
    CheckedAddress a := by
  have choice : a = 68467 ∨ a = 68468 ∨ a = 68469 ∨ a = 68470 ∨ a = 68471 ∨ a = 68472 ∨ a = 68473 ∨ a = 68474 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target68467]
    exact ⟨move68467, price24096⟩
  · unfold CheckedAddress
    rw [target68468]
    exact ⟨move68468, price24092⟩
  · unfold CheckedAddress
    rw [target68469]
    exact ⟨move68469, price24109⟩
  · unfold CheckedAddress
    rw [target68470]
    exact ⟨move68470, price24109⟩
  · unfold CheckedAddress
    rw [target68471]
    exact ⟨move68471, price24094⟩
  · unfold CheckedAddress
    rw [target68472]
    exact ⟨move68472, price24094⟩
  · unfold CheckedAddress
    rw [target68473]
    exact ⟨move68473, price24096⟩
  · unfold CheckedAddress
    rw [target68474]
    exact ⟨move68474, price24085⟩

end Levine.RankThreeLowCharts.Chart428
