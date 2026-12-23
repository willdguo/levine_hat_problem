import Levine.RankThreeLowCharts.Chart648SharedShards.Input
import Levine.RankThreeLowCharts.Chart648SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart648SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart648SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart648SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart648SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart648SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart648SharedShards.Prices016

namespace Levine.RankThreeLowCharts.Chart648
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move89216 : moveTest 89216 = true := by kernel_check_true
private theorem target89216 : target (flat 89216) = 36409 := of_decide_eq_true (by kernel_check_true)

private theorem move89217 : moveTest 89217 = true := by kernel_check_true
private theorem target89217 : target (flat 89217) = 36397 := of_decide_eq_true (by kernel_check_true)

private theorem move89218 : moveTest 89218 = true := by kernel_check_true
private theorem target89218 : target (flat 89218) = 36385 := of_decide_eq_true (by kernel_check_true)

private theorem move89219 : moveTest 89219 = true := by kernel_check_true
private theorem target89219 : target (flat 89219) = 36389 := of_decide_eq_true (by kernel_check_true)

private theorem move89220 : moveTest 89220 = true := by kernel_check_true
private theorem target89220 : target (flat 89220) = 36398 := of_decide_eq_true (by kernel_check_true)

private theorem move89221 : moveTest 89221 = true := by kernel_check_true
private theorem target89221 : target (flat 89221) = 36403 := of_decide_eq_true (by kernel_check_true)

private theorem move89222 : moveTest 89222 = true := by kernel_check_true
private theorem target89222 : target (flat 89222) = 36402 := of_decide_eq_true (by kernel_check_true)

private theorem move89223 : moveTest 89223 = true := by kernel_check_true
private theorem target89223 : target (flat 89223) = 36415 := of_decide_eq_true (by kernel_check_true)

theorem moves11 (a : ℕ) (lo : 89216 ≤ a) (hi : a < 89224) :
    CheckedAddress a := by
  have choice : a = 89216 ∨ a = 89217 ∨ a = 89218 ∨ a = 89219 ∨ a = 89220 ∨ a = 89221 ∨ a = 89222 ∨ a = 89223 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target89216]
    exact ⟨move89216, price36409⟩
  · unfold CheckedAddress
    rw [target89217]
    exact ⟨move89217, price36397⟩
  · unfold CheckedAddress
    rw [target89218]
    exact ⟨move89218, price36385⟩
  · unfold CheckedAddress
    rw [target89219]
    exact ⟨move89219, price36389⟩
  · unfold CheckedAddress
    rw [target89220]
    exact ⟨move89220, price36398⟩
  · unfold CheckedAddress
    rw [target89221]
    exact ⟨move89221, price36403⟩
  · unfold CheckedAddress
    rw [target89222]
    exact ⟨move89222, price36402⟩
  · unfold CheckedAddress
    rw [target89223]
    exact ⟨move89223, price36415⟩

end Levine.RankThreeLowCharts.Chart648
