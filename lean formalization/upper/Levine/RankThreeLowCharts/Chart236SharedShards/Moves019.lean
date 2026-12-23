import Levine.RankThreeLowCharts.Chart236SharedShards.Input
import Levine.RankThreeLowCharts.Chart236SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart236SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart236SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart236SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart236SharedShards.Prices012

namespace Levine.RankThreeLowCharts.Chart236
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move48310 : moveTest 48310 = true := by kernel_check_true
private theorem target48310 : target (flat 48310) = 16915 := of_decide_eq_true (by kernel_check_true)

private theorem move48311 : moveTest 48311 = true := by kernel_check_true
private theorem target48311 : target (flat 48311) = 16927 := of_decide_eq_true (by kernel_check_true)

private theorem move48312 : moveTest 48312 = true := by kernel_check_true
private theorem target48312 : target (flat 48312) = 16915 := of_decide_eq_true (by kernel_check_true)

private theorem move48313 : moveTest 48313 = true := by kernel_check_true
private theorem target48313 : target (flat 48313) = 16908 := of_decide_eq_true (by kernel_check_true)

private theorem move48314 : moveTest 48314 = true := by kernel_check_true
private theorem target48314 : target (flat 48314) = 16912 := of_decide_eq_true (by kernel_check_true)

private theorem move48315 : moveTest 48315 = true := by kernel_check_true
private theorem target48315 : target (flat 48315) = 16907 := of_decide_eq_true (by kernel_check_true)

private theorem move48316 : moveTest 48316 = true := by kernel_check_true
private theorem target48316 : target (flat 48316) = 16908 := of_decide_eq_true (by kernel_check_true)

private theorem move48317 : moveTest 48317 = true := by kernel_check_true
private theorem target48317 : target (flat 48317) = 16926 := of_decide_eq_true (by kernel_check_true)

theorem moves19 (a : ℕ) (lo : 48310 ≤ a) (hi : a < 48318) :
    CheckedAddress a := by
  have choice : a = 48310 ∨ a = 48311 ∨ a = 48312 ∨ a = 48313 ∨ a = 48314 ∨ a = 48315 ∨ a = 48316 ∨ a = 48317 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target48310]
    exact ⟨move48310, price16915⟩
  · unfold CheckedAddress
    rw [target48311]
    exact ⟨move48311, price16927⟩
  · unfold CheckedAddress
    rw [target48312]
    exact ⟨move48312, price16915⟩
  · unfold CheckedAddress
    rw [target48313]
    exact ⟨move48313, price16908⟩
  · unfold CheckedAddress
    rw [target48314]
    exact ⟨move48314, price16912⟩
  · unfold CheckedAddress
    rw [target48315]
    exact ⟨move48315, price16907⟩
  · unfold CheckedAddress
    rw [target48316]
    exact ⟨move48316, price16908⟩
  · unfold CheckedAddress
    rw [target48317]
    exact ⟨move48317, price16926⟩

end Levine.RankThreeLowCharts.Chart236
