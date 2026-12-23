import Levine.RankThreeLowCharts.Chart236SharedShards.Input
import Levine.RankThreeLowCharts.Chart236SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart236SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart236SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart236SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart236SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart236SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart236SharedShards.Prices013

namespace Levine.RankThreeLowCharts.Chart236
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move48182 : moveTest 48182 = true := by kernel_check_true
private theorem target48182 : target (flat 48182) = 16904 := of_decide_eq_true (by kernel_check_true)

private theorem move48183 : moveTest 48183 = true := by kernel_check_true
private theorem target48183 : target (flat 48183) = 16929 := of_decide_eq_true (by kernel_check_true)

private theorem move48184 : moveTest 48184 = true := by kernel_check_true
private theorem target48184 : target (flat 48184) = 16913 := of_decide_eq_true (by kernel_check_true)

private theorem move48185 : moveTest 48185 = true := by kernel_check_true
private theorem target48185 : target (flat 48185) = 16925 := of_decide_eq_true (by kernel_check_true)

private theorem move48186 : moveTest 48186 = true := by kernel_check_true
private theorem target48186 : target (flat 48186) = 16922 := of_decide_eq_true (by kernel_check_true)

private theorem move48187 : moveTest 48187 = true := by kernel_check_true
private theorem target48187 : target (flat 48187) = 16919 := of_decide_eq_true (by kernel_check_true)

private theorem move48188 : moveTest 48188 = true := by kernel_check_true
private theorem target48188 : target (flat 48188) = 16914 := of_decide_eq_true (by kernel_check_true)

private theorem move48189 : moveTest 48189 = true := by kernel_check_true
private theorem target48189 : target (flat 48189) = 16928 := of_decide_eq_true (by kernel_check_true)

theorem moves3 (a : ℕ) (lo : 48182 ≤ a) (hi : a < 48190) :
    CheckedAddress a := by
  have choice : a = 48182 ∨ a = 48183 ∨ a = 48184 ∨ a = 48185 ∨ a = 48186 ∨ a = 48187 ∨ a = 48188 ∨ a = 48189 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target48182]
    exact ⟨move48182, price16904⟩
  · unfold CheckedAddress
    rw [target48183]
    exact ⟨move48183, price16929⟩
  · unfold CheckedAddress
    rw [target48184]
    exact ⟨move48184, price16913⟩
  · unfold CheckedAddress
    rw [target48185]
    exact ⟨move48185, price16925⟩
  · unfold CheckedAddress
    rw [target48186]
    exact ⟨move48186, price16922⟩
  · unfold CheckedAddress
    rw [target48187]
    exact ⟨move48187, price16919⟩
  · unfold CheckedAddress
    rw [target48188]
    exact ⟨move48188, price16914⟩
  · unfold CheckedAddress
    rw [target48189]
    exact ⟨move48189, price16928⟩

end Levine.RankThreeLowCharts.Chart236
