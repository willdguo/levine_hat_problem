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

private theorem move48374 : moveTest 48374 = true := by kernel_check_true
private theorem target48374 : target (flat 48374) = 16926 := of_decide_eq_true (by kernel_check_true)

private theorem move48375 : moveTest 48375 = true := by kernel_check_true
private theorem target48375 : target (flat 48375) = 16926 := of_decide_eq_true (by kernel_check_true)

private theorem move48376 : moveTest 48376 = true := by kernel_check_true
private theorem target48376 : target (flat 48376) = 16912 := of_decide_eq_true (by kernel_check_true)

private theorem move48377 : moveTest 48377 = true := by kernel_check_true
private theorem target48377 : target (flat 48377) = 16921 := of_decide_eq_true (by kernel_check_true)

private theorem move48378 : moveTest 48378 = true := by kernel_check_true
private theorem target48378 : target (flat 48378) = 16926 := of_decide_eq_true (by kernel_check_true)

private theorem move48379 : moveTest 48379 = true := by kernel_check_true
private theorem target48379 : target (flat 48379) = 16918 := of_decide_eq_true (by kernel_check_true)

private theorem move48380 : moveTest 48380 = true := by kernel_check_true
private theorem target48380 : target (flat 48380) = 16918 := of_decide_eq_true (by kernel_check_true)

private theorem move48381 : moveTest 48381 = true := by kernel_check_true
private theorem target48381 : target (flat 48381) = 16926 := of_decide_eq_true (by kernel_check_true)

theorem moves27 (a : ℕ) (lo : 48374 ≤ a) (hi : a < 48382) :
    CheckedAddress a := by
  have choice : a = 48374 ∨ a = 48375 ∨ a = 48376 ∨ a = 48377 ∨ a = 48378 ∨ a = 48379 ∨ a = 48380 ∨ a = 48381 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target48374]
    exact ⟨move48374, price16926⟩
  · unfold CheckedAddress
    rw [target48375]
    exact ⟨move48375, price16926⟩
  · unfold CheckedAddress
    rw [target48376]
    exact ⟨move48376, price16912⟩
  · unfold CheckedAddress
    rw [target48377]
    exact ⟨move48377, price16921⟩
  · unfold CheckedAddress
    rw [target48378]
    exact ⟨move48378, price16926⟩
  · unfold CheckedAddress
    rw [target48379]
    exact ⟨move48379, price16918⟩
  · unfold CheckedAddress
    rw [target48380]
    exact ⟨move48380, price16918⟩
  · unfold CheckedAddress
    rw [target48381]
    exact ⟨move48381, price16926⟩

end Levine.RankThreeLowCharts.Chart236
