import Levine.RankThreeLowCharts.Chart155SharedShards.Input
import Levine.RankThreeLowCharts.Chart155SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart155SharedShards.Prices016
import Levine.RankThreeLowCharts.Chart155SharedShards.Prices017

namespace Levine.RankThreeLowCharts.Chart155
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move39663 : moveTest 39663 = true := by kernel_check_true
private theorem target39663 : target (flat 39663) = 12480 := of_decide_eq_true (by kernel_check_true)

private theorem move39664 : moveTest 39664 = true := by kernel_check_true
private theorem target39664 : target (flat 39664) = 12502 := of_decide_eq_true (by kernel_check_true)

private theorem move39665 : moveTest 39665 = true := by kernel_check_true
private theorem target39665 : target (flat 39665) = 12502 := of_decide_eq_true (by kernel_check_true)

private theorem move39666 : moveTest 39666 = true := by kernel_check_true
private theorem target39666 : target (flat 39666) = 12503 := of_decide_eq_true (by kernel_check_true)

private theorem move39667 : moveTest 39667 = true := by kernel_check_true
private theorem target39667 : target (flat 39667) = 12480 := of_decide_eq_true (by kernel_check_true)

private theorem move39668 : moveTest 39668 = true := by kernel_check_true
private theorem target39668 : target (flat 39668) = 12502 := of_decide_eq_true (by kernel_check_true)

private theorem move39669 : moveTest 39669 = true := by kernel_check_true
private theorem target39669 : target (flat 39669) = 12502 := of_decide_eq_true (by kernel_check_true)

private theorem move39670 : moveTest 39670 = true := by kernel_check_true
private theorem target39670 : target (flat 39670) = 12503 := of_decide_eq_true (by kernel_check_true)

theorem moves11 (a : ℕ) (lo : 39663 ≤ a) (hi : a < 39671) :
    CheckedAddress a := by
  have choice : a = 39663 ∨ a = 39664 ∨ a = 39665 ∨ a = 39666 ∨ a = 39667 ∨ a = 39668 ∨ a = 39669 ∨ a = 39670 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target39663]
    exact ⟨move39663, price12480⟩
  · unfold CheckedAddress
    rw [target39664]
    exact ⟨move39664, price12502⟩
  · unfold CheckedAddress
    rw [target39665]
    exact ⟨move39665, price12502⟩
  · unfold CheckedAddress
    rw [target39666]
    exact ⟨move39666, price12503⟩
  · unfold CheckedAddress
    rw [target39667]
    exact ⟨move39667, price12480⟩
  · unfold CheckedAddress
    rw [target39668]
    exact ⟨move39668, price12502⟩
  · unfold CheckedAddress
    rw [target39669]
    exact ⟨move39669, price12502⟩
  · unfold CheckedAddress
    rw [target39670]
    exact ⟨move39670, price12503⟩

end Levine.RankThreeLowCharts.Chart155
