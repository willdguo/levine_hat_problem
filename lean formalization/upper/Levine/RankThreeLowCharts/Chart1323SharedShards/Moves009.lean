import Levine.RankThreeLowCharts.Chart1323SharedShards.Input
import Levine.RankThreeLowCharts.Chart1323SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart1323SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart1323SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart1323SharedShards.Prices015
import Levine.RankThreeLowCharts.Chart1323SharedShards.Prices017
import Levine.RankThreeLowCharts.Chart1323SharedShards.Prices018

namespace Levine.RankThreeLowCharts.Chart1323
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move113458 : moveTest 113458 = true := by kernel_check_true
private theorem target113458 : target (flat 113458) = 49216 := of_decide_eq_true (by kernel_check_true)

private theorem move113459 : moveTest 113459 = true := by kernel_check_true
private theorem target113459 : target (flat 113459) = 49213 := of_decide_eq_true (by kernel_check_true)

private theorem move113460 : moveTest 113460 = true := by kernel_check_true
private theorem target113460 : target (flat 113460) = 49221 := of_decide_eq_true (by kernel_check_true)

private theorem move113461 : moveTest 113461 = true := by kernel_check_true
private theorem target113461 : target (flat 113461) = 49223 := of_decide_eq_true (by kernel_check_true)

private theorem move113462 : moveTest 113462 = true := by kernel_check_true
private theorem target113462 : target (flat 113462) = 49211 := of_decide_eq_true (by kernel_check_true)

private theorem move113463 : moveTest 113463 = true := by kernel_check_true
private theorem target113463 : target (flat 113463) = 49194 := of_decide_eq_true (by kernel_check_true)

private theorem move113464 : moveTest 113464 = true := by kernel_check_true
private theorem target113464 : target (flat 113464) = 49217 := of_decide_eq_true (by kernel_check_true)

theorem moves9 (a : ℕ) (lo : 113458 ≤ a) (hi : a < 113465) :
    CheckedAddress a := by
  have choice : a = 113458 ∨ a = 113459 ∨ a = 113460 ∨ a = 113461 ∨ a = 113462 ∨ a = 113463 ∨ a = 113464 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target113458]
    exact ⟨move113458, price49216⟩
  · unfold CheckedAddress
    rw [target113459]
    exact ⟨move113459, price49213⟩
  · unfold CheckedAddress
    rw [target113460]
    exact ⟨move113460, price49221⟩
  · unfold CheckedAddress
    rw [target113461]
    exact ⟨move113461, price49223⟩
  · unfold CheckedAddress
    rw [target113462]
    exact ⟨move113462, price49211⟩
  · unfold CheckedAddress
    rw [target113463]
    exact ⟨move113463, price49194⟩
  · unfold CheckedAddress
    rw [target113464]
    exact ⟨move113464, price49217⟩

end Levine.RankThreeLowCharts.Chart1323
