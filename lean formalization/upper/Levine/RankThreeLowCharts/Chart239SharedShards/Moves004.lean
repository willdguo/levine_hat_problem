import Levine.RankThreeLowCharts.Chart239SharedShards.Input
import Levine.RankThreeLowCharts.Chart239SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart239SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart239SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart239SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart239SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart239SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart239SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart239SharedShards.Prices013

namespace Levine.RankThreeLowCharts.Chart239
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move48456 : moveTest 48456 = true := by kernel_check_true
private theorem target48456 : target (flat 48456) = 16959 := of_decide_eq_true (by kernel_check_true)

private theorem move48457 : moveTest 48457 = true := by kernel_check_true
private theorem target48457 : target (flat 48457) = 16945 := of_decide_eq_true (by kernel_check_true)

private theorem move48458 : moveTest 48458 = true := by kernel_check_true
private theorem target48458 : target (flat 48458) = 16973 := of_decide_eq_true (by kernel_check_true)

private theorem move48459 : moveTest 48459 = true := by kernel_check_true
private theorem target48459 : target (flat 48459) = 16940 := of_decide_eq_true (by kernel_check_true)

private theorem move48460 : moveTest 48460 = true := by kernel_check_true
private theorem target48460 : target (flat 48460) = 16983 := of_decide_eq_true (by kernel_check_true)

private theorem move48461 : moveTest 48461 = true := by kernel_check_true
private theorem target48461 : target (flat 48461) = 16984 := of_decide_eq_true (by kernel_check_true)

private theorem move48462 : moveTest 48462 = true := by kernel_check_true
private theorem target48462 : target (flat 48462) = 16973 := of_decide_eq_true (by kernel_check_true)

private theorem move48463 : moveTest 48463 = true := by kernel_check_true
private theorem target48463 : target (flat 48463) = 16984 := of_decide_eq_true (by kernel_check_true)

private theorem move48464 : moveTest 48464 = true := by kernel_check_true
private theorem target48464 : target (flat 48464) = 16983 := of_decide_eq_true (by kernel_check_true)

private theorem move48465 : moveTest 48465 = true := by kernel_check_true
private theorem target48465 : target (flat 48465) = 16993 := of_decide_eq_true (by kernel_check_true)

private theorem move48466 : moveTest 48466 = true := by kernel_check_true
private theorem target48466 : target (flat 48466) = 16972 := of_decide_eq_true (by kernel_check_true)

private theorem move48467 : moveTest 48467 = true := by kernel_check_true
private theorem target48467 : target (flat 48467) = 16954 := of_decide_eq_true (by kernel_check_true)

private theorem move48468 : moveTest 48468 = true := by kernel_check_true
private theorem target48468 : target (flat 48468) = 16994 := of_decide_eq_true (by kernel_check_true)

private theorem move48469 : moveTest 48469 = true := by kernel_check_true
private theorem target48469 : target (flat 48469) = 17010 := of_decide_eq_true (by kernel_check_true)

private theorem move48470 : moveTest 48470 = true := by kernel_check_true
private theorem target48470 : target (flat 48470) = 17008 := of_decide_eq_true (by kernel_check_true)

private theorem move48471 : moveTest 48471 = true := by kernel_check_true
private theorem target48471 : target (flat 48471) = 16993 := of_decide_eq_true (by kernel_check_true)

theorem moves4 (a : ℕ) (lo : 48456 ≤ a) (hi : a < 48472) :
    CheckedAddress a := by
  have choice : a = 48456 ∨ a = 48457 ∨ a = 48458 ∨ a = 48459 ∨ a = 48460 ∨ a = 48461 ∨ a = 48462 ∨ a = 48463 ∨ a = 48464 ∨ a = 48465 ∨ a = 48466 ∨ a = 48467 ∨ a = 48468 ∨ a = 48469 ∨ a = 48470 ∨ a = 48471 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target48456]
    exact ⟨move48456, price16959⟩
  · unfold CheckedAddress
    rw [target48457]
    exact ⟨move48457, price16945⟩
  · unfold CheckedAddress
    rw [target48458]
    exact ⟨move48458, price16973⟩
  · unfold CheckedAddress
    rw [target48459]
    exact ⟨move48459, price16940⟩
  · unfold CheckedAddress
    rw [target48460]
    exact ⟨move48460, price16983⟩
  · unfold CheckedAddress
    rw [target48461]
    exact ⟨move48461, price16984⟩
  · unfold CheckedAddress
    rw [target48462]
    exact ⟨move48462, price16973⟩
  · unfold CheckedAddress
    rw [target48463]
    exact ⟨move48463, price16984⟩
  · unfold CheckedAddress
    rw [target48464]
    exact ⟨move48464, price16983⟩
  · unfold CheckedAddress
    rw [target48465]
    exact ⟨move48465, price16993⟩
  · unfold CheckedAddress
    rw [target48466]
    exact ⟨move48466, price16972⟩
  · unfold CheckedAddress
    rw [target48467]
    exact ⟨move48467, price16954⟩
  · unfold CheckedAddress
    rw [target48468]
    exact ⟨move48468, price16994⟩
  · unfold CheckedAddress
    rw [target48469]
    exact ⟨move48469, price17010⟩
  · unfold CheckedAddress
    rw [target48470]
    exact ⟨move48470, price17008⟩
  · unfold CheckedAddress
    rw [target48471]
    exact ⟨move48471, price16993⟩

end Levine.RankThreeLowCharts.Chart239
