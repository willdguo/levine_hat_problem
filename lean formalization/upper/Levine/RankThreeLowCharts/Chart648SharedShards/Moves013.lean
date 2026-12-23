import Levine.RankThreeLowCharts.Chart648SharedShards.Input
import Levine.RankThreeLowCharts.Chart648SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart648SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart648SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart648SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart648SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart648SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart648SharedShards.Prices015

namespace Levine.RankThreeLowCharts.Chart648
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move89232 : moveTest 89232 = true := by kernel_check_true
private theorem target89232 : target (flat 89232) = 36412 := of_decide_eq_true (by kernel_check_true)

private theorem move89233 : moveTest 89233 = true := by kernel_check_true
private theorem target89233 : target (flat 89233) = 36396 := of_decide_eq_true (by kernel_check_true)

private theorem move89234 : moveTest 89234 = true := by kernel_check_true
private theorem target89234 : target (flat 89234) = 36384 := of_decide_eq_true (by kernel_check_true)

private theorem move89235 : moveTest 89235 = true := by kernel_check_true
private theorem target89235 : target (flat 89235) = 36400 := of_decide_eq_true (by kernel_check_true)

private theorem move89236 : moveTest 89236 = true := by kernel_check_true
private theorem target89236 : target (flat 89236) = 36411 := of_decide_eq_true (by kernel_check_true)

private theorem move89237 : moveTest 89237 = true := by kernel_check_true
private theorem target89237 : target (flat 89237) = 36406 := of_decide_eq_true (by kernel_check_true)

private theorem move89238 : moveTest 89238 = true := by kernel_check_true
private theorem target89238 : target (flat 89238) = 36394 := of_decide_eq_true (by kernel_check_true)

private theorem move89239 : moveTest 89239 = true := by kernel_check_true
private theorem target89239 : target (flat 89239) = 36384 := of_decide_eq_true (by kernel_check_true)

theorem moves13 (a : ℕ) (lo : 89232 ≤ a) (hi : a < 89240) :
    CheckedAddress a := by
  have choice : a = 89232 ∨ a = 89233 ∨ a = 89234 ∨ a = 89235 ∨ a = 89236 ∨ a = 89237 ∨ a = 89238 ∨ a = 89239 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target89232]
    exact ⟨move89232, price36412⟩
  · unfold CheckedAddress
    rw [target89233]
    exact ⟨move89233, price36396⟩
  · unfold CheckedAddress
    rw [target89234]
    exact ⟨move89234, price36384⟩
  · unfold CheckedAddress
    rw [target89235]
    exact ⟨move89235, price36400⟩
  · unfold CheckedAddress
    rw [target89236]
    exact ⟨move89236, price36411⟩
  · unfold CheckedAddress
    rw [target89237]
    exact ⟨move89237, price36406⟩
  · unfold CheckedAddress
    rw [target89238]
    exact ⟨move89238, price36394⟩
  · unfold CheckedAddress
    rw [target89239]
    exact ⟨move89239, price36384⟩

end Levine.RankThreeLowCharts.Chart648
