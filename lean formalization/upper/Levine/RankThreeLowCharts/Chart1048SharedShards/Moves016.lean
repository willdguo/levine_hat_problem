import Levine.RankThreeLowCharts.Chart1048SharedShards.Input
import Levine.RankThreeLowCharts.Chart1048SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart1048SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart1048SharedShards.Prices018
import Levine.RankThreeLowCharts.Chart1048SharedShards.Prices020

namespace Levine.RankThreeLowCharts.Chart1048
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move107715 : moveTest 107715 = true := by kernel_check_true
private theorem target107715 : target (flat 107715) = 45398 := of_decide_eq_true (by kernel_check_true)

private theorem move107716 : moveTest 107716 = true := by kernel_check_true
private theorem target107716 : target (flat 107716) = 45407 := of_decide_eq_true (by kernel_check_true)

private theorem move107717 : moveTest 107717 = true := by kernel_check_true
private theorem target107717 : target (flat 107717) = 45425 := of_decide_eq_true (by kernel_check_true)

private theorem move107718 : moveTest 107718 = true := by kernel_check_true
private theorem target107718 : target (flat 107718) = 45428 := of_decide_eq_true (by kernel_check_true)

private theorem move107719 : moveTest 107719 = true := by kernel_check_true
private theorem target107719 : target (flat 107719) = 45398 := of_decide_eq_true (by kernel_check_true)

private theorem move107720 : moveTest 107720 = true := by kernel_check_true
private theorem target107720 : target (flat 107720) = 45407 := of_decide_eq_true (by kernel_check_true)

private theorem move107721 : moveTest 107721 = true := by kernel_check_true
private theorem target107721 : target (flat 107721) = 45425 := of_decide_eq_true (by kernel_check_true)

private theorem move107722 : moveTest 107722 = true := by kernel_check_true
private theorem target107722 : target (flat 107722) = 45428 := of_decide_eq_true (by kernel_check_true)

theorem moves16 (a : ℕ) (lo : 107715 ≤ a) (hi : a < 107723) :
    CheckedAddress a := by
  have choice : a = 107715 ∨ a = 107716 ∨ a = 107717 ∨ a = 107718 ∨ a = 107719 ∨ a = 107720 ∨ a = 107721 ∨ a = 107722 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target107715]
    exact ⟨move107715, price45398⟩
  · unfold CheckedAddress
    rw [target107716]
    exact ⟨move107716, price45407⟩
  · unfold CheckedAddress
    rw [target107717]
    exact ⟨move107717, price45425⟩
  · unfold CheckedAddress
    rw [target107718]
    exact ⟨move107718, price45428⟩
  · unfold CheckedAddress
    rw [target107719]
    exact ⟨move107719, price45398⟩
  · unfold CheckedAddress
    rw [target107720]
    exact ⟨move107720, price45407⟩
  · unfold CheckedAddress
    rw [target107721]
    exact ⟨move107721, price45425⟩
  · unfold CheckedAddress
    rw [target107722]
    exact ⟨move107722, price45428⟩

end Levine.RankThreeLowCharts.Chart1048
