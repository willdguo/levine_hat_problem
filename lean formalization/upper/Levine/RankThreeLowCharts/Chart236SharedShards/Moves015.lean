import Levine.RankThreeLowCharts.Chart236SharedShards.Input
import Levine.RankThreeLowCharts.Chart236SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart236SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart236SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart236SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart236SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart236SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart236SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart236SharedShards.Prices013

namespace Levine.RankThreeLowCharts.Chart236
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move48278 : moveTest 48278 = true := by kernel_check_true
private theorem target48278 : target (flat 48278) = 16924 := of_decide_eq_true (by kernel_check_true)

private theorem move48279 : moveTest 48279 = true := by kernel_check_true
private theorem target48279 : target (flat 48279) = 16929 := of_decide_eq_true (by kernel_check_true)

private theorem move48280 : moveTest 48280 = true := by kernel_check_true
private theorem target48280 : target (flat 48280) = 16916 := of_decide_eq_true (by kernel_check_true)

private theorem move48281 : moveTest 48281 = true := by kernel_check_true
private theorem target48281 : target (flat 48281) = 16906 := of_decide_eq_true (by kernel_check_true)

private theorem move48282 : moveTest 48282 = true := by kernel_check_true
private theorem target48282 : target (flat 48282) = 16922 := of_decide_eq_true (by kernel_check_true)

private theorem move48283 : moveTest 48283 = true := by kernel_check_true
private theorem target48283 : target (flat 48283) = 16903 := of_decide_eq_true (by kernel_check_true)

private theorem move48284 : moveTest 48284 = true := by kernel_check_true
private theorem target48284 : target (flat 48284) = 16919 := of_decide_eq_true (by kernel_check_true)

private theorem move48285 : moveTest 48285 = true := by kernel_check_true
private theorem target48285 : target (flat 48285) = 16913 := of_decide_eq_true (by kernel_check_true)

theorem moves15 (a : ℕ) (lo : 48278 ≤ a) (hi : a < 48286) :
    CheckedAddress a := by
  have choice : a = 48278 ∨ a = 48279 ∨ a = 48280 ∨ a = 48281 ∨ a = 48282 ∨ a = 48283 ∨ a = 48284 ∨ a = 48285 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target48278]
    exact ⟨move48278, price16924⟩
  · unfold CheckedAddress
    rw [target48279]
    exact ⟨move48279, price16929⟩
  · unfold CheckedAddress
    rw [target48280]
    exact ⟨move48280, price16916⟩
  · unfold CheckedAddress
    rw [target48281]
    exact ⟨move48281, price16906⟩
  · unfold CheckedAddress
    rw [target48282]
    exact ⟨move48282, price16922⟩
  · unfold CheckedAddress
    rw [target48283]
    exact ⟨move48283, price16903⟩
  · unfold CheckedAddress
    rw [target48284]
    exact ⟨move48284, price16919⟩
  · unfold CheckedAddress
    rw [target48285]
    exact ⟨move48285, price16913⟩

end Levine.RankThreeLowCharts.Chart236
