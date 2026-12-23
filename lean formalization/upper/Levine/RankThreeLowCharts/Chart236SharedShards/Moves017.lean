import Levine.RankThreeLowCharts.Chart236SharedShards.Input
import Levine.RankThreeLowCharts.Chart236SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart236SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart236SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart236SharedShards.Prices011

namespace Levine.RankThreeLowCharts.Chart236
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move48294 : moveTest 48294 = true := by kernel_check_true
private theorem target48294 : target (flat 48294) = 16922 := of_decide_eq_true (by kernel_check_true)

private theorem move48295 : moveTest 48295 = true := by kernel_check_true
private theorem target48295 : target (flat 48295) = 16925 := of_decide_eq_true (by kernel_check_true)

private theorem move48296 : moveTest 48296 = true := by kernel_check_true
private theorem target48296 : target (flat 48296) = 16919 := of_decide_eq_true (by kernel_check_true)

private theorem move48297 : moveTest 48297 = true := by kernel_check_true
private theorem target48297 : target (flat 48297) = 16913 := of_decide_eq_true (by kernel_check_true)

private theorem move48298 : moveTest 48298 = true := by kernel_check_true
private theorem target48298 : target (flat 48298) = 16925 := of_decide_eq_true (by kernel_check_true)

private theorem move48299 : moveTest 48299 = true := by kernel_check_true
private theorem target48299 : target (flat 48299) = 16922 := of_decide_eq_true (by kernel_check_true)

private theorem move48300 : moveTest 48300 = true := by kernel_check_true
private theorem target48300 : target (flat 48300) = 16919 := of_decide_eq_true (by kernel_check_true)

private theorem move48301 : moveTest 48301 = true := by kernel_check_true
private theorem target48301 : target (flat 48301) = 16913 := of_decide_eq_true (by kernel_check_true)

theorem moves17 (a : ℕ) (lo : 48294 ≤ a) (hi : a < 48302) :
    CheckedAddress a := by
  have choice : a = 48294 ∨ a = 48295 ∨ a = 48296 ∨ a = 48297 ∨ a = 48298 ∨ a = 48299 ∨ a = 48300 ∨ a = 48301 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target48294]
    exact ⟨move48294, price16922⟩
  · unfold CheckedAddress
    rw [target48295]
    exact ⟨move48295, price16925⟩
  · unfold CheckedAddress
    rw [target48296]
    exact ⟨move48296, price16919⟩
  · unfold CheckedAddress
    rw [target48297]
    exact ⟨move48297, price16913⟩
  · unfold CheckedAddress
    rw [target48298]
    exact ⟨move48298, price16925⟩
  · unfold CheckedAddress
    rw [target48299]
    exact ⟨move48299, price16922⟩
  · unfold CheckedAddress
    rw [target48300]
    exact ⟨move48300, price16919⟩
  · unfold CheckedAddress
    rw [target48301]
    exact ⟨move48301, price16913⟩

end Levine.RankThreeLowCharts.Chart236
