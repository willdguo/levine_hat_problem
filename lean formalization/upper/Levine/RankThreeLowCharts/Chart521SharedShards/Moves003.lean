import Levine.RankThreeLowCharts.Chart521SharedShards.Input
import Levine.RankThreeLowCharts.Chart521SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart521SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart521SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart521SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart521SharedShards.Prices015
import Levine.RankThreeLowCharts.Chart521SharedShards.Prices020
import Levine.RankThreeLowCharts.Chart521SharedShards.Prices021

namespace Levine.RankThreeLowCharts.Chart521
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move82384 : moveTest 82384 = true := by kernel_check_true
private theorem target82384 : target (flat 82384) = 31620 := of_decide_eq_true (by kernel_check_true)

private theorem move82385 : moveTest 82385 = true := by kernel_check_true
private theorem target82385 : target (flat 82385) = 31631 := of_decide_eq_true (by kernel_check_true)

private theorem move82386 : moveTest 82386 = true := by kernel_check_true
private theorem target82386 : target (flat 82386) = 31599 := of_decide_eq_true (by kernel_check_true)

private theorem move82387 : moveTest 82387 = true := by kernel_check_true
private theorem target82387 : target (flat 82387) = 31619 := of_decide_eq_true (by kernel_check_true)

private theorem move82388 : moveTest 82388 = true := by kernel_check_true
private theorem target82388 : target (flat 82388) = 31630 := of_decide_eq_true (by kernel_check_true)

private theorem move82389 : moveTest 82389 = true := by kernel_check_true
private theorem target82389 : target (flat 82389) = 31602 := of_decide_eq_true (by kernel_check_true)

private theorem move82390 : moveTest 82390 = true := by kernel_check_true
private theorem target82390 : target (flat 82390) = 31598 := of_decide_eq_true (by kernel_check_true)

private theorem move82391 : moveTest 82391 = true := by kernel_check_true
private theorem target82391 : target (flat 82391) = 31603 := of_decide_eq_true (by kernel_check_true)

theorem moves3 (a : ℕ) (lo : 82384 ≤ a) (hi : a < 82392) :
    CheckedAddress a := by
  have choice : a = 82384 ∨ a = 82385 ∨ a = 82386 ∨ a = 82387 ∨ a = 82388 ∨ a = 82389 ∨ a = 82390 ∨ a = 82391 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target82384]
    exact ⟨move82384, price31620⟩
  · unfold CheckedAddress
    rw [target82385]
    exact ⟨move82385, price31631⟩
  · unfold CheckedAddress
    rw [target82386]
    exact ⟨move82386, price31599⟩
  · unfold CheckedAddress
    rw [target82387]
    exact ⟨move82387, price31619⟩
  · unfold CheckedAddress
    rw [target82388]
    exact ⟨move82388, price31630⟩
  · unfold CheckedAddress
    rw [target82389]
    exact ⟨move82389, price31602⟩
  · unfold CheckedAddress
    rw [target82390]
    exact ⟨move82390, price31598⟩
  · unfold CheckedAddress
    rw [target82391]
    exact ⟨move82391, price31603⟩

end Levine.RankThreeLowCharts.Chart521
