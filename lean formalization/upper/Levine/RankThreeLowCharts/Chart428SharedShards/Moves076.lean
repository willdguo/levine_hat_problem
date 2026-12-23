import Levine.RankThreeLowCharts.Chart428SharedShards.Input
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices015

namespace Levine.RankThreeLowCharts.Chart428
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move68603 : moveTest 68603 = true := by kernel_check_true
private theorem target68603 : target (flat 68603) = 24095 := of_decide_eq_true (by kernel_check_true)

private theorem move68604 : moveTest 68604 = true := by kernel_check_true
private theorem target68604 : target (flat 68604) = 24086 := of_decide_eq_true (by kernel_check_true)

private theorem move68605 : moveTest 68605 = true := by kernel_check_true
private theorem target68605 : target (flat 68605) = 24109 := of_decide_eq_true (by kernel_check_true)

private theorem move68606 : moveTest 68606 = true := by kernel_check_true
private theorem target68606 : target (flat 68606) = 24109 := of_decide_eq_true (by kernel_check_true)

private theorem move68607 : moveTest 68607 = true := by kernel_check_true
private theorem target68607 : target (flat 68607) = 24088 := of_decide_eq_true (by kernel_check_true)

private theorem move68608 : moveTest 68608 = true := by kernel_check_true
private theorem target68608 : target (flat 68608) = 24088 := of_decide_eq_true (by kernel_check_true)

private theorem move68609 : moveTest 68609 = true := by kernel_check_true
private theorem target68609 : target (flat 68609) = 24093 := of_decide_eq_true (by kernel_check_true)

private theorem move68610 : moveTest 68610 = true := by kernel_check_true
private theorem target68610 : target (flat 68610) = 24083 := of_decide_eq_true (by kernel_check_true)

theorem moves76 (a : ℕ) (lo : 68603 ≤ a) (hi : a < 68611) :
    CheckedAddress a := by
  have choice : a = 68603 ∨ a = 68604 ∨ a = 68605 ∨ a = 68606 ∨ a = 68607 ∨ a = 68608 ∨ a = 68609 ∨ a = 68610 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target68603]
    exact ⟨move68603, price24095⟩
  · unfold CheckedAddress
    rw [target68604]
    exact ⟨move68604, price24086⟩
  · unfold CheckedAddress
    rw [target68605]
    exact ⟨move68605, price24109⟩
  · unfold CheckedAddress
    rw [target68606]
    exact ⟨move68606, price24109⟩
  · unfold CheckedAddress
    rw [target68607]
    exact ⟨move68607, price24088⟩
  · unfold CheckedAddress
    rw [target68608]
    exact ⟨move68608, price24088⟩
  · unfold CheckedAddress
    rw [target68609]
    exact ⟨move68609, price24093⟩
  · unfold CheckedAddress
    rw [target68610]
    exact ⟨move68610, price24083⟩

end Levine.RankThreeLowCharts.Chart428
