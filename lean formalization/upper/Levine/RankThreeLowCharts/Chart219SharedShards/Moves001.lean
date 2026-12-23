import Levine.RankThreeLowCharts.Chart219SharedShards.Input
import Levine.RankThreeLowCharts.Chart219SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart219SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart219SharedShards.Prices013

namespace Levine.RankThreeLowCharts.Chart219
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move45401 : moveTest 45401 = true := by kernel_check_true
private theorem target45401 : target (flat 45401) = 16636 := of_decide_eq_true (by kernel_check_true)

private theorem move45402 : moveTest 45402 = true := by kernel_check_true
private theorem target45402 : target (flat 45402) = 16636 := of_decide_eq_true (by kernel_check_true)

private theorem move45403 : moveTest 45403 = true := by kernel_check_true
private theorem target45403 : target (flat 45403) = 16626 := of_decide_eq_true (by kernel_check_true)

private theorem move45404 : moveTest 45404 = true := by kernel_check_true
private theorem target45404 : target (flat 45404) = 16626 := of_decide_eq_true (by kernel_check_true)

private theorem move45405 : moveTest 45405 = true := by kernel_check_true
private theorem target45405 : target (flat 45405) = 16644 := of_decide_eq_true (by kernel_check_true)

private theorem move45406 : moveTest 45406 = true := by kernel_check_true
private theorem target45406 : target (flat 45406) = 16644 := of_decide_eq_true (by kernel_check_true)

private theorem move45407 : moveTest 45407 = true := by kernel_check_true
private theorem target45407 : target (flat 45407) = 16644 := of_decide_eq_true (by kernel_check_true)

private theorem move45408 : moveTest 45408 = true := by kernel_check_true
private theorem target45408 : target (flat 45408) = 16644 := of_decide_eq_true (by kernel_check_true)

theorem moves1 (a : ℕ) (lo : 45401 ≤ a) (hi : a < 45409) :
    CheckedAddress a := by
  have choice : a = 45401 ∨ a = 45402 ∨ a = 45403 ∨ a = 45404 ∨ a = 45405 ∨ a = 45406 ∨ a = 45407 ∨ a = 45408 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target45401]
    exact ⟨move45401, price16636⟩
  · unfold CheckedAddress
    rw [target45402]
    exact ⟨move45402, price16636⟩
  · unfold CheckedAddress
    rw [target45403]
    exact ⟨move45403, price16626⟩
  · unfold CheckedAddress
    rw [target45404]
    exact ⟨move45404, price16626⟩
  · unfold CheckedAddress
    rw [target45405]
    exact ⟨move45405, price16644⟩
  · unfold CheckedAddress
    rw [target45406]
    exact ⟨move45406, price16644⟩
  · unfold CheckedAddress
    rw [target45407]
    exact ⟨move45407, price16644⟩
  · unfold CheckedAddress
    rw [target45408]
    exact ⟨move45408, price16644⟩

end Levine.RankThreeLowCharts.Chart219
