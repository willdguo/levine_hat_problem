import Levine.RankThreeLowCharts.Chart255SharedShards.Input
import Levine.RankThreeLowCharts.Chart255SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart255SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart255SharedShards.Prices015
import Levine.RankThreeLowCharts.Chart255SharedShards.Prices016

namespace Levine.RankThreeLowCharts.Chart255
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move51268 : moveTest 51268 = true := by kernel_check_true
private theorem target51268 : target (flat 51268) = 17507 := of_decide_eq_true (by kernel_check_true)

private theorem move51269 : moveTest 51269 = true := by kernel_check_true
private theorem target51269 : target (flat 51269) = 17544 := of_decide_eq_true (by kernel_check_true)

private theorem move51270 : moveTest 51270 = true := by kernel_check_true
private theorem target51270 : target (flat 51270) = 17558 := of_decide_eq_true (by kernel_check_true)

private theorem move51271 : moveTest 51271 = true := by kernel_check_true
private theorem target51271 : target (flat 51271) = 17539 := of_decide_eq_true (by kernel_check_true)

private theorem move51272 : moveTest 51272 = true := by kernel_check_true
private theorem target51272 : target (flat 51272) = 17554 := of_decide_eq_true (by kernel_check_true)

private theorem move51273 : moveTest 51273 = true := by kernel_check_true
private theorem target51273 : target (flat 51273) = 17556 := of_decide_eq_true (by kernel_check_true)

theorem moves12 (a : ℕ) (lo : 51268 ≤ a) (hi : a < 51274) :
    CheckedAddress a := by
  have choice : a = 51268 ∨ a = 51269 ∨ a = 51270 ∨ a = 51271 ∨ a = 51272 ∨ a = 51273 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target51268]
    exact ⟨move51268, price17507⟩
  · unfold CheckedAddress
    rw [target51269]
    exact ⟨move51269, price17544⟩
  · unfold CheckedAddress
    rw [target51270]
    exact ⟨move51270, price17558⟩
  · unfold CheckedAddress
    rw [target51271]
    exact ⟨move51271, price17539⟩
  · unfold CheckedAddress
    rw [target51272]
    exact ⟨move51272, price17554⟩
  · unfold CheckedAddress
    rw [target51273]
    exact ⟨move51273, price17556⟩

end Levine.RankThreeLowCharts.Chart255
