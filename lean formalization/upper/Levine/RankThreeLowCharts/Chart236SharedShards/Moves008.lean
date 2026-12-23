import Levine.RankThreeLowCharts.Chart236SharedShards.Input
import Levine.RankThreeLowCharts.Chart236SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart236SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart236SharedShards.Prices003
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

private theorem move48222 : moveTest 48222 = true := by kernel_check_true
private theorem target48222 : target (flat 48222) = 16914 := of_decide_eq_true (by kernel_check_true)

private theorem move48223 : moveTest 48223 = true := by kernel_check_true
private theorem target48223 : target (flat 48223) = 16920 := of_decide_eq_true (by kernel_check_true)

private theorem move48224 : moveTest 48224 = true := by kernel_check_true
private theorem target48224 : target (flat 48224) = 16928 := of_decide_eq_true (by kernel_check_true)

private theorem move48225 : moveTest 48225 = true := by kernel_check_true
private theorem target48225 : target (flat 48225) = 16923 := of_decide_eq_true (by kernel_check_true)

private theorem move48226 : moveTest 48226 = true := by kernel_check_true
private theorem target48226 : target (flat 48226) = 16909 := of_decide_eq_true (by kernel_check_true)

private theorem move48227 : moveTest 48227 = true := by kernel_check_true
private theorem target48227 : target (flat 48227) = 16913 := of_decide_eq_true (by kernel_check_true)

private theorem move48228 : moveTest 48228 = true := by kernel_check_true
private theorem target48228 : target (flat 48228) = 16903 := of_decide_eq_true (by kernel_check_true)

private theorem move48229 : moveTest 48229 = true := by kernel_check_true
private theorem target48229 : target (flat 48229) = 16905 := of_decide_eq_true (by kernel_check_true)

theorem moves8 (a : ℕ) (lo : 48222 ≤ a) (hi : a < 48230) :
    CheckedAddress a := by
  have choice : a = 48222 ∨ a = 48223 ∨ a = 48224 ∨ a = 48225 ∨ a = 48226 ∨ a = 48227 ∨ a = 48228 ∨ a = 48229 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target48222]
    exact ⟨move48222, price16914⟩
  · unfold CheckedAddress
    rw [target48223]
    exact ⟨move48223, price16920⟩
  · unfold CheckedAddress
    rw [target48224]
    exact ⟨move48224, price16928⟩
  · unfold CheckedAddress
    rw [target48225]
    exact ⟨move48225, price16923⟩
  · unfold CheckedAddress
    rw [target48226]
    exact ⟨move48226, price16909⟩
  · unfold CheckedAddress
    rw [target48227]
    exact ⟨move48227, price16913⟩
  · unfold CheckedAddress
    rw [target48228]
    exact ⟨move48228, price16903⟩
  · unfold CheckedAddress
    rw [target48229]
    exact ⟨move48229, price16905⟩

end Levine.RankThreeLowCharts.Chart236
