import Levine.RankThreeLowCharts.Chart899SharedShards.Input
import Levine.RankThreeLowCharts.Chart899SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart899SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart899SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart899SharedShards.Prices017
import Levine.RankThreeLowCharts.Chart899SharedShards.Prices018

namespace Levine.RankThreeLowCharts.Chart899
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move101231 : moveTest 101231 = true := by kernel_check_true
private theorem target101231 : target (flat 101231) = 43613 := of_decide_eq_true (by kernel_check_true)

private theorem move101232 : moveTest 101232 = true := by kernel_check_true
private theorem target101232 : target (flat 101232) = 43582 := of_decide_eq_true (by kernel_check_true)

private theorem move101233 : moveTest 101233 = true := by kernel_check_true
private theorem target101233 : target (flat 101233) = 43580 := of_decide_eq_true (by kernel_check_true)

private theorem move101234 : moveTest 101234 = true := by kernel_check_true
private theorem target101234 : target (flat 101234) = 43580 := of_decide_eq_true (by kernel_check_true)

private theorem move101235 : moveTest 101235 = true := by kernel_check_true
private theorem target101235 : target (flat 101235) = 43583 := of_decide_eq_true (by kernel_check_true)

private theorem move101236 : moveTest 101236 = true := by kernel_check_true
private theorem target101236 : target (flat 101236) = 43587 := of_decide_eq_true (by kernel_check_true)

private theorem move101237 : moveTest 101237 = true := by kernel_check_true
private theorem target101237 : target (flat 101237) = 43587 := of_decide_eq_true (by kernel_check_true)

private theorem move101238 : moveTest 101238 = true := by kernel_check_true
private theorem target101238 : target (flat 101238) = 43614 := of_decide_eq_true (by kernel_check_true)

theorem moves2 (a : ℕ) (lo : 101231 ≤ a) (hi : a < 101239) :
    CheckedAddress a := by
  have choice : a = 101231 ∨ a = 101232 ∨ a = 101233 ∨ a = 101234 ∨ a = 101235 ∨ a = 101236 ∨ a = 101237 ∨ a = 101238 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target101231]
    exact ⟨move101231, price43613⟩
  · unfold CheckedAddress
    rw [target101232]
    exact ⟨move101232, price43582⟩
  · unfold CheckedAddress
    rw [target101233]
    exact ⟨move101233, price43580⟩
  · unfold CheckedAddress
    rw [target101234]
    exact ⟨move101234, price43580⟩
  · unfold CheckedAddress
    rw [target101235]
    exact ⟨move101235, price43583⟩
  · unfold CheckedAddress
    rw [target101236]
    exact ⟨move101236, price43587⟩
  · unfold CheckedAddress
    rw [target101237]
    exact ⟨move101237, price43587⟩
  · unfold CheckedAddress
    rw [target101238]
    exact ⟨move101238, price43614⟩

end Levine.RankThreeLowCharts.Chart899
