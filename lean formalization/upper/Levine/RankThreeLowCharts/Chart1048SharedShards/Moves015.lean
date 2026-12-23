import Levine.RankThreeLowCharts.Chart1048SharedShards.Input
import Levine.RankThreeLowCharts.Chart1048SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart1048SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart1048SharedShards.Prices021
import Levine.RankThreeLowCharts.Chart1048SharedShards.Prices022

namespace Levine.RankThreeLowCharts.Chart1048
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move107707 : moveTest 107707 = true := by kernel_check_true
private theorem target107707 : target (flat 107707) = 45399 := of_decide_eq_true (by kernel_check_true)

private theorem move107708 : moveTest 107708 = true := by kernel_check_true
private theorem target107708 : target (flat 107708) = 45403 := of_decide_eq_true (by kernel_check_true)

private theorem move107709 : moveTest 107709 = true := by kernel_check_true
private theorem target107709 : target (flat 107709) = 45431 := of_decide_eq_true (by kernel_check_true)

private theorem move107710 : moveTest 107710 = true := by kernel_check_true
private theorem target107710 : target (flat 107710) = 45433 := of_decide_eq_true (by kernel_check_true)

private theorem move107711 : moveTest 107711 = true := by kernel_check_true
private theorem target107711 : target (flat 107711) = 45399 := of_decide_eq_true (by kernel_check_true)

private theorem move107712 : moveTest 107712 = true := by kernel_check_true
private theorem target107712 : target (flat 107712) = 45403 := of_decide_eq_true (by kernel_check_true)

private theorem move107713 : moveTest 107713 = true := by kernel_check_true
private theorem target107713 : target (flat 107713) = 45431 := of_decide_eq_true (by kernel_check_true)

private theorem move107714 : moveTest 107714 = true := by kernel_check_true
private theorem target107714 : target (flat 107714) = 45433 := of_decide_eq_true (by kernel_check_true)

theorem moves15 (a : ℕ) (lo : 107707 ≤ a) (hi : a < 107715) :
    CheckedAddress a := by
  have choice : a = 107707 ∨ a = 107708 ∨ a = 107709 ∨ a = 107710 ∨ a = 107711 ∨ a = 107712 ∨ a = 107713 ∨ a = 107714 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target107707]
    exact ⟨move107707, price45399⟩
  · unfold CheckedAddress
    rw [target107708]
    exact ⟨move107708, price45403⟩
  · unfold CheckedAddress
    rw [target107709]
    exact ⟨move107709, price45431⟩
  · unfold CheckedAddress
    rw [target107710]
    exact ⟨move107710, price45433⟩
  · unfold CheckedAddress
    rw [target107711]
    exact ⟨move107711, price45399⟩
  · unfold CheckedAddress
    rw [target107712]
    exact ⟨move107712, price45403⟩
  · unfold CheckedAddress
    rw [target107713]
    exact ⟨move107713, price45431⟩
  · unfold CheckedAddress
    rw [target107714]
    exact ⟨move107714, price45433⟩

end Levine.RankThreeLowCharts.Chart1048
