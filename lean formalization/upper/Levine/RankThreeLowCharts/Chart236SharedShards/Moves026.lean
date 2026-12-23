import Levine.RankThreeLowCharts.Chart236SharedShards.Input
import Levine.RankThreeLowCharts.Chart236SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart236SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart236SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart236SharedShards.Prices009

namespace Levine.RankThreeLowCharts.Chart236
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move48366 : moveTest 48366 = true := by kernel_check_true
private theorem target48366 : target (flat 48366) = 16915 := of_decide_eq_true (by kernel_check_true)

private theorem move48367 : moveTest 48367 = true := by kernel_check_true
private theorem target48367 : target (flat 48367) = 16911 := of_decide_eq_true (by kernel_check_true)

private theorem move48368 : moveTest 48368 = true := by kernel_check_true
private theorem target48368 : target (flat 48368) = 16912 := of_decide_eq_true (by kernel_check_true)

private theorem move48369 : moveTest 48369 = true := by kernel_check_true
private theorem target48369 : target (flat 48369) = 16921 := of_decide_eq_true (by kernel_check_true)

private theorem move48370 : moveTest 48370 = true := by kernel_check_true
private theorem target48370 : target (flat 48370) = 16918 := of_decide_eq_true (by kernel_check_true)

private theorem move48371 : moveTest 48371 = true := by kernel_check_true
private theorem target48371 : target (flat 48371) = 16918 := of_decide_eq_true (by kernel_check_true)

private theorem move48372 : moveTest 48372 = true := by kernel_check_true
private theorem target48372 : target (flat 48372) = 16921 := of_decide_eq_true (by kernel_check_true)

private theorem move48373 : moveTest 48373 = true := by kernel_check_true
private theorem target48373 : target (flat 48373) = 16912 := of_decide_eq_true (by kernel_check_true)

theorem moves26 (a : ℕ) (lo : 48366 ≤ a) (hi : a < 48374) :
    CheckedAddress a := by
  have choice : a = 48366 ∨ a = 48367 ∨ a = 48368 ∨ a = 48369 ∨ a = 48370 ∨ a = 48371 ∨ a = 48372 ∨ a = 48373 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target48366]
    exact ⟨move48366, price16915⟩
  · unfold CheckedAddress
    rw [target48367]
    exact ⟨move48367, price16911⟩
  · unfold CheckedAddress
    rw [target48368]
    exact ⟨move48368, price16912⟩
  · unfold CheckedAddress
    rw [target48369]
    exact ⟨move48369, price16921⟩
  · unfold CheckedAddress
    rw [target48370]
    exact ⟨move48370, price16918⟩
  · unfold CheckedAddress
    rw [target48371]
    exact ⟨move48371, price16918⟩
  · unfold CheckedAddress
    rw [target48372]
    exact ⟨move48372, price16921⟩
  · unfold CheckedAddress
    rw [target48373]
    exact ⟨move48373, price16912⟩

end Levine.RankThreeLowCharts.Chart236
