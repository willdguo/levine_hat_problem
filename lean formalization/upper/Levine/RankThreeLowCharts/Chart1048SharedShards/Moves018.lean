import Levine.RankThreeLowCharts.Chart1048SharedShards.Input
import Levine.RankThreeLowCharts.Chart1048SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart1048SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart1048SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart1048SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart1048SharedShards.Prices016

namespace Levine.RankThreeLowCharts.Chart1048
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move107731 : moveTest 107731 = true := by kernel_check_true
private theorem target107731 : target (flat 107731) = 45388 := of_decide_eq_true (by kernel_check_true)

private theorem move107732 : moveTest 107732 = true := by kernel_check_true
private theorem target107732 : target (flat 107732) = 45396 := of_decide_eq_true (by kernel_check_true)

private theorem move107733 : moveTest 107733 = true := by kernel_check_true
private theorem target107733 : target (flat 107733) = 45412 := of_decide_eq_true (by kernel_check_true)

private theorem move107734 : moveTest 107734 = true := by kernel_check_true
private theorem target107734 : target (flat 107734) = 45417 := of_decide_eq_true (by kernel_check_true)

private theorem move107735 : moveTest 107735 = true := by kernel_check_true
private theorem target107735 : target (flat 107735) = 45421 := of_decide_eq_true (by kernel_check_true)

private theorem move107736 : moveTest 107736 = true := by kernel_check_true
private theorem target107736 : target (flat 107736) = 45420 := of_decide_eq_true (by kernel_check_true)

private theorem move107737 : moveTest 107737 = true := by kernel_check_true
private theorem target107737 : target (flat 107737) = 45421 := of_decide_eq_true (by kernel_check_true)

private theorem move107738 : moveTest 107738 = true := by kernel_check_true
private theorem target107738 : target (flat 107738) = 45420 := of_decide_eq_true (by kernel_check_true)

theorem moves18 (a : ℕ) (lo : 107731 ≤ a) (hi : a < 107739) :
    CheckedAddress a := by
  have choice : a = 107731 ∨ a = 107732 ∨ a = 107733 ∨ a = 107734 ∨ a = 107735 ∨ a = 107736 ∨ a = 107737 ∨ a = 107738 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target107731]
    exact ⟨move107731, price45388⟩
  · unfold CheckedAddress
    rw [target107732]
    exact ⟨move107732, price45396⟩
  · unfold CheckedAddress
    rw [target107733]
    exact ⟨move107733, price45412⟩
  · unfold CheckedAddress
    rw [target107734]
    exact ⟨move107734, price45417⟩
  · unfold CheckedAddress
    rw [target107735]
    exact ⟨move107735, price45421⟩
  · unfold CheckedAddress
    rw [target107736]
    exact ⟨move107736, price45420⟩
  · unfold CheckedAddress
    rw [target107737]
    exact ⟨move107737, price45421⟩
  · unfold CheckedAddress
    rw [target107738]
    exact ⟨move107738, price45420⟩

end Levine.RankThreeLowCharts.Chart1048
