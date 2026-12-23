import Levine.RankThreeLowCharts.Chart1048SharedShards.Input
import Levine.RankThreeLowCharts.Chart1048SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart1048SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart1048SharedShards.Prices018
import Levine.RankThreeLowCharts.Chart1048SharedShards.Prices020
import Levine.RankThreeLowCharts.Chart1048SharedShards.Prices021
import Levine.RankThreeLowCharts.Chart1048SharedShards.Prices022

namespace Levine.RankThreeLowCharts.Chart1048
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move107699 : moveTest 107699 = true := by kernel_check_true
private theorem target107699 : target (flat 107699) = 45407 := of_decide_eq_true (by kernel_check_true)

private theorem move107700 : moveTest 107700 = true := by kernel_check_true
private theorem target107700 : target (flat 107700) = 45403 := of_decide_eq_true (by kernel_check_true)

private theorem move107701 : moveTest 107701 = true := by kernel_check_true
private theorem target107701 : target (flat 107701) = 45433 := of_decide_eq_true (by kernel_check_true)

private theorem move107702 : moveTest 107702 = true := by kernel_check_true
private theorem target107702 : target (flat 107702) = 45428 := of_decide_eq_true (by kernel_check_true)

private theorem move107703 : moveTest 107703 = true := by kernel_check_true
private theorem target107703 : target (flat 107703) = 45431 := of_decide_eq_true (by kernel_check_true)

private theorem move107704 : moveTest 107704 = true := by kernel_check_true
private theorem target107704 : target (flat 107704) = 45425 := of_decide_eq_true (by kernel_check_true)

private theorem move107705 : moveTest 107705 = true := by kernel_check_true
private theorem target107705 : target (flat 107705) = 45431 := of_decide_eq_true (by kernel_check_true)

private theorem move107706 : moveTest 107706 = true := by kernel_check_true
private theorem target107706 : target (flat 107706) = 45425 := of_decide_eq_true (by kernel_check_true)

theorem moves14 (a : ℕ) (lo : 107699 ≤ a) (hi : a < 107707) :
    CheckedAddress a := by
  have choice : a = 107699 ∨ a = 107700 ∨ a = 107701 ∨ a = 107702 ∨ a = 107703 ∨ a = 107704 ∨ a = 107705 ∨ a = 107706 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target107699]
    exact ⟨move107699, price45407⟩
  · unfold CheckedAddress
    rw [target107700]
    exact ⟨move107700, price45403⟩
  · unfold CheckedAddress
    rw [target107701]
    exact ⟨move107701, price45433⟩
  · unfold CheckedAddress
    rw [target107702]
    exact ⟨move107702, price45428⟩
  · unfold CheckedAddress
    rw [target107703]
    exact ⟨move107703, price45431⟩
  · unfold CheckedAddress
    rw [target107704]
    exact ⟨move107704, price45425⟩
  · unfold CheckedAddress
    rw [target107705]
    exact ⟨move107705, price45431⟩
  · unfold CheckedAddress
    rw [target107706]
    exact ⟨move107706, price45425⟩

end Levine.RankThreeLowCharts.Chart1048
