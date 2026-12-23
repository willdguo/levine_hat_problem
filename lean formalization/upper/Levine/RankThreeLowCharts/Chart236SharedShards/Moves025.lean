import Levine.RankThreeLowCharts.Chart236SharedShards.Input
import Levine.RankThreeLowCharts.Chart236SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart236SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart236SharedShards.Prices006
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

private theorem move48358 : moveTest 48358 = true := by kernel_check_true
private theorem target48358 : target (flat 48358) = 16907 := of_decide_eq_true (by kernel_check_true)

private theorem move48359 : moveTest 48359 = true := by kernel_check_true
private theorem target48359 : target (flat 48359) = 16921 := of_decide_eq_true (by kernel_check_true)

private theorem move48360 : moveTest 48360 = true := by kernel_check_true
private theorem target48360 : target (flat 48360) = 16926 := of_decide_eq_true (by kernel_check_true)

private theorem move48361 : moveTest 48361 = true := by kernel_check_true
private theorem target48361 : target (flat 48361) = 16918 := of_decide_eq_true (by kernel_check_true)

private theorem move48362 : moveTest 48362 = true := by kernel_check_true
private theorem target48362 : target (flat 48362) = 16908 := of_decide_eq_true (by kernel_check_true)

private theorem move48363 : moveTest 48363 = true := by kernel_check_true
private theorem target48363 : target (flat 48363) = 16912 := of_decide_eq_true (by kernel_check_true)

private theorem move48364 : moveTest 48364 = true := by kernel_check_true
private theorem target48364 : target (flat 48364) = 16915 := of_decide_eq_true (by kernel_check_true)

private theorem move48365 : moveTest 48365 = true := by kernel_check_true
private theorem target48365 : target (flat 48365) = 16927 := of_decide_eq_true (by kernel_check_true)

theorem moves25 (a : ℕ) (lo : 48358 ≤ a) (hi : a < 48366) :
    CheckedAddress a := by
  have choice : a = 48358 ∨ a = 48359 ∨ a = 48360 ∨ a = 48361 ∨ a = 48362 ∨ a = 48363 ∨ a = 48364 ∨ a = 48365 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target48358]
    exact ⟨move48358, price16907⟩
  · unfold CheckedAddress
    rw [target48359]
    exact ⟨move48359, price16921⟩
  · unfold CheckedAddress
    rw [target48360]
    exact ⟨move48360, price16926⟩
  · unfold CheckedAddress
    rw [target48361]
    exact ⟨move48361, price16918⟩
  · unfold CheckedAddress
    rw [target48362]
    exact ⟨move48362, price16908⟩
  · unfold CheckedAddress
    rw [target48363]
    exact ⟨move48363, price16912⟩
  · unfold CheckedAddress
    rw [target48364]
    exact ⟨move48364, price16915⟩
  · unfold CheckedAddress
    rw [target48365]
    exact ⟨move48365, price16927⟩

end Levine.RankThreeLowCharts.Chart236
