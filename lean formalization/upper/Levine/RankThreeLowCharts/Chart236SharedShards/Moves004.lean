import Levine.RankThreeLowCharts.Chart236SharedShards.Input
import Levine.RankThreeLowCharts.Chart236SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart236SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart236SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart236SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart236SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart236SharedShards.Prices013

namespace Levine.RankThreeLowCharts.Chart236
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move48190 : moveTest 48190 = true := by kernel_check_true
private theorem target48190 : target (flat 48190) = 16923 := of_decide_eq_true (by kernel_check_true)

private theorem move48191 : moveTest 48191 = true := by kernel_check_true
private theorem target48191 : target (flat 48191) = 16920 := of_decide_eq_true (by kernel_check_true)

private theorem move48192 : moveTest 48192 = true := by kernel_check_true
private theorem target48192 : target (flat 48192) = 16910 := of_decide_eq_true (by kernel_check_true)

private theorem move48193 : moveTest 48193 = true := by kernel_check_true
private theorem target48193 : target (flat 48193) = 16909 := of_decide_eq_true (by kernel_check_true)

private theorem move48194 : moveTest 48194 = true := by kernel_check_true
private theorem target48194 : target (flat 48194) = 16905 := of_decide_eq_true (by kernel_check_true)

private theorem move48195 : moveTest 48195 = true := by kernel_check_true
private theorem target48195 : target (flat 48195) = 16904 := of_decide_eq_true (by kernel_check_true)

private theorem move48196 : moveTest 48196 = true := by kernel_check_true
private theorem target48196 : target (flat 48196) = 16903 := of_decide_eq_true (by kernel_check_true)

private theorem move48197 : moveTest 48197 = true := by kernel_check_true
private theorem target48197 : target (flat 48197) = 16929 := of_decide_eq_true (by kernel_check_true)

theorem moves4 (a : ℕ) (lo : 48190 ≤ a) (hi : a < 48198) :
    CheckedAddress a := by
  have choice : a = 48190 ∨ a = 48191 ∨ a = 48192 ∨ a = 48193 ∨ a = 48194 ∨ a = 48195 ∨ a = 48196 ∨ a = 48197 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target48190]
    exact ⟨move48190, price16923⟩
  · unfold CheckedAddress
    rw [target48191]
    exact ⟨move48191, price16920⟩
  · unfold CheckedAddress
    rw [target48192]
    exact ⟨move48192, price16910⟩
  · unfold CheckedAddress
    rw [target48193]
    exact ⟨move48193, price16909⟩
  · unfold CheckedAddress
    rw [target48194]
    exact ⟨move48194, price16905⟩
  · unfold CheckedAddress
    rw [target48195]
    exact ⟨move48195, price16904⟩
  · unfold CheckedAddress
    rw [target48196]
    exact ⟨move48196, price16903⟩
  · unfold CheckedAddress
    rw [target48197]
    exact ⟨move48197, price16929⟩

end Levine.RankThreeLowCharts.Chart236
