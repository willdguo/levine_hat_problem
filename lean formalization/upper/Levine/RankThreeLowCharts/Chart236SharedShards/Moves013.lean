import Levine.RankThreeLowCharts.Chart236SharedShards.Input
import Levine.RankThreeLowCharts.Chart236SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart236SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart236SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart236SharedShards.Prices012

namespace Levine.RankThreeLowCharts.Chart236
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move48262 : moveTest 48262 = true := by kernel_check_true
private theorem target48262 : target (flat 48262) = 16914 := of_decide_eq_true (by kernel_check_true)

private theorem move48263 : moveTest 48263 = true := by kernel_check_true
private theorem target48263 : target (flat 48263) = 16920 := of_decide_eq_true (by kernel_check_true)

private theorem move48264 : moveTest 48264 = true := by kernel_check_true
private theorem target48264 : target (flat 48264) = 16923 := of_decide_eq_true (by kernel_check_true)

private theorem move48265 : moveTest 48265 = true := by kernel_check_true
private theorem target48265 : target (flat 48265) = 16928 := of_decide_eq_true (by kernel_check_true)

private theorem move48266 : moveTest 48266 = true := by kernel_check_true
private theorem target48266 : target (flat 48266) = 16923 := of_decide_eq_true (by kernel_check_true)

private theorem move48267 : moveTest 48267 = true := by kernel_check_true
private theorem target48267 : target (flat 48267) = 16920 := of_decide_eq_true (by kernel_check_true)

private theorem move48268 : moveTest 48268 = true := by kernel_check_true
private theorem target48268 : target (flat 48268) = 16914 := of_decide_eq_true (by kernel_check_true)

private theorem move48269 : moveTest 48269 = true := by kernel_check_true
private theorem target48269 : target (flat 48269) = 16928 := of_decide_eq_true (by kernel_check_true)

theorem moves13 (a : ℕ) (lo : 48262 ≤ a) (hi : a < 48270) :
    CheckedAddress a := by
  have choice : a = 48262 ∨ a = 48263 ∨ a = 48264 ∨ a = 48265 ∨ a = 48266 ∨ a = 48267 ∨ a = 48268 ∨ a = 48269 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target48262]
    exact ⟨move48262, price16914⟩
  · unfold CheckedAddress
    rw [target48263]
    exact ⟨move48263, price16920⟩
  · unfold CheckedAddress
    rw [target48264]
    exact ⟨move48264, price16923⟩
  · unfold CheckedAddress
    rw [target48265]
    exact ⟨move48265, price16928⟩
  · unfold CheckedAddress
    rw [target48266]
    exact ⟨move48266, price16923⟩
  · unfold CheckedAddress
    rw [target48267]
    exact ⟨move48267, price16920⟩
  · unfold CheckedAddress
    rw [target48268]
    exact ⟨move48268, price16914⟩
  · unfold CheckedAddress
    rw [target48269]
    exact ⟨move48269, price16928⟩

end Levine.RankThreeLowCharts.Chart236
