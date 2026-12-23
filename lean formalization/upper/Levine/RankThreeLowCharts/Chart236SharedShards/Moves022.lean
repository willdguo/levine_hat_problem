import Levine.RankThreeLowCharts.Chart236SharedShards.Input
import Levine.RankThreeLowCharts.Chart236SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart236SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart236SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart236SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart236SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart236SharedShards.Prices012

namespace Levine.RankThreeLowCharts.Chart236
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move48334 : moveTest 48334 = true := by kernel_check_true
private theorem target48334 : target (flat 48334) = 16927 := of_decide_eq_true (by kernel_check_true)

private theorem move48335 : moveTest 48335 = true := by kernel_check_true
private theorem target48335 : target (flat 48335) = 16908 := of_decide_eq_true (by kernel_check_true)

private theorem move48336 : moveTest 48336 = true := by kernel_check_true
private theorem target48336 : target (flat 48336) = 16907 := of_decide_eq_true (by kernel_check_true)

private theorem move48337 : moveTest 48337 = true := by kernel_check_true
private theorem target48337 : target (flat 48337) = 16926 := of_decide_eq_true (by kernel_check_true)

private theorem move48338 : moveTest 48338 = true := by kernel_check_true
private theorem target48338 : target (flat 48338) = 16921 := of_decide_eq_true (by kernel_check_true)

private theorem move48339 : moveTest 48339 = true := by kernel_check_true
private theorem target48339 : target (flat 48339) = 16918 := of_decide_eq_true (by kernel_check_true)

private theorem move48340 : moveTest 48340 = true := by kernel_check_true
private theorem target48340 : target (flat 48340) = 16908 := of_decide_eq_true (by kernel_check_true)

private theorem move48341 : moveTest 48341 = true := by kernel_check_true
private theorem target48341 : target (flat 48341) = 16912 := of_decide_eq_true (by kernel_check_true)

theorem moves22 (a : ℕ) (lo : 48334 ≤ a) (hi : a < 48342) :
    CheckedAddress a := by
  have choice : a = 48334 ∨ a = 48335 ∨ a = 48336 ∨ a = 48337 ∨ a = 48338 ∨ a = 48339 ∨ a = 48340 ∨ a = 48341 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target48334]
    exact ⟨move48334, price16927⟩
  · unfold CheckedAddress
    rw [target48335]
    exact ⟨move48335, price16908⟩
  · unfold CheckedAddress
    rw [target48336]
    exact ⟨move48336, price16907⟩
  · unfold CheckedAddress
    rw [target48337]
    exact ⟨move48337, price16926⟩
  · unfold CheckedAddress
    rw [target48338]
    exact ⟨move48338, price16921⟩
  · unfold CheckedAddress
    rw [target48339]
    exact ⟨move48339, price16918⟩
  · unfold CheckedAddress
    rw [target48340]
    exact ⟨move48340, price16908⟩
  · unfold CheckedAddress
    rw [target48341]
    exact ⟨move48341, price16912⟩

end Levine.RankThreeLowCharts.Chart236
