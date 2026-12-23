import Levine.RankThreeLowCharts.Chart613SharedShards.Input
import Levine.RankThreeLowCharts.Chart613SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart613SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart613SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart613SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart613SharedShards.Prices013

namespace Levine.RankThreeLowCharts.Chart613
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move86386 : moveTest 86386 = true := by kernel_check_true
private theorem target86386 : target (flat 86386) = 35057 := of_decide_eq_true (by kernel_check_true)

private theorem move86387 : moveTest 86387 = true := by kernel_check_true
private theorem target86387 : target (flat 86387) = 35057 := of_decide_eq_true (by kernel_check_true)

private theorem move86388 : moveTest 86388 = true := by kernel_check_true
private theorem target86388 : target (flat 86388) = 35054 := of_decide_eq_true (by kernel_check_true)

private theorem move86389 : moveTest 86389 = true := by kernel_check_true
private theorem target86389 : target (flat 86389) = 35042 := of_decide_eq_true (by kernel_check_true)

private theorem move86390 : moveTest 86390 = true := by kernel_check_true
private theorem target86390 : target (flat 86390) = 35059 := of_decide_eq_true (by kernel_check_true)

private theorem move86391 : moveTest 86391 = true := by kernel_check_true
private theorem target86391 : target (flat 86391) = 35067 := of_decide_eq_true (by kernel_check_true)

private theorem move86392 : moveTest 86392 = true := by kernel_check_true
private theorem target86392 : target (flat 86392) = 35042 := of_decide_eq_true (by kernel_check_true)

private theorem move86393 : moveTest 86393 = true := by kernel_check_true
private theorem target86393 : target (flat 86393) = 35067 := of_decide_eq_true (by kernel_check_true)

theorem moves0 (a : ℕ) (lo : 86386 ≤ a) (hi : a < 86394) :
    CheckedAddress a := by
  have choice : a = 86386 ∨ a = 86387 ∨ a = 86388 ∨ a = 86389 ∨ a = 86390 ∨ a = 86391 ∨ a = 86392 ∨ a = 86393 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target86386]
    exact ⟨move86386, price35057⟩
  · unfold CheckedAddress
    rw [target86387]
    exact ⟨move86387, price35057⟩
  · unfold CheckedAddress
    rw [target86388]
    exact ⟨move86388, price35054⟩
  · unfold CheckedAddress
    rw [target86389]
    exact ⟨move86389, price35042⟩
  · unfold CheckedAddress
    rw [target86390]
    exact ⟨move86390, price35059⟩
  · unfold CheckedAddress
    rw [target86391]
    exact ⟨move86391, price35067⟩
  · unfold CheckedAddress
    rw [target86392]
    exact ⟨move86392, price35042⟩
  · unfold CheckedAddress
    rw [target86393]
    exact ⟨move86393, price35067⟩

end Levine.RankThreeLowCharts.Chart613
