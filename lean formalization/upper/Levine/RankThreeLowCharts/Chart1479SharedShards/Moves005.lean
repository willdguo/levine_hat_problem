import Levine.RankThreeLowCharts.Chart1479SharedShards.Input
import Levine.RankThreeLowCharts.Chart1479SharedShards.Prices016
import Levine.RankThreeLowCharts.Chart1479SharedShards.Prices017
import Levine.RankThreeLowCharts.Chart1479SharedShards.Prices018

namespace Levine.RankThreeLowCharts.Chart1479
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move115245 : moveTest 115245 = true := by kernel_check_true
private theorem target115245 : target (flat 115245) = 50293 := of_decide_eq_true (by kernel_check_true)

private theorem move115246 : moveTest 115246 = true := by kernel_check_true
private theorem target115246 : target (flat 115246) = 50293 := of_decide_eq_true (by kernel_check_true)

private theorem move115247 : moveTest 115247 = true := by kernel_check_true
private theorem target115247 : target (flat 115247) = 50290 := of_decide_eq_true (by kernel_check_true)

private theorem move115248 : moveTest 115248 = true := by kernel_check_true
private theorem target115248 : target (flat 115248) = 50290 := of_decide_eq_true (by kernel_check_true)

private theorem move115249 : moveTest 115249 = true := by kernel_check_true
private theorem target115249 : target (flat 115249) = 50294 := of_decide_eq_true (by kernel_check_true)

private theorem move115250 : moveTest 115250 = true := by kernel_check_true
private theorem target115250 : target (flat 115250) = 50294 := of_decide_eq_true (by kernel_check_true)

private theorem move115251 : moveTest 115251 = true := by kernel_check_true
private theorem target115251 : target (flat 115251) = 50292 := of_decide_eq_true (by kernel_check_true)

private theorem move115252 : moveTest 115252 = true := by kernel_check_true
private theorem target115252 : target (flat 115252) = 50291 := of_decide_eq_true (by kernel_check_true)

theorem moves5 (a : ℕ) (lo : 115245 ≤ a) (hi : a < 115253) :
    CheckedAddress a := by
  have choice : a = 115245 ∨ a = 115246 ∨ a = 115247 ∨ a = 115248 ∨ a = 115249 ∨ a = 115250 ∨ a = 115251 ∨ a = 115252 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target115245]
    exact ⟨move115245, price50293⟩
  · unfold CheckedAddress
    rw [target115246]
    exact ⟨move115246, price50293⟩
  · unfold CheckedAddress
    rw [target115247]
    exact ⟨move115247, price50290⟩
  · unfold CheckedAddress
    rw [target115248]
    exact ⟨move115248, price50290⟩
  · unfold CheckedAddress
    rw [target115249]
    exact ⟨move115249, price50294⟩
  · unfold CheckedAddress
    rw [target115250]
    exact ⟨move115250, price50294⟩
  · unfold CheckedAddress
    rw [target115251]
    exact ⟨move115251, price50292⟩
  · unfold CheckedAddress
    rw [target115252]
    exact ⟨move115252, price50291⟩

end Levine.RankThreeLowCharts.Chart1479
