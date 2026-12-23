import Levine.RankThreeLowCharts.Chart219SharedShards.Input
import Levine.RankThreeLowCharts.Chart219SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart219SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart219SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart219SharedShards.Prices010

namespace Levine.RankThreeLowCharts.Chart219
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move45649 : moveTest 45649 = true := by kernel_check_true
private theorem target45649 : target (flat 45649) = 16629 := of_decide_eq_true (by kernel_check_true)

private theorem move45650 : moveTest 45650 = true := by kernel_check_true
private theorem target45650 : target (flat 45650) = 16619 := of_decide_eq_true (by kernel_check_true)

private theorem move45651 : moveTest 45651 = true := by kernel_check_true
private theorem target45651 : target (flat 45651) = 16620 := of_decide_eq_true (by kernel_check_true)

private theorem move45652 : moveTest 45652 = true := by kernel_check_true
private theorem target45652 : target (flat 45652) = 16637 := of_decide_eq_true (by kernel_check_true)

private theorem move45653 : moveTest 45653 = true := by kernel_check_true
private theorem target45653 : target (flat 45653) = 16637 := of_decide_eq_true (by kernel_check_true)

private theorem move45654 : moveTest 45654 = true := by kernel_check_true
private theorem target45654 : target (flat 45654) = 16638 := of_decide_eq_true (by kernel_check_true)

private theorem move45655 : moveTest 45655 = true := by kernel_check_true
private theorem target45655 : target (flat 45655) = 16638 := of_decide_eq_true (by kernel_check_true)

private theorem move45656 : moveTest 45656 = true := by kernel_check_true
private theorem target45656 : target (flat 45656) = 16632 := of_decide_eq_true (by kernel_check_true)

theorem moves32 (a : ℕ) (lo : 45649 ≤ a) (hi : a < 45657) :
    CheckedAddress a := by
  have choice : a = 45649 ∨ a = 45650 ∨ a = 45651 ∨ a = 45652 ∨ a = 45653 ∨ a = 45654 ∨ a = 45655 ∨ a = 45656 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target45649]
    exact ⟨move45649, price16629⟩
  · unfold CheckedAddress
    rw [target45650]
    exact ⟨move45650, price16619⟩
  · unfold CheckedAddress
    rw [target45651]
    exact ⟨move45651, price16620⟩
  · unfold CheckedAddress
    rw [target45652]
    exact ⟨move45652, price16637⟩
  · unfold CheckedAddress
    rw [target45653]
    exact ⟨move45653, price16637⟩
  · unfold CheckedAddress
    rw [target45654]
    exact ⟨move45654, price16638⟩
  · unfold CheckedAddress
    rw [target45655]
    exact ⟨move45655, price16638⟩
  · unfold CheckedAddress
    rw [target45656]
    exact ⟨move45656, price16632⟩

end Levine.RankThreeLowCharts.Chart219
