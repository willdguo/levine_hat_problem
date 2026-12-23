import Levine.RankThreeLowCharts.Chart219SharedShards.Input
import Levine.RankThreeLowCharts.Chart219SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart219SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart219SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart219SharedShards.Prices007

namespace Levine.RankThreeLowCharts.Chart219
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move45673 : moveTest 45673 = true := by kernel_check_true
private theorem target45673 : target (flat 45673) = 16627 := of_decide_eq_true (by kernel_check_true)

private theorem move45674 : moveTest 45674 = true := by kernel_check_true
private theorem target45674 : target (flat 45674) = 16627 := of_decide_eq_true (by kernel_check_true)

private theorem move45675 : moveTest 45675 = true := by kernel_check_true
private theorem target45675 : target (flat 45675) = 16627 := of_decide_eq_true (by kernel_check_true)

private theorem move45676 : moveTest 45676 = true := by kernel_check_true
private theorem target45676 : target (flat 45676) = 16631 := of_decide_eq_true (by kernel_check_true)

private theorem move45677 : moveTest 45677 = true := by kernel_check_true
private theorem target45677 : target (flat 45677) = 16629 := of_decide_eq_true (by kernel_check_true)

private theorem move45678 : moveTest 45678 = true := by kernel_check_true
private theorem target45678 : target (flat 45678) = 16629 := of_decide_eq_true (by kernel_check_true)

private theorem move45679 : moveTest 45679 = true := by kernel_check_true
private theorem target45679 : target (flat 45679) = 16619 := of_decide_eq_true (by kernel_check_true)

private theorem move45680 : moveTest 45680 = true := by kernel_check_true
private theorem target45680 : target (flat 45680) = 16620 := of_decide_eq_true (by kernel_check_true)

theorem moves35 (a : ℕ) (lo : 45673 ≤ a) (hi : a < 45681) :
    CheckedAddress a := by
  have choice : a = 45673 ∨ a = 45674 ∨ a = 45675 ∨ a = 45676 ∨ a = 45677 ∨ a = 45678 ∨ a = 45679 ∨ a = 45680 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target45673]
    exact ⟨move45673, price16627⟩
  · unfold CheckedAddress
    rw [target45674]
    exact ⟨move45674, price16627⟩
  · unfold CheckedAddress
    rw [target45675]
    exact ⟨move45675, price16627⟩
  · unfold CheckedAddress
    rw [target45676]
    exact ⟨move45676, price16631⟩
  · unfold CheckedAddress
    rw [target45677]
    exact ⟨move45677, price16629⟩
  · unfold CheckedAddress
    rw [target45678]
    exact ⟨move45678, price16629⟩
  · unfold CheckedAddress
    rw [target45679]
    exact ⟨move45679, price16619⟩
  · unfold CheckedAddress
    rw [target45680]
    exact ⟨move45680, price16620⟩

end Levine.RankThreeLowCharts.Chart219
