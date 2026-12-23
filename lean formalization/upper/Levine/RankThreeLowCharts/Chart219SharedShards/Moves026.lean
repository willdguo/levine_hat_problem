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

private theorem move45601 : moveTest 45601 = true := by kernel_check_true
private theorem target45601 : target (flat 45601) = 16632 := of_decide_eq_true (by kernel_check_true)

private theorem move45602 : moveTest 45602 = true := by kernel_check_true
private theorem target45602 : target (flat 45602) = 16629 := of_decide_eq_true (by kernel_check_true)

private theorem move45603 : moveTest 45603 = true := by kernel_check_true
private theorem target45603 : target (flat 45603) = 16629 := of_decide_eq_true (by kernel_check_true)

private theorem move45604 : moveTest 45604 = true := by kernel_check_true
private theorem target45604 : target (flat 45604) = 16619 := of_decide_eq_true (by kernel_check_true)

private theorem move45605 : moveTest 45605 = true := by kernel_check_true
private theorem target45605 : target (flat 45605) = 16620 := of_decide_eq_true (by kernel_check_true)

private theorem move45606 : moveTest 45606 = true := by kernel_check_true
private theorem target45606 : target (flat 45606) = 16637 := of_decide_eq_true (by kernel_check_true)

private theorem move45607 : moveTest 45607 = true := by kernel_check_true
private theorem target45607 : target (flat 45607) = 16637 := of_decide_eq_true (by kernel_check_true)

private theorem move45608 : moveTest 45608 = true := by kernel_check_true
private theorem target45608 : target (flat 45608) = 16638 := of_decide_eq_true (by kernel_check_true)

theorem moves26 (a : ℕ) (lo : 45601 ≤ a) (hi : a < 45609) :
    CheckedAddress a := by
  have choice : a = 45601 ∨ a = 45602 ∨ a = 45603 ∨ a = 45604 ∨ a = 45605 ∨ a = 45606 ∨ a = 45607 ∨ a = 45608 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target45601]
    exact ⟨move45601, price16632⟩
  · unfold CheckedAddress
    rw [target45602]
    exact ⟨move45602, price16629⟩
  · unfold CheckedAddress
    rw [target45603]
    exact ⟨move45603, price16629⟩
  · unfold CheckedAddress
    rw [target45604]
    exact ⟨move45604, price16619⟩
  · unfold CheckedAddress
    rw [target45605]
    exact ⟨move45605, price16620⟩
  · unfold CheckedAddress
    rw [target45606]
    exact ⟨move45606, price16637⟩
  · unfold CheckedAddress
    rw [target45607]
    exact ⟨move45607, price16637⟩
  · unfold CheckedAddress
    rw [target45608]
    exact ⟨move45608, price16638⟩

end Levine.RankThreeLowCharts.Chart219
