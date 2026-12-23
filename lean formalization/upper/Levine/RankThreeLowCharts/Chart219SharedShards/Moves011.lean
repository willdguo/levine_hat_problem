import Levine.RankThreeLowCharts.Chart219SharedShards.Input
import Levine.RankThreeLowCharts.Chart219SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart219SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart219SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart219SharedShards.Prices013

namespace Levine.RankThreeLowCharts.Chart219
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move45481 : moveTest 45481 = true := by kernel_check_true
private theorem target45481 : target (flat 45481) = 16643 := of_decide_eq_true (by kernel_check_true)

private theorem move45482 : moveTest 45482 = true := by kernel_check_true
private theorem target45482 : target (flat 45482) = 16643 := of_decide_eq_true (by kernel_check_true)

private theorem move45483 : moveTest 45483 = true := by kernel_check_true
private theorem target45483 : target (flat 45483) = 16634 := of_decide_eq_true (by kernel_check_true)

private theorem move45484 : moveTest 45484 = true := by kernel_check_true
private theorem target45484 : target (flat 45484) = 16635 := of_decide_eq_true (by kernel_check_true)

private theorem move45485 : moveTest 45485 = true := by kernel_check_true
private theorem target45485 : target (flat 45485) = 16635 := of_decide_eq_true (by kernel_check_true)

private theorem move45486 : moveTest 45486 = true := by kernel_check_true
private theorem target45486 : target (flat 45486) = 16634 := of_decide_eq_true (by kernel_check_true)

private theorem move45487 : moveTest 45487 = true := by kernel_check_true
private theorem target45487 : target (flat 45487) = 16625 := of_decide_eq_true (by kernel_check_true)

private theorem move45488 : moveTest 45488 = true := by kernel_check_true
private theorem target45488 : target (flat 45488) = 16625 := of_decide_eq_true (by kernel_check_true)

theorem moves11 (a : ℕ) (lo : 45481 ≤ a) (hi : a < 45489) :
    CheckedAddress a := by
  have choice : a = 45481 ∨ a = 45482 ∨ a = 45483 ∨ a = 45484 ∨ a = 45485 ∨ a = 45486 ∨ a = 45487 ∨ a = 45488 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target45481]
    exact ⟨move45481, price16643⟩
  · unfold CheckedAddress
    rw [target45482]
    exact ⟨move45482, price16643⟩
  · unfold CheckedAddress
    rw [target45483]
    exact ⟨move45483, price16634⟩
  · unfold CheckedAddress
    rw [target45484]
    exact ⟨move45484, price16635⟩
  · unfold CheckedAddress
    rw [target45485]
    exact ⟨move45485, price16635⟩
  · unfold CheckedAddress
    rw [target45486]
    exact ⟨move45486, price16634⟩
  · unfold CheckedAddress
    rw [target45487]
    exact ⟨move45487, price16625⟩
  · unfold CheckedAddress
    rw [target45488]
    exact ⟨move45488, price16625⟩

end Levine.RankThreeLowCharts.Chart219
