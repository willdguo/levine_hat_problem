import Levine.RankThreeLowCharts.Chart236SharedShards.Input
import Levine.RankThreeLowCharts.Chart236SharedShards.Prices002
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

private theorem move48302 : moveTest 48302 = true := by kernel_check_true
private theorem target48302 : target (flat 48302) = 16908 := of_decide_eq_true (by kernel_check_true)

private theorem move48303 : moveTest 48303 = true := by kernel_check_true
private theorem target48303 : target (flat 48303) = 16912 := of_decide_eq_true (by kernel_check_true)

private theorem move48304 : moveTest 48304 = true := by kernel_check_true
private theorem target48304 : target (flat 48304) = 16907 := of_decide_eq_true (by kernel_check_true)

private theorem move48305 : moveTest 48305 = true := by kernel_check_true
private theorem target48305 : target (flat 48305) = 16908 := of_decide_eq_true (by kernel_check_true)

private theorem move48306 : moveTest 48306 = true := by kernel_check_true
private theorem target48306 : target (flat 48306) = 16918 := of_decide_eq_true (by kernel_check_true)

private theorem move48307 : moveTest 48307 = true := by kernel_check_true
private theorem target48307 : target (flat 48307) = 16926 := of_decide_eq_true (by kernel_check_true)

private theorem move48308 : moveTest 48308 = true := by kernel_check_true
private theorem target48308 : target (flat 48308) = 16921 := of_decide_eq_true (by kernel_check_true)

private theorem move48309 : moveTest 48309 = true := by kernel_check_true
private theorem target48309 : target (flat 48309) = 16911 := of_decide_eq_true (by kernel_check_true)

theorem moves18 (a : ℕ) (lo : 48302 ≤ a) (hi : a < 48310) :
    CheckedAddress a := by
  have choice : a = 48302 ∨ a = 48303 ∨ a = 48304 ∨ a = 48305 ∨ a = 48306 ∨ a = 48307 ∨ a = 48308 ∨ a = 48309 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target48302]
    exact ⟨move48302, price16908⟩
  · unfold CheckedAddress
    rw [target48303]
    exact ⟨move48303, price16912⟩
  · unfold CheckedAddress
    rw [target48304]
    exact ⟨move48304, price16907⟩
  · unfold CheckedAddress
    rw [target48305]
    exact ⟨move48305, price16908⟩
  · unfold CheckedAddress
    rw [target48306]
    exact ⟨move48306, price16918⟩
  · unfold CheckedAddress
    rw [target48307]
    exact ⟨move48307, price16926⟩
  · unfold CheckedAddress
    rw [target48308]
    exact ⟨move48308, price16921⟩
  · unfold CheckedAddress
    rw [target48309]
    exact ⟨move48309, price16911⟩

end Levine.RankThreeLowCharts.Chart236
