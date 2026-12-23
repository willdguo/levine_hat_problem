import Levine.RankThreeLowCharts.Chart236SharedShards.Input
import Levine.RankThreeLowCharts.Chart236SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart236SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart236SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart236SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart236SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart236SharedShards.Prices012

namespace Levine.RankThreeLowCharts.Chart236
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move48246 : moveTest 48246 = true := by kernel_check_true
private theorem target48246 : target (flat 48246) = 16916 := of_decide_eq_true (by kernel_check_true)

private theorem move48247 : moveTest 48247 = true := by kernel_check_true
private theorem target48247 : target (flat 48247) = 16916 := of_decide_eq_true (by kernel_check_true)

private theorem move48248 : moveTest 48248 = true := by kernel_check_true
private theorem target48248 : target (flat 48248) = 16906 := of_decide_eq_true (by kernel_check_true)

private theorem move48249 : moveTest 48249 = true := by kernel_check_true
private theorem target48249 : target (flat 48249) = 16906 := of_decide_eq_true (by kernel_check_true)

private theorem move48250 : moveTest 48250 = true := by kernel_check_true
private theorem target48250 : target (flat 48250) = 16923 := of_decide_eq_true (by kernel_check_true)

private theorem move48251 : moveTest 48251 = true := by kernel_check_true
private theorem target48251 : target (flat 48251) = 16928 := of_decide_eq_true (by kernel_check_true)

private theorem move48252 : moveTest 48252 = true := by kernel_check_true
private theorem target48252 : target (flat 48252) = 16920 := of_decide_eq_true (by kernel_check_true)

private theorem move48253 : moveTest 48253 = true := by kernel_check_true
private theorem target48253 : target (flat 48253) = 16914 := of_decide_eq_true (by kernel_check_true)

theorem moves11 (a : ℕ) (lo : 48246 ≤ a) (hi : a < 48254) :
    CheckedAddress a := by
  have choice : a = 48246 ∨ a = 48247 ∨ a = 48248 ∨ a = 48249 ∨ a = 48250 ∨ a = 48251 ∨ a = 48252 ∨ a = 48253 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target48246]
    exact ⟨move48246, price16916⟩
  · unfold CheckedAddress
    rw [target48247]
    exact ⟨move48247, price16916⟩
  · unfold CheckedAddress
    rw [target48248]
    exact ⟨move48248, price16906⟩
  · unfold CheckedAddress
    rw [target48249]
    exact ⟨move48249, price16906⟩
  · unfold CheckedAddress
    rw [target48250]
    exact ⟨move48250, price16923⟩
  · unfold CheckedAddress
    rw [target48251]
    exact ⟨move48251, price16928⟩
  · unfold CheckedAddress
    rw [target48252]
    exact ⟨move48252, price16920⟩
  · unfold CheckedAddress
    rw [target48253]
    exact ⟨move48253, price16914⟩

end Levine.RankThreeLowCharts.Chart236
