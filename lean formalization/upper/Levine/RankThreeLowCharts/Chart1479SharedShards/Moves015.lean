import Levine.RankThreeLowCharts.Chart1479SharedShards.Input
import Levine.RankThreeLowCharts.Chart1479SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart1479SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart1479SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart1479SharedShards.Prices013

namespace Levine.RankThreeLowCharts.Chart1479
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move115325 : moveTest 115325 = true := by kernel_check_true
private theorem target115325 : target (flat 115325) = 50283 := of_decide_eq_true (by kernel_check_true)

private theorem move115326 : moveTest 115326 = true := by kernel_check_true
private theorem target115326 : target (flat 115326) = 50283 := of_decide_eq_true (by kernel_check_true)

private theorem move115327 : moveTest 115327 = true := by kernel_check_true
private theorem target115327 : target (flat 115327) = 50283 := of_decide_eq_true (by kernel_check_true)

private theorem move115328 : moveTest 115328 = true := by kernel_check_true
private theorem target115328 : target (flat 115328) = 50283 := of_decide_eq_true (by kernel_check_true)

private theorem move115329 : moveTest 115329 = true := by kernel_check_true
private theorem target115329 : target (flat 115329) = 50279 := of_decide_eq_true (by kernel_check_true)

private theorem move115330 : moveTest 115330 = true := by kernel_check_true
private theorem target115330 : target (flat 115330) = 50259 := of_decide_eq_true (by kernel_check_true)

private theorem move115331 : moveTest 115331 = true := by kernel_check_true
private theorem target115331 : target (flat 115331) = 50259 := of_decide_eq_true (by kernel_check_true)

private theorem move115332 : moveTest 115332 = true := by kernel_check_true
private theorem target115332 : target (flat 115332) = 50261 := of_decide_eq_true (by kernel_check_true)

theorem moves15 (a : ℕ) (lo : 115325 ≤ a) (hi : a < 115333) :
    CheckedAddress a := by
  have choice : a = 115325 ∨ a = 115326 ∨ a = 115327 ∨ a = 115328 ∨ a = 115329 ∨ a = 115330 ∨ a = 115331 ∨ a = 115332 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target115325]
    exact ⟨move115325, price50283⟩
  · unfold CheckedAddress
    rw [target115326]
    exact ⟨move115326, price50283⟩
  · unfold CheckedAddress
    rw [target115327]
    exact ⟨move115327, price50283⟩
  · unfold CheckedAddress
    rw [target115328]
    exact ⟨move115328, price50283⟩
  · unfold CheckedAddress
    rw [target115329]
    exact ⟨move115329, price50279⟩
  · unfold CheckedAddress
    rw [target115330]
    exact ⟨move115330, price50259⟩
  · unfold CheckedAddress
    rw [target115331]
    exact ⟨move115331, price50259⟩
  · unfold CheckedAddress
    rw [target115332]
    exact ⟨move115332, price50261⟩

end Levine.RankThreeLowCharts.Chart1479
