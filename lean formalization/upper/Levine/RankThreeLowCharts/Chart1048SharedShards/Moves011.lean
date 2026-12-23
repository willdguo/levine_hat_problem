import Levine.RankThreeLowCharts.Chart1048SharedShards.Input
import Levine.RankThreeLowCharts.Chart1048SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart1048SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart1048SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart1048SharedShards.Prices016

namespace Levine.RankThreeLowCharts.Chart1048
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move107675 : moveTest 107675 = true := by kernel_check_true
private theorem target107675 : target (flat 107675) = 45388 := of_decide_eq_true (by kernel_check_true)

private theorem move107676 : moveTest 107676 = true := by kernel_check_true
private theorem target107676 : target (flat 107676) = 45396 := of_decide_eq_true (by kernel_check_true)

private theorem move107677 : moveTest 107677 = true := by kernel_check_true
private theorem target107677 : target (flat 107677) = 45412 := of_decide_eq_true (by kernel_check_true)

private theorem move107678 : moveTest 107678 = true := by kernel_check_true
private theorem target107678 : target (flat 107678) = 45420 := of_decide_eq_true (by kernel_check_true)

private theorem move107679 : moveTest 107679 = true := by kernel_check_true
private theorem target107679 : target (flat 107679) = 45388 := of_decide_eq_true (by kernel_check_true)

private theorem move107680 : moveTest 107680 = true := by kernel_check_true
private theorem target107680 : target (flat 107680) = 45396 := of_decide_eq_true (by kernel_check_true)

private theorem move107681 : moveTest 107681 = true := by kernel_check_true
private theorem target107681 : target (flat 107681) = 45412 := of_decide_eq_true (by kernel_check_true)

private theorem move107682 : moveTest 107682 = true := by kernel_check_true
private theorem target107682 : target (flat 107682) = 45420 := of_decide_eq_true (by kernel_check_true)

theorem moves11 (a : ℕ) (lo : 107675 ≤ a) (hi : a < 107683) :
    CheckedAddress a := by
  have choice : a = 107675 ∨ a = 107676 ∨ a = 107677 ∨ a = 107678 ∨ a = 107679 ∨ a = 107680 ∨ a = 107681 ∨ a = 107682 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target107675]
    exact ⟨move107675, price45388⟩
  · unfold CheckedAddress
    rw [target107676]
    exact ⟨move107676, price45396⟩
  · unfold CheckedAddress
    rw [target107677]
    exact ⟨move107677, price45412⟩
  · unfold CheckedAddress
    rw [target107678]
    exact ⟨move107678, price45420⟩
  · unfold CheckedAddress
    rw [target107679]
    exact ⟨move107679, price45388⟩
  · unfold CheckedAddress
    rw [target107680]
    exact ⟨move107680, price45396⟩
  · unfold CheckedAddress
    rw [target107681]
    exact ⟨move107681, price45412⟩
  · unfold CheckedAddress
    rw [target107682]
    exact ⟨move107682, price45420⟩

end Levine.RankThreeLowCharts.Chart1048
