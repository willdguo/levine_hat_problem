import Levine.RankThreeLowCharts.Chart236SharedShards.Input
import Levine.RankThreeLowCharts.Chart236SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart236SharedShards.Prices006

namespace Levine.RankThreeLowCharts.Chart236
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move48158 : moveTest 48158 = true := by kernel_check_true
private theorem target48158 : target (flat 48158) = 16909 := of_decide_eq_true (by kernel_check_true)

private theorem move48159 : moveTest 48159 = true := by kernel_check_true
private theorem target48159 : target (flat 48159) = 16916 := of_decide_eq_true (by kernel_check_true)

private theorem move48160 : moveTest 48160 = true := by kernel_check_true
private theorem target48160 : target (flat 48160) = 16909 := of_decide_eq_true (by kernel_check_true)

private theorem move48161 : moveTest 48161 = true := by kernel_check_true
private theorem target48161 : target (flat 48161) = 16916 := of_decide_eq_true (by kernel_check_true)

private theorem move48162 : moveTest 48162 = true := by kernel_check_true
private theorem target48162 : target (flat 48162) = 16909 := of_decide_eq_true (by kernel_check_true)

private theorem move48163 : moveTest 48163 = true := by kernel_check_true
private theorem target48163 : target (flat 48163) = 16909 := of_decide_eq_true (by kernel_check_true)

private theorem move48164 : moveTest 48164 = true := by kernel_check_true
private theorem target48164 : target (flat 48164) = 16916 := of_decide_eq_true (by kernel_check_true)

private theorem move48165 : moveTest 48165 = true := by kernel_check_true
private theorem target48165 : target (flat 48165) = 16916 := of_decide_eq_true (by kernel_check_true)

theorem moves0 (a : ℕ) (lo : 48158 ≤ a) (hi : a < 48166) :
    CheckedAddress a := by
  have choice : a = 48158 ∨ a = 48159 ∨ a = 48160 ∨ a = 48161 ∨ a = 48162 ∨ a = 48163 ∨ a = 48164 ∨ a = 48165 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target48158]
    exact ⟨move48158, price16909⟩
  · unfold CheckedAddress
    rw [target48159]
    exact ⟨move48159, price16916⟩
  · unfold CheckedAddress
    rw [target48160]
    exact ⟨move48160, price16909⟩
  · unfold CheckedAddress
    rw [target48161]
    exact ⟨move48161, price16916⟩
  · unfold CheckedAddress
    rw [target48162]
    exact ⟨move48162, price16909⟩
  · unfold CheckedAddress
    rw [target48163]
    exact ⟨move48163, price16909⟩
  · unfold CheckedAddress
    rw [target48164]
    exact ⟨move48164, price16916⟩
  · unfold CheckedAddress
    rw [target48165]
    exact ⟨move48165, price16916⟩

end Levine.RankThreeLowCharts.Chart236
