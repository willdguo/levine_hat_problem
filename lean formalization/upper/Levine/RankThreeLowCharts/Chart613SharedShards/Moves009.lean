import Levine.RankThreeLowCharts.Chart613SharedShards.Input
import Levine.RankThreeLowCharts.Chart613SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart613SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart613SharedShards.Prices017
import Levine.RankThreeLowCharts.Chart613SharedShards.Prices018

namespace Levine.RankThreeLowCharts.Chart613
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move86458 : moveTest 86458 = true := by kernel_check_true
private theorem target86458 : target (flat 86458) = 35077 := of_decide_eq_true (by kernel_check_true)

private theorem move86459 : moveTest 86459 = true := by kernel_check_true
private theorem target86459 : target (flat 86459) = 35074 := of_decide_eq_true (by kernel_check_true)

private theorem move86460 : moveTest 86460 = true := by kernel_check_true
private theorem target86460 : target (flat 86460) = 35045 := of_decide_eq_true (by kernel_check_true)

private theorem move86461 : moveTest 86461 = true := by kernel_check_true
private theorem target86461 : target (flat 86461) = 35047 := of_decide_eq_true (by kernel_check_true)

private theorem move86462 : moveTest 86462 = true := by kernel_check_true
private theorem target86462 : target (flat 86462) = 35076 := of_decide_eq_true (by kernel_check_true)

theorem moves9 (a : ℕ) (lo : 86458 ≤ a) (hi : a < 86463) :
    CheckedAddress a := by
  have choice : a = 86458 ∨ a = 86459 ∨ a = 86460 ∨ a = 86461 ∨ a = 86462 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target86458]
    exact ⟨move86458, price35077⟩
  · unfold CheckedAddress
    rw [target86459]
    exact ⟨move86459, price35074⟩
  · unfold CheckedAddress
    rw [target86460]
    exact ⟨move86460, price35045⟩
  · unfold CheckedAddress
    rw [target86461]
    exact ⟨move86461, price35047⟩
  · unfold CheckedAddress
    rw [target86462]
    exact ⟨move86462, price35076⟩

end Levine.RankThreeLowCharts.Chart613
