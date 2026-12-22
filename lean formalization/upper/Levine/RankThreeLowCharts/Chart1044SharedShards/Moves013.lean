import Levine.RankThreeLowCharts.Chart1044SharedShards.Input
import Levine.RankThreeLowCharts.Chart1044SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart1044SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart1044SharedShards.Prices002

namespace Levine.RankThreeLowCharts.Chart1044
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move107355 : moveTest 107355 = true := by kernel_check_true
private theorem target107355 : target (flat 107355) = 45380 := of_decide_eq_true (by kernel_check_true)

private theorem move107356 : moveTest 107356 = true := by kernel_check_true
private theorem target107356 : target (flat 107356) = 45384 := of_decide_eq_true (by kernel_check_true)

private theorem move107357 : moveTest 107357 = true := by kernel_check_true
private theorem target107357 : target (flat 107357) = 45384 := of_decide_eq_true (by kernel_check_true)

private theorem move107358 : moveTest 107358 = true := by kernel_check_true
private theorem target107358 : target (flat 107358) = 45380 := of_decide_eq_true (by kernel_check_true)

private theorem move107359 : moveTest 107359 = true := by kernel_check_true
private theorem target107359 : target (flat 107359) = 45384 := of_decide_eq_true (by kernel_check_true)

private theorem move107360 : moveTest 107360 = true := by kernel_check_true
private theorem target107360 : target (flat 107360) = 45384 := of_decide_eq_true (by kernel_check_true)

private theorem move107361 : moveTest 107361 = true := by kernel_check_true
private theorem target107361 : target (flat 107361) = 45382 := of_decide_eq_true (by kernel_check_true)

private theorem move107362 : moveTest 107362 = true := by kernel_check_true
private theorem target107362 : target (flat 107362) = 45385 := of_decide_eq_true (by kernel_check_true)


theorem moves13 (a : ℕ) (lo : 107355 ≤ a) (hi : a < 107363) :
    CheckedAddress a := by
  have choice : a = 107355 ∨ a = 107356 ∨ a = 107357 ∨ a = 107358 ∨ a = 107359 ∨ a = 107360 ∨ a = 107361 ∨ a = 107362 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target107355]
    exact ⟨move107355, price45380⟩
  · unfold CheckedAddress
    rw [target107356]
    exact ⟨move107356, price45384⟩
  · unfold CheckedAddress
    rw [target107357]
    exact ⟨move107357, price45384⟩
  · unfold CheckedAddress
    rw [target107358]
    exact ⟨move107358, price45380⟩
  · unfold CheckedAddress
    rw [target107359]
    exact ⟨move107359, price45384⟩
  · unfold CheckedAddress
    rw [target107360]
    exact ⟨move107360, price45384⟩
  · unfold CheckedAddress
    rw [target107361]
    exact ⟨move107361, price45382⟩
  · unfold CheckedAddress
    rw [target107362]
    exact ⟨move107362, price45385⟩

end Levine.RankThreeLowCharts.Chart1044
