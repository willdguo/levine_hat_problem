import Levine.RankThreeLowCharts.Chart236SharedShards.Input
import Levine.RankThreeLowCharts.Chart236SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart236SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart236SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart236SharedShards.Prices011

namespace Levine.RankThreeLowCharts.Chart236
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move48382 : moveTest 48382 = true := by kernel_check_true
private theorem target48382 : target (flat 48382) = 16921 := of_decide_eq_true (by kernel_check_true)

private theorem move48383 : moveTest 48383 = true := by kernel_check_true
private theorem target48383 : target (flat 48383) = 16912 := of_decide_eq_true (by kernel_check_true)

private theorem move48384 : moveTest 48384 = true := by kernel_check_true
private theorem target48384 : target (flat 48384) = 16912 := of_decide_eq_true (by kernel_check_true)

private theorem move48385 : moveTest 48385 = true := by kernel_check_true
private theorem target48385 : target (flat 48385) = 16926 := of_decide_eq_true (by kernel_check_true)

private theorem move48386 : moveTest 48386 = true := by kernel_check_true
private theorem target48386 : target (flat 48386) = 16921 := of_decide_eq_true (by kernel_check_true)

private theorem move48387 : moveTest 48387 = true := by kernel_check_true
private theorem target48387 : target (flat 48387) = 16918 := of_decide_eq_true (by kernel_check_true)

private theorem move48388 : moveTest 48388 = true := by kernel_check_true
private theorem target48388 : target (flat 48388) = 16926 := of_decide_eq_true (by kernel_check_true)

private theorem move48389 : moveTest 48389 = true := by kernel_check_true
private theorem target48389 : target (flat 48389) = 16918 := of_decide_eq_true (by kernel_check_true)

theorem moves28 (a : ℕ) (lo : 48382 ≤ a) (hi : a < 48390) :
    CheckedAddress a := by
  have choice : a = 48382 ∨ a = 48383 ∨ a = 48384 ∨ a = 48385 ∨ a = 48386 ∨ a = 48387 ∨ a = 48388 ∨ a = 48389 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target48382]
    exact ⟨move48382, price16921⟩
  · unfold CheckedAddress
    rw [target48383]
    exact ⟨move48383, price16912⟩
  · unfold CheckedAddress
    rw [target48384]
    exact ⟨move48384, price16912⟩
  · unfold CheckedAddress
    rw [target48385]
    exact ⟨move48385, price16926⟩
  · unfold CheckedAddress
    rw [target48386]
    exact ⟨move48386, price16921⟩
  · unfold CheckedAddress
    rw [target48387]
    exact ⟨move48387, price16918⟩
  · unfold CheckedAddress
    rw [target48388]
    exact ⟨move48388, price16926⟩
  · unfold CheckedAddress
    rw [target48389]
    exact ⟨move48389, price16918⟩

end Levine.RankThreeLowCharts.Chart236
