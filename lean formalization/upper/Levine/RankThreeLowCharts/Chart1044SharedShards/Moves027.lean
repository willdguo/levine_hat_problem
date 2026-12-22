import Levine.RankThreeLowCharts.Chart1044SharedShards.Input
import Levine.RankThreeLowCharts.Chart1044SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart1044SharedShards.Prices003

namespace Levine.RankThreeLowCharts.Chart1044
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move107467 : moveTest 107467 = true := by kernel_check_true
private theorem target107467 : target (flat 107467) = 45387 := of_decide_eq_true (by kernel_check_true)

private theorem move107468 : moveTest 107468 = true := by kernel_check_true
private theorem target107468 : target (flat 107468) = 45387 := of_decide_eq_true (by kernel_check_true)

private theorem move107469 : moveTest 107469 = true := by kernel_check_true
private theorem target107469 : target (flat 107469) = 45381 := of_decide_eq_true (by kernel_check_true)

private theorem move107470 : moveTest 107470 = true := by kernel_check_true
private theorem target107470 : target (flat 107470) = 45387 := of_decide_eq_true (by kernel_check_true)

private theorem move107471 : moveTest 107471 = true := by kernel_check_true
private theorem target107471 : target (flat 107471) = 45387 := of_decide_eq_true (by kernel_check_true)

private theorem move107472 : moveTest 107472 = true := by kernel_check_true
private theorem target107472 : target (flat 107472) = 45381 := of_decide_eq_true (by kernel_check_true)

private theorem move107473 : moveTest 107473 = true := by kernel_check_true
private theorem target107473 : target (flat 107473) = 45387 := of_decide_eq_true (by kernel_check_true)

private theorem move107474 : moveTest 107474 = true := by kernel_check_true
private theorem target107474 : target (flat 107474) = 45387 := of_decide_eq_true (by kernel_check_true)


theorem moves27 (a : ℕ) (lo : 107467 ≤ a) (hi : a < 107475) :
    CheckedAddress a := by
  have choice : a = 107467 ∨ a = 107468 ∨ a = 107469 ∨ a = 107470 ∨ a = 107471 ∨ a = 107472 ∨ a = 107473 ∨ a = 107474 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target107467]
    exact ⟨move107467, price45387⟩
  · unfold CheckedAddress
    rw [target107468]
    exact ⟨move107468, price45387⟩
  · unfold CheckedAddress
    rw [target107469]
    exact ⟨move107469, price45381⟩
  · unfold CheckedAddress
    rw [target107470]
    exact ⟨move107470, price45387⟩
  · unfold CheckedAddress
    rw [target107471]
    exact ⟨move107471, price45387⟩
  · unfold CheckedAddress
    rw [target107472]
    exact ⟨move107472, price45381⟩
  · unfold CheckedAddress
    rw [target107473]
    exact ⟨move107473, price45387⟩
  · unfold CheckedAddress
    rw [target107474]
    exact ⟨move107474, price45387⟩

end Levine.RankThreeLowCharts.Chart1044
