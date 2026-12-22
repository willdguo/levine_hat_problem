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

private theorem move107363 : moveTest 107363 = true := by kernel_check_true
private theorem target107363 : target (flat 107363) = 45386 := of_decide_eq_true (by kernel_check_true)

private theorem move107364 : moveTest 107364 = true := by kernel_check_true
private theorem target107364 : target (flat 107364) = 45383 := of_decide_eq_true (by kernel_check_true)

private theorem move107365 : moveTest 107365 = true := by kernel_check_true
private theorem target107365 : target (flat 107365) = 45382 := of_decide_eq_true (by kernel_check_true)

private theorem move107366 : moveTest 107366 = true := by kernel_check_true
private theorem target107366 : target (flat 107366) = 45385 := of_decide_eq_true (by kernel_check_true)

private theorem move107367 : moveTest 107367 = true := by kernel_check_true
private theorem target107367 : target (flat 107367) = 45386 := of_decide_eq_true (by kernel_check_true)

private theorem move107368 : moveTest 107368 = true := by kernel_check_true
private theorem target107368 : target (flat 107368) = 45383 := of_decide_eq_true (by kernel_check_true)

private theorem move107369 : moveTest 107369 = true := by kernel_check_true
private theorem target107369 : target (flat 107369) = 45382 := of_decide_eq_true (by kernel_check_true)

private theorem move107370 : moveTest 107370 = true := by kernel_check_true
private theorem target107370 : target (flat 107370) = 45385 := of_decide_eq_true (by kernel_check_true)


theorem moves14 (a : ℕ) (lo : 107363 ≤ a) (hi : a < 107371) :
    CheckedAddress a := by
  have choice : a = 107363 ∨ a = 107364 ∨ a = 107365 ∨ a = 107366 ∨ a = 107367 ∨ a = 107368 ∨ a = 107369 ∨ a = 107370 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target107363]
    exact ⟨move107363, price45386⟩
  · unfold CheckedAddress
    rw [target107364]
    exact ⟨move107364, price45383⟩
  · unfold CheckedAddress
    rw [target107365]
    exact ⟨move107365, price45382⟩
  · unfold CheckedAddress
    rw [target107366]
    exact ⟨move107366, price45385⟩
  · unfold CheckedAddress
    rw [target107367]
    exact ⟨move107367, price45386⟩
  · unfold CheckedAddress
    rw [target107368]
    exact ⟨move107368, price45383⟩
  · unfold CheckedAddress
    rw [target107369]
    exact ⟨move107369, price45382⟩
  · unfold CheckedAddress
    rw [target107370]
    exact ⟨move107370, price45385⟩

end Levine.RankThreeLowCharts.Chart1044
