import Levine.RankThreeLowCharts.Chart1044SharedShards.Input
import Levine.RankThreeLowCharts.Chart1044SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart1044SharedShards.Prices003

namespace Levine.RankThreeLowCharts.Chart1044
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move107379 : moveTest 107379 = true := by kernel_check_true
private theorem target107379 : target (flat 107379) = 45387 := of_decide_eq_true (by kernel_check_true)

private theorem move107380 : moveTest 107380 = true := by kernel_check_true
private theorem target107380 : target (flat 107380) = 45381 := of_decide_eq_true (by kernel_check_true)

private theorem move107381 : moveTest 107381 = true := by kernel_check_true
private theorem target107381 : target (flat 107381) = 45387 := of_decide_eq_true (by kernel_check_true)

private theorem move107382 : moveTest 107382 = true := by kernel_check_true
private theorem target107382 : target (flat 107382) = 45387 := of_decide_eq_true (by kernel_check_true)

private theorem move107383 : moveTest 107383 = true := by kernel_check_true
private theorem target107383 : target (flat 107383) = 45381 := of_decide_eq_true (by kernel_check_true)

private theorem move107384 : moveTest 107384 = true := by kernel_check_true
private theorem target107384 : target (flat 107384) = 45387 := of_decide_eq_true (by kernel_check_true)

private theorem move107385 : moveTest 107385 = true := by kernel_check_true
private theorem target107385 : target (flat 107385) = 45387 := of_decide_eq_true (by kernel_check_true)

private theorem move107386 : moveTest 107386 = true := by kernel_check_true
private theorem target107386 : target (flat 107386) = 45381 := of_decide_eq_true (by kernel_check_true)


theorem moves16 (a : ℕ) (lo : 107379 ≤ a) (hi : a < 107387) :
    CheckedAddress a := by
  have choice : a = 107379 ∨ a = 107380 ∨ a = 107381 ∨ a = 107382 ∨ a = 107383 ∨ a = 107384 ∨ a = 107385 ∨ a = 107386 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target107379]
    exact ⟨move107379, price45387⟩
  · unfold CheckedAddress
    rw [target107380]
    exact ⟨move107380, price45381⟩
  · unfold CheckedAddress
    rw [target107381]
    exact ⟨move107381, price45387⟩
  · unfold CheckedAddress
    rw [target107382]
    exact ⟨move107382, price45387⟩
  · unfold CheckedAddress
    rw [target107383]
    exact ⟨move107383, price45381⟩
  · unfold CheckedAddress
    rw [target107384]
    exact ⟨move107384, price45387⟩
  · unfold CheckedAddress
    rw [target107385]
    exact ⟨move107385, price45387⟩
  · unfold CheckedAddress
    rw [target107386]
    exact ⟨move107386, price45381⟩

end Levine.RankThreeLowCharts.Chart1044
