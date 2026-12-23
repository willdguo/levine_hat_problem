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

private theorem move77639 : moveTest 77639 = true := by kernel_check_true
private theorem target77639 : target (flat 77639) = 29706 := of_decide_eq_true (by kernel_check_true)

private theorem move77640 : moveTest 77640 = true := by kernel_check_true
private theorem target77640 : target (flat 77640) = 29707 := of_decide_eq_true (by kernel_check_true)

private theorem move77641 : moveTest 77641 = true := by kernel_check_true
private theorem target77641 : target (flat 77641) = 29705 := of_decide_eq_true (by kernel_check_true)

private theorem move77642 : moveTest 77642 = true := by kernel_check_true
private theorem target77642 : target (flat 77642) = 29677 := of_decide_eq_true (by kernel_check_true)

private theorem move77643 : moveTest 77643 = true := by kernel_check_true
private theorem target77643 : target (flat 77643) = 29698 := of_decide_eq_true (by kernel_check_true)

private theorem move77644 : moveTest 77644 = true := by kernel_check_true
private theorem target77644 : target (flat 77644) = 29695 := of_decide_eq_true (by kernel_check_true)

private theorem move77645 : moveTest 77645 = true := by kernel_check_true
private theorem target77645 : target (flat 77645) = 29676 := of_decide_eq_true (by kernel_check_true)

private theorem move77646 : moveTest 77646 = true := by kernel_check_true
private theorem target77646 : target (flat 77646) = 29690 := of_decide_eq_true (by kernel_check_true)

theorem moves1 (a : ℕ) (lo : 77639 ≤ a) (hi : a < 77647) :
    CheckedAddress a := by
  have choice : a = 77639 ∨ a = 77640 ∨ a = 77641 ∨ a = 77642 ∨ a = 77643 ∨ a = 77644 ∨ a = 77645 ∨ a = 77646 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target77639]
    exact ⟨move77639, price29706⟩
  · unfold CheckedAddress
    rw [target77640]
    exact ⟨move77640, price29707⟩
  · unfold CheckedAddress
    rw [target77641]
    exact ⟨move77641, price29705⟩
  · unfold CheckedAddress
    rw [target77642]
    exact ⟨move77642, price29677⟩
  · unfold CheckedAddress
    rw [target77643]
    exact ⟨move77643, price29698⟩
  · unfold CheckedAddress
    rw [target77644]
    exact ⟨move77644, price29695⟩
  · unfold CheckedAddress
    rw [target77645]
    exact ⟨move77645, price29676⟩
  · unfold CheckedAddress
    rw [target77646]
    exact ⟨move77646, price29690⟩

end Levine.RankThreeLowCharts.Chart484
