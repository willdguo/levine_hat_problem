import Levine.RankThreeLowCharts.Chart1048SharedShards.Input
import Levine.RankThreeLowCharts.Chart1048SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart1048SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart1048SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart1048SharedShards.Prices015

namespace Levine.RankThreeLowCharts.Chart1048
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move107603 : moveTest 107603 = true := by kernel_check_true
private theorem target107603 : target (flat 107603) = 45418 := of_decide_eq_true (by kernel_check_true)

private theorem move107604 : moveTest 107604 = true := by kernel_check_true
private theorem target107604 : target (flat 107604) = 45418 := of_decide_eq_true (by kernel_check_true)

private theorem move107605 : moveTest 107605 = true := by kernel_check_true
private theorem target107605 : target (flat 107605) = 45419 := of_decide_eq_true (by kernel_check_true)

private theorem move107606 : moveTest 107606 = true := by kernel_check_true
private theorem target107606 : target (flat 107606) = 45419 := of_decide_eq_true (by kernel_check_true)

private theorem move107607 : moveTest 107607 = true := by kernel_check_true
private theorem target107607 : target (flat 107607) = 45394 := of_decide_eq_true (by kernel_check_true)

private theorem move107608 : moveTest 107608 = true := by kernel_check_true
private theorem target107608 : target (flat 107608) = 45394 := of_decide_eq_true (by kernel_check_true)

private theorem move107609 : moveTest 107609 = true := by kernel_check_true
private theorem target107609 : target (flat 107609) = 45406 := of_decide_eq_true (by kernel_check_true)

private theorem move107610 : moveTest 107610 = true := by kernel_check_true
private theorem target107610 : target (flat 107610) = 45402 := of_decide_eq_true (by kernel_check_true)

theorem moves2 (a : ℕ) (lo : 107603 ≤ a) (hi : a < 107611) :
    CheckedAddress a := by
  have choice : a = 107603 ∨ a = 107604 ∨ a = 107605 ∨ a = 107606 ∨ a = 107607 ∨ a = 107608 ∨ a = 107609 ∨ a = 107610 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target107603]
    exact ⟨move107603, price45418⟩
  · unfold CheckedAddress
    rw [target107604]
    exact ⟨move107604, price45418⟩
  · unfold CheckedAddress
    rw [target107605]
    exact ⟨move107605, price45419⟩
  · unfold CheckedAddress
    rw [target107606]
    exact ⟨move107606, price45419⟩
  · unfold CheckedAddress
    rw [target107607]
    exact ⟨move107607, price45394⟩
  · unfold CheckedAddress
    rw [target107608]
    exact ⟨move107608, price45394⟩
  · unfold CheckedAddress
    rw [target107609]
    exact ⟨move107609, price45406⟩
  · unfold CheckedAddress
    rw [target107610]
    exact ⟨move107610, price45402⟩

end Levine.RankThreeLowCharts.Chart1048
