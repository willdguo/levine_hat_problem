import Levine.RankThreeLowCharts.Chart1048SharedShards.Input
import Levine.RankThreeLowCharts.Chart1048SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart1048SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart1048SharedShards.Prices019
import Levine.RankThreeLowCharts.Chart1048SharedShards.Prices022

namespace Levine.RankThreeLowCharts.Chart1048
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move107763 : moveTest 107763 = true := by kernel_check_true
private theorem target107763 : target (flat 107763) = 45432 := of_decide_eq_true (by kernel_check_true)

private theorem move107764 : moveTest 107764 = true := by kernel_check_true
private theorem target107764 : target (flat 107764) = 45432 := of_decide_eq_true (by kernel_check_true)

private theorem move107765 : moveTest 107765 = true := by kernel_check_true
private theorem target107765 : target (flat 107765) = 45427 := of_decide_eq_true (by kernel_check_true)

private theorem move107766 : moveTest 107766 = true := by kernel_check_true
private theorem target107766 : target (flat 107766) = 45427 := of_decide_eq_true (by kernel_check_true)

private theorem move107767 : moveTest 107767 = true := by kernel_check_true
private theorem target107767 : target (flat 107767) = 45416 := of_decide_eq_true (by kernel_check_true)

private theorem move107768 : moveTest 107768 = true := by kernel_check_true
private theorem target107768 : target (flat 107768) = 45411 := of_decide_eq_true (by kernel_check_true)

private theorem move107769 : moveTest 107769 = true := by kernel_check_true
private theorem target107769 : target (flat 107769) = 45416 := of_decide_eq_true (by kernel_check_true)

private theorem move107770 : moveTest 107770 = true := by kernel_check_true
private theorem target107770 : target (flat 107770) = 45411 := of_decide_eq_true (by kernel_check_true)

theorem moves22 (a : ℕ) (lo : 107763 ≤ a) (hi : a < 107771) :
    CheckedAddress a := by
  have choice : a = 107763 ∨ a = 107764 ∨ a = 107765 ∨ a = 107766 ∨ a = 107767 ∨ a = 107768 ∨ a = 107769 ∨ a = 107770 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target107763]
    exact ⟨move107763, price45432⟩
  · unfold CheckedAddress
    rw [target107764]
    exact ⟨move107764, price45432⟩
  · unfold CheckedAddress
    rw [target107765]
    exact ⟨move107765, price45427⟩
  · unfold CheckedAddress
    rw [target107766]
    exact ⟨move107766, price45427⟩
  · unfold CheckedAddress
    rw [target107767]
    exact ⟨move107767, price45416⟩
  · unfold CheckedAddress
    rw [target107768]
    exact ⟨move107768, price45411⟩
  · unfold CheckedAddress
    rw [target107769]
    exact ⟨move107769, price45416⟩
  · unfold CheckedAddress
    rw [target107770]
    exact ⟨move107770, price45411⟩

end Levine.RankThreeLowCharts.Chart1048
