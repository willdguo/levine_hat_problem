import Levine.RankThreeLowCharts.Chart155SharedShards.Input
import Levine.RankThreeLowCharts.Chart155SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart155SharedShards.Prices019
import Levine.RankThreeLowCharts.Chart155SharedShards.Prices020
import Levine.RankThreeLowCharts.Chart155SharedShards.Prices026

namespace Levine.RankThreeLowCharts.Chart155
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move39631 : moveTest 39631 = true := by kernel_check_true
private theorem target39631 : target (flat 39631) = 12508 := of_decide_eq_true (by kernel_check_true)

private theorem move39632 : moveTest 39632 = true := by kernel_check_true
private theorem target39632 : target (flat 39632) = 12491 := of_decide_eq_true (by kernel_check_true)

private theorem move39633 : moveTest 39633 = true := by kernel_check_true
private theorem target39633 : target (flat 39633) = 12509 := of_decide_eq_true (by kernel_check_true)

private theorem move39634 : moveTest 39634 = true := by kernel_check_true
private theorem target39634 : target (flat 39634) = 12507 := of_decide_eq_true (by kernel_check_true)

private theorem move39635 : moveTest 39635 = true := by kernel_check_true
private theorem target39635 : target (flat 39635) = 12508 := of_decide_eq_true (by kernel_check_true)

private theorem move39636 : moveTest 39636 = true := by kernel_check_true
private theorem target39636 : target (flat 39636) = 12491 := of_decide_eq_true (by kernel_check_true)

private theorem move39637 : moveTest 39637 = true := by kernel_check_true
private theorem target39637 : target (flat 39637) = 12509 := of_decide_eq_true (by kernel_check_true)

private theorem move39638 : moveTest 39638 = true := by kernel_check_true
private theorem target39638 : target (flat 39638) = 12522 := of_decide_eq_true (by kernel_check_true)

theorem moves7 (a : ℕ) (lo : 39631 ≤ a) (hi : a < 39639) :
    CheckedAddress a := by
  have choice : a = 39631 ∨ a = 39632 ∨ a = 39633 ∨ a = 39634 ∨ a = 39635 ∨ a = 39636 ∨ a = 39637 ∨ a = 39638 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target39631]
    exact ⟨move39631, price12508⟩
  · unfold CheckedAddress
    rw [target39632]
    exact ⟨move39632, price12491⟩
  · unfold CheckedAddress
    rw [target39633]
    exact ⟨move39633, price12509⟩
  · unfold CheckedAddress
    rw [target39634]
    exact ⟨move39634, price12507⟩
  · unfold CheckedAddress
    rw [target39635]
    exact ⟨move39635, price12508⟩
  · unfold CheckedAddress
    rw [target39636]
    exact ⟨move39636, price12491⟩
  · unfold CheckedAddress
    rw [target39637]
    exact ⟨move39637, price12509⟩
  · unfold CheckedAddress
    rw [target39638]
    exact ⟨move39638, price12522⟩

end Levine.RankThreeLowCharts.Chart155
