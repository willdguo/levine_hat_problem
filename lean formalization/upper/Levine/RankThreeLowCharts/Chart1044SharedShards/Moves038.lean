import Levine.RankThreeLowCharts.Chart1044SharedShards.Input
import Levine.RankThreeLowCharts.Chart1044SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart1044SharedShards.Prices002

namespace Levine.RankThreeLowCharts.Chart1044
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move107555 : moveTest 107555 = true := by kernel_check_true
private theorem target107555 : target (flat 107555) = 45384 := of_decide_eq_true (by kernel_check_true)

private theorem move107556 : moveTest 107556 = true := by kernel_check_true
private theorem target107556 : target (flat 107556) = 45384 := of_decide_eq_true (by kernel_check_true)

private theorem move107557 : moveTest 107557 = true := by kernel_check_true
private theorem target107557 : target (flat 107557) = 45380 := of_decide_eq_true (by kernel_check_true)

private theorem move107558 : moveTest 107558 = true := by kernel_check_true
private theorem target107558 : target (flat 107558) = 45384 := of_decide_eq_true (by kernel_check_true)

private theorem move107559 : moveTest 107559 = true := by kernel_check_true
private theorem target107559 : target (flat 107559) = 45384 := of_decide_eq_true (by kernel_check_true)

private theorem move107560 : moveTest 107560 = true := by kernel_check_true
private theorem target107560 : target (flat 107560) = 45380 := of_decide_eq_true (by kernel_check_true)

private theorem move107561 : moveTest 107561 = true := by kernel_check_true
private theorem target107561 : target (flat 107561) = 45384 := of_decide_eq_true (by kernel_check_true)

private theorem move107562 : moveTest 107562 = true := by kernel_check_true
private theorem target107562 : target (flat 107562) = 45384 := of_decide_eq_true (by kernel_check_true)


theorem moves38 (a : ℕ) (lo : 107555 ≤ a) (hi : a < 107563) :
    CheckedAddress a := by
  have choice : a = 107555 ∨ a = 107556 ∨ a = 107557 ∨ a = 107558 ∨ a = 107559 ∨ a = 107560 ∨ a = 107561 ∨ a = 107562 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target107555]
    exact ⟨move107555, price45384⟩
  · unfold CheckedAddress
    rw [target107556]
    exact ⟨move107556, price45384⟩
  · unfold CheckedAddress
    rw [target107557]
    exact ⟨move107557, price45380⟩
  · unfold CheckedAddress
    rw [target107558]
    exact ⟨move107558, price45384⟩
  · unfold CheckedAddress
    rw [target107559]
    exact ⟨move107559, price45384⟩
  · unfold CheckedAddress
    rw [target107560]
    exact ⟨move107560, price45380⟩
  · unfold CheckedAddress
    rw [target107561]
    exact ⟨move107561, price45384⟩
  · unfold CheckedAddress
    rw [target107562]
    exact ⟨move107562, price45384⟩

end Levine.RankThreeLowCharts.Chart1044
