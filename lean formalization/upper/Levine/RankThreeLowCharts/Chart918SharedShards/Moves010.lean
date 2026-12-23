import Levine.RankThreeLowCharts.Chart918SharedShards.Input
import Levine.RankThreeLowCharts.Chart918SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart918SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart918SharedShards.Prices020

namespace Levine.RankThreeLowCharts.Chart918
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move101538 : moveTest 101538 = true := by kernel_check_true
private theorem target101538 : target (flat 101538) = 43813 := of_decide_eq_true (by kernel_check_true)

private theorem move101539 : moveTest 101539 = true := by kernel_check_true
private theorem target101539 : target (flat 101539) = 43812 := of_decide_eq_true (by kernel_check_true)

private theorem move101540 : moveTest 101540 = true := by kernel_check_true
private theorem target101540 : target (flat 101540) = 43812 := of_decide_eq_true (by kernel_check_true)

private theorem move101541 : moveTest 101541 = true := by kernel_check_true
private theorem target101541 : target (flat 101541) = 43828 := of_decide_eq_true (by kernel_check_true)

private theorem move101542 : moveTest 101542 = true := by kernel_check_true
private theorem target101542 : target (flat 101542) = 43828 := of_decide_eq_true (by kernel_check_true)

theorem moves10 (a : ℕ) (lo : 101538 ≤ a) (hi : a < 101543) :
    CheckedAddress a := by
  have choice : a = 101538 ∨ a = 101539 ∨ a = 101540 ∨ a = 101541 ∨ a = 101542 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target101538]
    exact ⟨move101538, price43813⟩
  · unfold CheckedAddress
    rw [target101539]
    exact ⟨move101539, price43812⟩
  · unfold CheckedAddress
    rw [target101540]
    exact ⟨move101540, price43812⟩
  · unfold CheckedAddress
    rw [target101541]
    exact ⟨move101541, price43828⟩
  · unfold CheckedAddress
    rw [target101542]
    exact ⟨move101542, price43828⟩

end Levine.RankThreeLowCharts.Chart918
