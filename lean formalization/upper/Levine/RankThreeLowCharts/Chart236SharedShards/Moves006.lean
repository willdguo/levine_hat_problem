import Levine.RankThreeLowCharts.Chart236SharedShards.Input
import Levine.RankThreeLowCharts.Chart236SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart236SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart236SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart236SharedShards.Prices010

namespace Levine.RankThreeLowCharts.Chart236
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move48206 : moveTest 48206 = true := by kernel_check_true
private theorem target48206 : target (flat 48206) = 16924 := of_decide_eq_true (by kernel_check_true)

private theorem move48207 : moveTest 48207 = true := by kernel_check_true
private theorem target48207 : target (flat 48207) = 16924 := of_decide_eq_true (by kernel_check_true)

private theorem move48208 : moveTest 48208 = true := by kernel_check_true
private theorem target48208 : target (flat 48208) = 16917 := of_decide_eq_true (by kernel_check_true)

private theorem move48209 : moveTest 48209 = true := by kernel_check_true
private theorem target48209 : target (flat 48209) = 16917 := of_decide_eq_true (by kernel_check_true)

private theorem move48210 : moveTest 48210 = true := by kernel_check_true
private theorem target48210 : target (flat 48210) = 16916 := of_decide_eq_true (by kernel_check_true)

private theorem move48211 : moveTest 48211 = true := by kernel_check_true
private theorem target48211 : target (flat 48211) = 16916 := of_decide_eq_true (by kernel_check_true)

private theorem move48212 : moveTest 48212 = true := by kernel_check_true
private theorem target48212 : target (flat 48212) = 16906 := of_decide_eq_true (by kernel_check_true)

private theorem move48213 : moveTest 48213 = true := by kernel_check_true
private theorem target48213 : target (flat 48213) = 16906 := of_decide_eq_true (by kernel_check_true)

theorem moves6 (a : ℕ) (lo : 48206 ≤ a) (hi : a < 48214) :
    CheckedAddress a := by
  have choice : a = 48206 ∨ a = 48207 ∨ a = 48208 ∨ a = 48209 ∨ a = 48210 ∨ a = 48211 ∨ a = 48212 ∨ a = 48213 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target48206]
    exact ⟨move48206, price16924⟩
  · unfold CheckedAddress
    rw [target48207]
    exact ⟨move48207, price16924⟩
  · unfold CheckedAddress
    rw [target48208]
    exact ⟨move48208, price16917⟩
  · unfold CheckedAddress
    rw [target48209]
    exact ⟨move48209, price16917⟩
  · unfold CheckedAddress
    rw [target48210]
    exact ⟨move48210, price16916⟩
  · unfold CheckedAddress
    rw [target48211]
    exact ⟨move48211, price16916⟩
  · unfold CheckedAddress
    rw [target48212]
    exact ⟨move48212, price16906⟩
  · unfold CheckedAddress
    rw [target48213]
    exact ⟨move48213, price16906⟩

end Levine.RankThreeLowCharts.Chart236
