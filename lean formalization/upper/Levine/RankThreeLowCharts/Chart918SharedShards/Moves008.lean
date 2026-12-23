import Levine.RankThreeLowCharts.Chart918SharedShards.Input
import Levine.RankThreeLowCharts.Chart918SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart918SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart918SharedShards.Prices015

namespace Levine.RankThreeLowCharts.Chart918
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move101522 : moveTest 101522 = true := by kernel_check_true
private theorem target101522 : target (flat 101522) = 43816 := of_decide_eq_true (by kernel_check_true)

private theorem move101523 : moveTest 101523 = true := by kernel_check_true
private theorem target101523 : target (flat 101523) = 43818 := of_decide_eq_true (by kernel_check_true)

private theorem move101524 : moveTest 101524 = true := by kernel_check_true
private theorem target101524 : target (flat 101524) = 43815 := of_decide_eq_true (by kernel_check_true)

private theorem move101525 : moveTest 101525 = true := by kernel_check_true
private theorem target101525 : target (flat 101525) = 43815 := of_decide_eq_true (by kernel_check_true)

private theorem move101526 : moveTest 101526 = true := by kernel_check_true
private theorem target101526 : target (flat 101526) = 43817 := of_decide_eq_true (by kernel_check_true)

private theorem move101527 : moveTest 101527 = true := by kernel_check_true
private theorem target101527 : target (flat 101527) = 43817 := of_decide_eq_true (by kernel_check_true)

private theorem move101528 : moveTest 101528 = true := by kernel_check_true
private theorem target101528 : target (flat 101528) = 43793 := of_decide_eq_true (by kernel_check_true)

private theorem move101529 : moveTest 101529 = true := by kernel_check_true
private theorem target101529 : target (flat 101529) = 43793 := of_decide_eq_true (by kernel_check_true)

theorem moves8 (a : ℕ) (lo : 101522 ≤ a) (hi : a < 101530) :
    CheckedAddress a := by
  have choice : a = 101522 ∨ a = 101523 ∨ a = 101524 ∨ a = 101525 ∨ a = 101526 ∨ a = 101527 ∨ a = 101528 ∨ a = 101529 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target101522]
    exact ⟨move101522, price43816⟩
  · unfold CheckedAddress
    rw [target101523]
    exact ⟨move101523, price43818⟩
  · unfold CheckedAddress
    rw [target101524]
    exact ⟨move101524, price43815⟩
  · unfold CheckedAddress
    rw [target101525]
    exact ⟨move101525, price43815⟩
  · unfold CheckedAddress
    rw [target101526]
    exact ⟨move101526, price43817⟩
  · unfold CheckedAddress
    rw [target101527]
    exact ⟨move101527, price43817⟩
  · unfold CheckedAddress
    rw [target101528]
    exact ⟨move101528, price43793⟩
  · unfold CheckedAddress
    rw [target101529]
    exact ⟨move101529, price43793⟩

end Levine.RankThreeLowCharts.Chart918
