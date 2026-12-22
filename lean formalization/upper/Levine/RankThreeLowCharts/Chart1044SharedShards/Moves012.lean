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

private theorem move107347 : moveTest 107347 = true := by kernel_check_true
private theorem target107347 : target (flat 107347) = 45385 := of_decide_eq_true (by kernel_check_true)

private theorem move107348 : moveTest 107348 = true := by kernel_check_true
private theorem target107348 : target (flat 107348) = 45383 := of_decide_eq_true (by kernel_check_true)

private theorem move107349 : moveTest 107349 = true := by kernel_check_true
private theorem target107349 : target (flat 107349) = 45380 := of_decide_eq_true (by kernel_check_true)

private theorem move107350 : moveTest 107350 = true := by kernel_check_true
private theorem target107350 : target (flat 107350) = 45384 := of_decide_eq_true (by kernel_check_true)

private theorem move107351 : moveTest 107351 = true := by kernel_check_true
private theorem target107351 : target (flat 107351) = 45384 := of_decide_eq_true (by kernel_check_true)

private theorem move107352 : moveTest 107352 = true := by kernel_check_true
private theorem target107352 : target (flat 107352) = 45380 := of_decide_eq_true (by kernel_check_true)

private theorem move107353 : moveTest 107353 = true := by kernel_check_true
private theorem target107353 : target (flat 107353) = 45384 := of_decide_eq_true (by kernel_check_true)

private theorem move107354 : moveTest 107354 = true := by kernel_check_true
private theorem target107354 : target (flat 107354) = 45384 := of_decide_eq_true (by kernel_check_true)


theorem moves12 (a : ℕ) (lo : 107347 ≤ a) (hi : a < 107355) :
    CheckedAddress a := by
  have choice : a = 107347 ∨ a = 107348 ∨ a = 107349 ∨ a = 107350 ∨ a = 107351 ∨ a = 107352 ∨ a = 107353 ∨ a = 107354 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target107347]
    exact ⟨move107347, price45385⟩
  · unfold CheckedAddress
    rw [target107348]
    exact ⟨move107348, price45383⟩
  · unfold CheckedAddress
    rw [target107349]
    exact ⟨move107349, price45380⟩
  · unfold CheckedAddress
    rw [target107350]
    exact ⟨move107350, price45384⟩
  · unfold CheckedAddress
    rw [target107351]
    exact ⟨move107351, price45384⟩
  · unfold CheckedAddress
    rw [target107352]
    exact ⟨move107352, price45380⟩
  · unfold CheckedAddress
    rw [target107353]
    exact ⟨move107353, price45384⟩
  · unfold CheckedAddress
    rw [target107354]
    exact ⟨move107354, price45384⟩

end Levine.RankThreeLowCharts.Chart1044
