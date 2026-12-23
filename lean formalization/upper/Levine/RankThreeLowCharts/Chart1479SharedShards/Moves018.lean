import Levine.RankThreeLowCharts.Chart1479SharedShards.Input
import Levine.RankThreeLowCharts.Chart1479SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart1479SharedShards.Prices010

namespace Levine.RankThreeLowCharts.Chart1479
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move115349 : moveTest 115349 = true := by kernel_check_true
private theorem target115349 : target (flat 115349) = 50267 := of_decide_eq_true (by kernel_check_true)

private theorem move115350 : moveTest 115350 = true := by kernel_check_true
private theorem target115350 : target (flat 115350) = 50277 := of_decide_eq_true (by kernel_check_true)

private theorem move115351 : moveTest 115351 = true := by kernel_check_true
private theorem target115351 : target (flat 115351) = 50267 := of_decide_eq_true (by kernel_check_true)

private theorem move115352 : moveTest 115352 = true := by kernel_check_true
private theorem target115352 : target (flat 115352) = 50268 := of_decide_eq_true (by kernel_check_true)

private theorem move115353 : moveTest 115353 = true := by kernel_check_true
private theorem target115353 : target (flat 115353) = 50277 := of_decide_eq_true (by kernel_check_true)

private theorem move115354 : moveTest 115354 = true := by kernel_check_true
private theorem target115354 : target (flat 115354) = 50268 := of_decide_eq_true (by kernel_check_true)

private theorem move115355 : moveTest 115355 = true := by kernel_check_true
private theorem target115355 : target (flat 115355) = 50267 := of_decide_eq_true (by kernel_check_true)

private theorem move115356 : moveTest 115356 = true := by kernel_check_true
private theorem target115356 : target (flat 115356) = 50277 := of_decide_eq_true (by kernel_check_true)

theorem moves18 (a : ℕ) (lo : 115349 ≤ a) (hi : a < 115357) :
    CheckedAddress a := by
  have choice : a = 115349 ∨ a = 115350 ∨ a = 115351 ∨ a = 115352 ∨ a = 115353 ∨ a = 115354 ∨ a = 115355 ∨ a = 115356 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target115349]
    exact ⟨move115349, price50267⟩
  · unfold CheckedAddress
    rw [target115350]
    exact ⟨move115350, price50277⟩
  · unfold CheckedAddress
    rw [target115351]
    exact ⟨move115351, price50267⟩
  · unfold CheckedAddress
    rw [target115352]
    exact ⟨move115352, price50268⟩
  · unfold CheckedAddress
    rw [target115353]
    exact ⟨move115353, price50277⟩
  · unfold CheckedAddress
    rw [target115354]
    exact ⟨move115354, price50268⟩
  · unfold CheckedAddress
    rw [target115355]
    exact ⟨move115355, price50267⟩
  · unfold CheckedAddress
    rw [target115356]
    exact ⟨move115356, price50277⟩

end Levine.RankThreeLowCharts.Chart1479
