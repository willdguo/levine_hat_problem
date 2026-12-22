import Levine.RankThreeLowCharts.Chart1044SharedShards.Input
import Levine.RankThreeLowCharts.Chart1044SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart1044SharedShards.Prices002

namespace Levine.RankThreeLowCharts.Chart1044
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move107251 : moveTest 107251 = true := by kernel_check_true
private theorem target107251 : target (flat 107251) = 45380 := of_decide_eq_true (by kernel_check_true)

private theorem move107252 : moveTest 107252 = true := by kernel_check_true
private theorem target107252 : target (flat 107252) = 45384 := of_decide_eq_true (by kernel_check_true)

private theorem move107253 : moveTest 107253 = true := by kernel_check_true
private theorem target107253 : target (flat 107253) = 45384 := of_decide_eq_true (by kernel_check_true)

private theorem move107254 : moveTest 107254 = true := by kernel_check_true
private theorem target107254 : target (flat 107254) = 45380 := of_decide_eq_true (by kernel_check_true)

private theorem move107255 : moveTest 107255 = true := by kernel_check_true
private theorem target107255 : target (flat 107255) = 45384 := of_decide_eq_true (by kernel_check_true)

private theorem move107256 : moveTest 107256 = true := by kernel_check_true
private theorem target107256 : target (flat 107256) = 45384 := of_decide_eq_true (by kernel_check_true)

private theorem move107257 : moveTest 107257 = true := by kernel_check_true
private theorem target107257 : target (flat 107257) = 45380 := of_decide_eq_true (by kernel_check_true)

private theorem move107258 : moveTest 107258 = true := by kernel_check_true
private theorem target107258 : target (flat 107258) = 45384 := of_decide_eq_true (by kernel_check_true)


theorem moves0 (a : ℕ) (lo : 107251 ≤ a) (hi : a < 107259) :
    CheckedAddress a := by
  have choice : a = 107251 ∨ a = 107252 ∨ a = 107253 ∨ a = 107254 ∨ a = 107255 ∨ a = 107256 ∨ a = 107257 ∨ a = 107258 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target107251]
    exact ⟨move107251, price45380⟩
  · unfold CheckedAddress
    rw [target107252]
    exact ⟨move107252, price45384⟩
  · unfold CheckedAddress
    rw [target107253]
    exact ⟨move107253, price45384⟩
  · unfold CheckedAddress
    rw [target107254]
    exact ⟨move107254, price45380⟩
  · unfold CheckedAddress
    rw [target107255]
    exact ⟨move107255, price45384⟩
  · unfold CheckedAddress
    rw [target107256]
    exact ⟨move107256, price45384⟩
  · unfold CheckedAddress
    rw [target107257]
    exact ⟨move107257, price45380⟩
  · unfold CheckedAddress
    rw [target107258]
    exact ⟨move107258, price45384⟩

end Levine.RankThreeLowCharts.Chart1044
