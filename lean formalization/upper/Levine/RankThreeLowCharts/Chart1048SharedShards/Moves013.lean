import Levine.RankThreeLowCharts.Chart1048SharedShards.Input
import Levine.RankThreeLowCharts.Chart1048SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart1048SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart1048SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart1048SharedShards.Prices020
import Levine.RankThreeLowCharts.Chart1048SharedShards.Prices022

namespace Levine.RankThreeLowCharts.Chart1048
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move107691 : moveTest 107691 = true := by kernel_check_true
private theorem target107691 : target (flat 107691) = 45399 := of_decide_eq_true (by kernel_check_true)

private theorem move107692 : moveTest 107692 = true := by kernel_check_true
private theorem target107692 : target (flat 107692) = 45398 := of_decide_eq_true (by kernel_check_true)

private theorem move107693 : moveTest 107693 = true := by kernel_check_true
private theorem target107693 : target (flat 107693) = 45407 := of_decide_eq_true (by kernel_check_true)

private theorem move107694 : moveTest 107694 = true := by kernel_check_true
private theorem target107694 : target (flat 107694) = 45403 := of_decide_eq_true (by kernel_check_true)

private theorem move107695 : moveTest 107695 = true := by kernel_check_true
private theorem target107695 : target (flat 107695) = 45433 := of_decide_eq_true (by kernel_check_true)

private theorem move107696 : moveTest 107696 = true := by kernel_check_true
private theorem target107696 : target (flat 107696) = 45428 := of_decide_eq_true (by kernel_check_true)

private theorem move107697 : moveTest 107697 = true := by kernel_check_true
private theorem target107697 : target (flat 107697) = 45399 := of_decide_eq_true (by kernel_check_true)

private theorem move107698 : moveTest 107698 = true := by kernel_check_true
private theorem target107698 : target (flat 107698) = 45398 := of_decide_eq_true (by kernel_check_true)

theorem moves13 (a : ℕ) (lo : 107691 ≤ a) (hi : a < 107699) :
    CheckedAddress a := by
  have choice : a = 107691 ∨ a = 107692 ∨ a = 107693 ∨ a = 107694 ∨ a = 107695 ∨ a = 107696 ∨ a = 107697 ∨ a = 107698 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target107691]
    exact ⟨move107691, price45399⟩
  · unfold CheckedAddress
    rw [target107692]
    exact ⟨move107692, price45398⟩
  · unfold CheckedAddress
    rw [target107693]
    exact ⟨move107693, price45407⟩
  · unfold CheckedAddress
    rw [target107694]
    exact ⟨move107694, price45403⟩
  · unfold CheckedAddress
    rw [target107695]
    exact ⟨move107695, price45433⟩
  · unfold CheckedAddress
    rw [target107696]
    exact ⟨move107696, price45428⟩
  · unfold CheckedAddress
    rw [target107697]
    exact ⟨move107697, price45399⟩
  · unfold CheckedAddress
    rw [target107698]
    exact ⟨move107698, price45398⟩

end Levine.RankThreeLowCharts.Chart1048
