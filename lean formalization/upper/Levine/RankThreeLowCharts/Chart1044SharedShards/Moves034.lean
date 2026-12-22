import Levine.RankThreeLowCharts.Chart1044SharedShards.Input
import Levine.RankThreeLowCharts.Chart1044SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart1044SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart1044SharedShards.Prices003

namespace Levine.RankThreeLowCharts.Chart1044
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move107523 : moveTest 107523 = true := by kernel_check_true
private theorem target107523 : target (flat 107523) = 45383 := of_decide_eq_true (by kernel_check_true)

private theorem move107524 : moveTest 107524 = true := by kernel_check_true
private theorem target107524 : target (flat 107524) = 45385 := of_decide_eq_true (by kernel_check_true)

private theorem move107525 : moveTest 107525 = true := by kernel_check_true
private theorem target107525 : target (flat 107525) = 45386 := of_decide_eq_true (by kernel_check_true)

private theorem move107526 : moveTest 107526 = true := by kernel_check_true
private theorem target107526 : target (flat 107526) = 45382 := of_decide_eq_true (by kernel_check_true)

private theorem move107527 : moveTest 107527 = true := by kernel_check_true
private theorem target107527 : target (flat 107527) = 45383 := of_decide_eq_true (by kernel_check_true)

private theorem move107528 : moveTest 107528 = true := by kernel_check_true
private theorem target107528 : target (flat 107528) = 45386 := of_decide_eq_true (by kernel_check_true)

private theorem move107529 : moveTest 107529 = true := by kernel_check_true
private theorem target107529 : target (flat 107529) = 45385 := of_decide_eq_true (by kernel_check_true)

private theorem move107530 : moveTest 107530 = true := by kernel_check_true
private theorem target107530 : target (flat 107530) = 45382 := of_decide_eq_true (by kernel_check_true)


theorem moves34 (a : ℕ) (lo : 107523 ≤ a) (hi : a < 107531) :
    CheckedAddress a := by
  have choice : a = 107523 ∨ a = 107524 ∨ a = 107525 ∨ a = 107526 ∨ a = 107527 ∨ a = 107528 ∨ a = 107529 ∨ a = 107530 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target107523]
    exact ⟨move107523, price45383⟩
  · unfold CheckedAddress
    rw [target107524]
    exact ⟨move107524, price45385⟩
  · unfold CheckedAddress
    rw [target107525]
    exact ⟨move107525, price45386⟩
  · unfold CheckedAddress
    rw [target107526]
    exact ⟨move107526, price45382⟩
  · unfold CheckedAddress
    rw [target107527]
    exact ⟨move107527, price45383⟩
  · unfold CheckedAddress
    rw [target107528]
    exact ⟨move107528, price45386⟩
  · unfold CheckedAddress
    rw [target107529]
    exact ⟨move107529, price45385⟩
  · unfold CheckedAddress
    rw [target107530]
    exact ⟨move107530, price45382⟩

end Levine.RankThreeLowCharts.Chart1044
