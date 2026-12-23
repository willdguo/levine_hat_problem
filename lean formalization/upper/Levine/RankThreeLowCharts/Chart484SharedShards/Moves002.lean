import Levine.RankThreeLowCharts.Chart484SharedShards.Input
import Levine.RankThreeLowCharts.Chart484SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart484SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart484SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart484SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart484SharedShards.Prices016
import Levine.RankThreeLowCharts.Chart484SharedShards.Prices017

namespace Levine.RankThreeLowCharts.Chart484
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move77647 : moveTest 77647 = true := by kernel_check_true
private theorem target77647 : target (flat 77647) = 29695 := of_decide_eq_true (by kernel_check_true)

private theorem move77648 : moveTest 77648 = true := by kernel_check_true
private theorem target77648 : target (flat 77648) = 29705 := of_decide_eq_true (by kernel_check_true)

private theorem move77649 : moveTest 77649 = true := by kernel_check_true
private theorem target77649 : target (flat 77649) = 29707 := of_decide_eq_true (by kernel_check_true)

private theorem move77650 : moveTest 77650 = true := by kernel_check_true
private theorem target77650 : target (flat 77650) = 29676 := of_decide_eq_true (by kernel_check_true)

private theorem move77651 : moveTest 77651 = true := by kernel_check_true
private theorem target77651 : target (flat 77651) = 29690 := of_decide_eq_true (by kernel_check_true)

private theorem move77652 : moveTest 77652 = true := by kernel_check_true
private theorem target77652 : target (flat 77652) = 29706 := of_decide_eq_true (by kernel_check_true)

private theorem move77653 : moveTest 77653 = true := by kernel_check_true
private theorem target77653 : target (flat 77653) = 29677 := of_decide_eq_true (by kernel_check_true)

private theorem move77654 : moveTest 77654 = true := by kernel_check_true
private theorem target77654 : target (flat 77654) = 29698 := of_decide_eq_true (by kernel_check_true)

theorem moves2 (a : ℕ) (lo : 77647 ≤ a) (hi : a < 77655) :
    CheckedAddress a := by
  have choice : a = 77647 ∨ a = 77648 ∨ a = 77649 ∨ a = 77650 ∨ a = 77651 ∨ a = 77652 ∨ a = 77653 ∨ a = 77654 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target77647]
    exact ⟨move77647, price29695⟩
  · unfold CheckedAddress
    rw [target77648]
    exact ⟨move77648, price29705⟩
  · unfold CheckedAddress
    rw [target77649]
    exact ⟨move77649, price29707⟩
  · unfold CheckedAddress
    rw [target77650]
    exact ⟨move77650, price29676⟩
  · unfold CheckedAddress
    rw [target77651]
    exact ⟨move77651, price29690⟩
  · unfold CheckedAddress
    rw [target77652]
    exact ⟨move77652, price29706⟩
  · unfold CheckedAddress
    rw [target77653]
    exact ⟨move77653, price29677⟩
  · unfold CheckedAddress
    rw [target77654]
    exact ⟨move77654, price29698⟩

end Levine.RankThreeLowCharts.Chart484
