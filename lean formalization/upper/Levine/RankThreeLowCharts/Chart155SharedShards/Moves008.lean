import Levine.RankThreeLowCharts.Chart155SharedShards.Input
import Levine.RankThreeLowCharts.Chart155SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart155SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart155SharedShards.Prices026

namespace Levine.RankThreeLowCharts.Chart155
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move39639 : moveTest 39639 = true := by kernel_check_true
private theorem target39639 : target (flat 39639) = 12497 := of_decide_eq_true (by kernel_check_true)

private theorem move39640 : moveTest 39640 = true := by kernel_check_true
private theorem target39640 : target (flat 39640) = 12521 := of_decide_eq_true (by kernel_check_true)

private theorem move39641 : moveTest 39641 = true := by kernel_check_true
private theorem target39641 : target (flat 39641) = 12521 := of_decide_eq_true (by kernel_check_true)

private theorem move39642 : moveTest 39642 = true := by kernel_check_true
private theorem target39642 : target (flat 39642) = 12522 := of_decide_eq_true (by kernel_check_true)

private theorem move39643 : moveTest 39643 = true := by kernel_check_true
private theorem target39643 : target (flat 39643) = 12497 := of_decide_eq_true (by kernel_check_true)

private theorem move39644 : moveTest 39644 = true := by kernel_check_true
private theorem target39644 : target (flat 39644) = 12521 := of_decide_eq_true (by kernel_check_true)

private theorem move39645 : moveTest 39645 = true := by kernel_check_true
private theorem target39645 : target (flat 39645) = 12521 := of_decide_eq_true (by kernel_check_true)

private theorem move39646 : moveTest 39646 = true := by kernel_check_true
private theorem target39646 : target (flat 39646) = 12490 := of_decide_eq_true (by kernel_check_true)

theorem moves8 (a : ℕ) (lo : 39639 ≤ a) (hi : a < 39647) :
    CheckedAddress a := by
  have choice : a = 39639 ∨ a = 39640 ∨ a = 39641 ∨ a = 39642 ∨ a = 39643 ∨ a = 39644 ∨ a = 39645 ∨ a = 39646 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target39639]
    exact ⟨move39639, price12497⟩
  · unfold CheckedAddress
    rw [target39640]
    exact ⟨move39640, price12521⟩
  · unfold CheckedAddress
    rw [target39641]
    exact ⟨move39641, price12521⟩
  · unfold CheckedAddress
    rw [target39642]
    exact ⟨move39642, price12522⟩
  · unfold CheckedAddress
    rw [target39643]
    exact ⟨move39643, price12497⟩
  · unfold CheckedAddress
    rw [target39644]
    exact ⟨move39644, price12521⟩
  · unfold CheckedAddress
    rw [target39645]
    exact ⟨move39645, price12521⟩
  · unfold CheckedAddress
    rw [target39646]
    exact ⟨move39646, price12490⟩

end Levine.RankThreeLowCharts.Chart155
