import Levine.RankThreeLowCharts.Chart1048SharedShards.Input
import Levine.RankThreeLowCharts.Chart1048SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart1048SharedShards.Prices019

namespace Levine.RankThreeLowCharts.Chart1048
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move107667 : moveTest 107667 = true := by kernel_check_true
private theorem target107667 : target (flat 107667) = 45415 := of_decide_eq_true (by kernel_check_true)

private theorem move107668 : moveTest 107668 = true := by kernel_check_true
private theorem target107668 : target (flat 107668) = 45415 := of_decide_eq_true (by kernel_check_true)

private theorem move107669 : moveTest 107669 = true := by kernel_check_true
private theorem target107669 : target (flat 107669) = 45426 := of_decide_eq_true (by kernel_check_true)

private theorem move107670 : moveTest 107670 = true := by kernel_check_true
private theorem target107670 : target (flat 107670) = 45426 := of_decide_eq_true (by kernel_check_true)

private theorem move107671 : moveTest 107671 = true := by kernel_check_true
private theorem target107671 : target (flat 107671) = 45426 := of_decide_eq_true (by kernel_check_true)

private theorem move107672 : moveTest 107672 = true := by kernel_check_true
private theorem target107672 : target (flat 107672) = 45426 := of_decide_eq_true (by kernel_check_true)

private theorem move107673 : moveTest 107673 = true := by kernel_check_true
private theorem target107673 : target (flat 107673) = 45415 := of_decide_eq_true (by kernel_check_true)

private theorem move107674 : moveTest 107674 = true := by kernel_check_true
private theorem target107674 : target (flat 107674) = 45415 := of_decide_eq_true (by kernel_check_true)

theorem moves10 (a : ℕ) (lo : 107667 ≤ a) (hi : a < 107675) :
    CheckedAddress a := by
  have choice : a = 107667 ∨ a = 107668 ∨ a = 107669 ∨ a = 107670 ∨ a = 107671 ∨ a = 107672 ∨ a = 107673 ∨ a = 107674 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target107667]
    exact ⟨move107667, price45415⟩
  · unfold CheckedAddress
    rw [target107668]
    exact ⟨move107668, price45415⟩
  · unfold CheckedAddress
    rw [target107669]
    exact ⟨move107669, price45426⟩
  · unfold CheckedAddress
    rw [target107670]
    exact ⟨move107670, price45426⟩
  · unfold CheckedAddress
    rw [target107671]
    exact ⟨move107671, price45426⟩
  · unfold CheckedAddress
    rw [target107672]
    exact ⟨move107672, price45426⟩
  · unfold CheckedAddress
    rw [target107673]
    exact ⟨move107673, price45415⟩
  · unfold CheckedAddress
    rw [target107674]
    exact ⟨move107674, price45415⟩

end Levine.RankThreeLowCharts.Chart1048
