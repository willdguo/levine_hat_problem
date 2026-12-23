import Levine.RankThreeLowCharts.Chart1048SharedShards.Input
import Levine.RankThreeLowCharts.Chart1048SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart1048SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart1048SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart1048SharedShards.Prices014

namespace Levine.RankThreeLowCharts.Chart1048
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move107723 : moveTest 107723 = true := by kernel_check_true
private theorem target107723 : target (flat 107723) = 45389 := of_decide_eq_true (by kernel_check_true)

private theorem move107724 : moveTest 107724 = true := by kernel_check_true
private theorem target107724 : target (flat 107724) = 45397 := of_decide_eq_true (by kernel_check_true)

private theorem move107725 : moveTest 107725 = true := by kernel_check_true
private theorem target107725 : target (flat 107725) = 45388 := of_decide_eq_true (by kernel_check_true)

private theorem move107726 : moveTest 107726 = true := by kernel_check_true
private theorem target107726 : target (flat 107726) = 45396 := of_decide_eq_true (by kernel_check_true)

private theorem move107727 : moveTest 107727 = true := by kernel_check_true
private theorem target107727 : target (flat 107727) = 45417 := of_decide_eq_true (by kernel_check_true)

private theorem move107728 : moveTest 107728 = true := by kernel_check_true
private theorem target107728 : target (flat 107728) = 45412 := of_decide_eq_true (by kernel_check_true)

private theorem move107729 : moveTest 107729 = true := by kernel_check_true
private theorem target107729 : target (flat 107729) = 45389 := of_decide_eq_true (by kernel_check_true)

private theorem move107730 : moveTest 107730 = true := by kernel_check_true
private theorem target107730 : target (flat 107730) = 45397 := of_decide_eq_true (by kernel_check_true)

theorem moves17 (a : ℕ) (lo : 107723 ≤ a) (hi : a < 107731) :
    CheckedAddress a := by
  have choice : a = 107723 ∨ a = 107724 ∨ a = 107725 ∨ a = 107726 ∨ a = 107727 ∨ a = 107728 ∨ a = 107729 ∨ a = 107730 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target107723]
    exact ⟨move107723, price45389⟩
  · unfold CheckedAddress
    rw [target107724]
    exact ⟨move107724, price45397⟩
  · unfold CheckedAddress
    rw [target107725]
    exact ⟨move107725, price45388⟩
  · unfold CheckedAddress
    rw [target107726]
    exact ⟨move107726, price45396⟩
  · unfold CheckedAddress
    rw [target107727]
    exact ⟨move107727, price45417⟩
  · unfold CheckedAddress
    rw [target107728]
    exact ⟨move107728, price45412⟩
  · unfold CheckedAddress
    rw [target107729]
    exact ⟨move107729, price45389⟩
  · unfold CheckedAddress
    rw [target107730]
    exact ⟨move107730, price45397⟩

end Levine.RankThreeLowCharts.Chart1048
