import Levine.RankThreeLowCharts.Chart239SharedShards.Input
import Levine.RankThreeLowCharts.Chart239SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart239SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart239SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart239SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart239SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart239SharedShards.Prices010

namespace Levine.RankThreeLowCharts.Chart239
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move48664 : moveTest 48664 = true := by kernel_check_true
private theorem target48664 : target (flat 48664) = 16941 := of_decide_eq_true (by kernel_check_true)

private theorem move48665 : moveTest 48665 = true := by kernel_check_true
private theorem target48665 : target (flat 48665) = 16985 := of_decide_eq_true (by kernel_check_true)

private theorem move48666 : moveTest 48666 = true := by kernel_check_true
private theorem target48666 : target (flat 48666) = 16948 := of_decide_eq_true (by kernel_check_true)

private theorem move48667 : moveTest 48667 = true := by kernel_check_true
private theorem target48667 : target (flat 48667) = 16985 := of_decide_eq_true (by kernel_check_true)

private theorem move48668 : moveTest 48668 = true := by kernel_check_true
private theorem target48668 : target (flat 48668) = 16955 := of_decide_eq_true (by kernel_check_true)

private theorem move48669 : moveTest 48669 = true := by kernel_check_true
private theorem target48669 : target (flat 48669) = 16975 := of_decide_eq_true (by kernel_check_true)

private theorem move48670 : moveTest 48670 = true := by kernel_check_true
private theorem target48670 : target (flat 48670) = 16995 := of_decide_eq_true (by kernel_check_true)

private theorem move48671 : moveTest 48671 = true := by kernel_check_true
private theorem target48671 : target (flat 48671) = 16995 := of_decide_eq_true (by kernel_check_true)

private theorem move48672 : moveTest 48672 = true := by kernel_check_true
private theorem target48672 : target (flat 48672) = 16955 := of_decide_eq_true (by kernel_check_true)

private theorem move48673 : moveTest 48673 = true := by kernel_check_true
private theorem target48673 : target (flat 48673) = 16975 := of_decide_eq_true (by kernel_check_true)

private theorem move48674 : moveTest 48674 = true := by kernel_check_true
private theorem target48674 : target (flat 48674) = 16985 := of_decide_eq_true (by kernel_check_true)

private theorem move48675 : moveTest 48675 = true := by kernel_check_true
private theorem target48675 : target (flat 48675) = 16948 := of_decide_eq_true (by kernel_check_true)

private theorem move48676 : moveTest 48676 = true := by kernel_check_true
private theorem target48676 : target (flat 48676) = 16985 := of_decide_eq_true (by kernel_check_true)

private theorem move48677 : moveTest 48677 = true := by kernel_check_true
private theorem target48677 : target (flat 48677) = 16995 := of_decide_eq_true (by kernel_check_true)

private theorem move48678 : moveTest 48678 = true := by kernel_check_true
private theorem target48678 : target (flat 48678) = 16955 := of_decide_eq_true (by kernel_check_true)

private theorem move48679 : moveTest 48679 = true := by kernel_check_true
private theorem target48679 : target (flat 48679) = 16975 := of_decide_eq_true (by kernel_check_true)

theorem moves17 (a : ℕ) (lo : 48664 ≤ a) (hi : a < 48680) :
    CheckedAddress a := by
  have choice : a = 48664 ∨ a = 48665 ∨ a = 48666 ∨ a = 48667 ∨ a = 48668 ∨ a = 48669 ∨ a = 48670 ∨ a = 48671 ∨ a = 48672 ∨ a = 48673 ∨ a = 48674 ∨ a = 48675 ∨ a = 48676 ∨ a = 48677 ∨ a = 48678 ∨ a = 48679 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target48664]
    exact ⟨move48664, price16941⟩
  · unfold CheckedAddress
    rw [target48665]
    exact ⟨move48665, price16985⟩
  · unfold CheckedAddress
    rw [target48666]
    exact ⟨move48666, price16948⟩
  · unfold CheckedAddress
    rw [target48667]
    exact ⟨move48667, price16985⟩
  · unfold CheckedAddress
    rw [target48668]
    exact ⟨move48668, price16955⟩
  · unfold CheckedAddress
    rw [target48669]
    exact ⟨move48669, price16975⟩
  · unfold CheckedAddress
    rw [target48670]
    exact ⟨move48670, price16995⟩
  · unfold CheckedAddress
    rw [target48671]
    exact ⟨move48671, price16995⟩
  · unfold CheckedAddress
    rw [target48672]
    exact ⟨move48672, price16955⟩
  · unfold CheckedAddress
    rw [target48673]
    exact ⟨move48673, price16975⟩
  · unfold CheckedAddress
    rw [target48674]
    exact ⟨move48674, price16985⟩
  · unfold CheckedAddress
    rw [target48675]
    exact ⟨move48675, price16948⟩
  · unfold CheckedAddress
    rw [target48676]
    exact ⟨move48676, price16985⟩
  · unfold CheckedAddress
    rw [target48677]
    exact ⟨move48677, price16995⟩
  · unfold CheckedAddress
    rw [target48678]
    exact ⟨move48678, price16955⟩
  · unfold CheckedAddress
    rw [target48679]
    exact ⟨move48679, price16975⟩

end Levine.RankThreeLowCharts.Chart239
