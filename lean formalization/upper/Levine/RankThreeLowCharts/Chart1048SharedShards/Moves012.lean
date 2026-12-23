import Levine.RankThreeLowCharts.Chart1048SharedShards.Input
import Levine.RankThreeLowCharts.Chart1048SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart1048SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart1048SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart1048SharedShards.Prices016

namespace Levine.RankThreeLowCharts.Chart1048
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move107683 : moveTest 107683 = true := by kernel_check_true
private theorem target107683 : target (flat 107683) = 45389 := of_decide_eq_true (by kernel_check_true)

private theorem move107684 : moveTest 107684 = true := by kernel_check_true
private theorem target107684 : target (flat 107684) = 45397 := of_decide_eq_true (by kernel_check_true)

private theorem move107685 : moveTest 107685 = true := by kernel_check_true
private theorem target107685 : target (flat 107685) = 45417 := of_decide_eq_true (by kernel_check_true)

private theorem move107686 : moveTest 107686 = true := by kernel_check_true
private theorem target107686 : target (flat 107686) = 45421 := of_decide_eq_true (by kernel_check_true)

private theorem move107687 : moveTest 107687 = true := by kernel_check_true
private theorem target107687 : target (flat 107687) = 45389 := of_decide_eq_true (by kernel_check_true)

private theorem move107688 : moveTest 107688 = true := by kernel_check_true
private theorem target107688 : target (flat 107688) = 45397 := of_decide_eq_true (by kernel_check_true)

private theorem move107689 : moveTest 107689 = true := by kernel_check_true
private theorem target107689 : target (flat 107689) = 45417 := of_decide_eq_true (by kernel_check_true)

private theorem move107690 : moveTest 107690 = true := by kernel_check_true
private theorem target107690 : target (flat 107690) = 45421 := of_decide_eq_true (by kernel_check_true)

theorem moves12 (a : ℕ) (lo : 107683 ≤ a) (hi : a < 107691) :
    CheckedAddress a := by
  have choice : a = 107683 ∨ a = 107684 ∨ a = 107685 ∨ a = 107686 ∨ a = 107687 ∨ a = 107688 ∨ a = 107689 ∨ a = 107690 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target107683]
    exact ⟨move107683, price45389⟩
  · unfold CheckedAddress
    rw [target107684]
    exact ⟨move107684, price45397⟩
  · unfold CheckedAddress
    rw [target107685]
    exact ⟨move107685, price45417⟩
  · unfold CheckedAddress
    rw [target107686]
    exact ⟨move107686, price45421⟩
  · unfold CheckedAddress
    rw [target107687]
    exact ⟨move107687, price45389⟩
  · unfold CheckedAddress
    rw [target107688]
    exact ⟨move107688, price45397⟩
  · unfold CheckedAddress
    rw [target107689]
    exact ⟨move107689, price45417⟩
  · unfold CheckedAddress
    rw [target107690]
    exact ⟨move107690, price45421⟩

end Levine.RankThreeLowCharts.Chart1048
