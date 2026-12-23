import Levine.RankThreeLowCharts.Chart349SharedShards.Input
import Levine.RankThreeLowCharts.Chart349SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart349SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart349SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart349SharedShards.Prices013

namespace Levine.RankThreeLowCharts.Chart349
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move62334 : moveTest 62334 = true := by kernel_check_true
private theorem target62334 : target (flat 62334) = 21092 := of_decide_eq_true (by kernel_check_true)

private theorem move62335 : moveTest 62335 = true := by kernel_check_true
private theorem target62335 : target (flat 62335) = 21092 := of_decide_eq_true (by kernel_check_true)

private theorem move62336 : moveTest 62336 = true := by kernel_check_true
private theorem target62336 : target (flat 62336) = 21108 := of_decide_eq_true (by kernel_check_true)

private theorem move62337 : moveTest 62337 = true := by kernel_check_true
private theorem target62337 : target (flat 62337) = 21108 := of_decide_eq_true (by kernel_check_true)

private theorem move62338 : moveTest 62338 = true := by kernel_check_true
private theorem target62338 : target (flat 62338) = 21109 := of_decide_eq_true (by kernel_check_true)

private theorem move62339 : moveTest 62339 = true := by kernel_check_true
private theorem target62339 : target (flat 62339) = 21109 := of_decide_eq_true (by kernel_check_true)

private theorem move62340 : moveTest 62340 = true := by kernel_check_true
private theorem target62340 : target (flat 62340) = 21102 := of_decide_eq_true (by kernel_check_true)

private theorem move62341 : moveTest 62341 = true := by kernel_check_true
private theorem target62341 : target (flat 62341) = 21110 := of_decide_eq_true (by kernel_check_true)

theorem moves15 (a : ℕ) (lo : 62334 ≤ a) (hi : a < 62342) :
    CheckedAddress a := by
  have choice : a = 62334 ∨ a = 62335 ∨ a = 62336 ∨ a = 62337 ∨ a = 62338 ∨ a = 62339 ∨ a = 62340 ∨ a = 62341 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target62334]
    exact ⟨move62334, price21092⟩
  · unfold CheckedAddress
    rw [target62335]
    exact ⟨move62335, price21092⟩
  · unfold CheckedAddress
    rw [target62336]
    exact ⟨move62336, price21108⟩
  · unfold CheckedAddress
    rw [target62337]
    exact ⟨move62337, price21108⟩
  · unfold CheckedAddress
    rw [target62338]
    exact ⟨move62338, price21109⟩
  · unfold CheckedAddress
    rw [target62339]
    exact ⟨move62339, price21109⟩
  · unfold CheckedAddress
    rw [target62340]
    exact ⟨move62340, price21102⟩
  · unfold CheckedAddress
    rw [target62341]
    exact ⟨move62341, price21110⟩

end Levine.RankThreeLowCharts.Chart349
