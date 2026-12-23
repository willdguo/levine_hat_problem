import Levine.RankThreeLowCharts.Chart286SharedShards.Input
import Levine.RankThreeLowCharts.Chart286SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart286SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart286SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart286SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart286SharedShards.Prices007

namespace Levine.RankThreeLowCharts.Chart286
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move57649 : moveTest 57649 = true := by kernel_check_true
private theorem target57649 : target (flat 57649) = 19073 := of_decide_eq_true (by kernel_check_true)

private theorem move57650 : moveTest 57650 = true := by kernel_check_true
private theorem target57650 : target (flat 57650) = 19073 := of_decide_eq_true (by kernel_check_true)

private theorem move57651 : moveTest 57651 = true := by kernel_check_true
private theorem target57651 : target (flat 57651) = 19075 := of_decide_eq_true (by kernel_check_true)

private theorem move57652 : moveTest 57652 = true := by kernel_check_true
private theorem target57652 : target (flat 57652) = 19075 := of_decide_eq_true (by kernel_check_true)

private theorem move57653 : moveTest 57653 = true := by kernel_check_true
private theorem target57653 : target (flat 57653) = 19053 := of_decide_eq_true (by kernel_check_true)

private theorem move57654 : moveTest 57654 = true := by kernel_check_true
private theorem target57654 : target (flat 57654) = 19053 := of_decide_eq_true (by kernel_check_true)

private theorem move57655 : moveTest 57655 = true := by kernel_check_true
private theorem target57655 : target (flat 57655) = 19069 := of_decide_eq_true (by kernel_check_true)

private theorem move57656 : moveTest 57656 = true := by kernel_check_true
private theorem target57656 : target (flat 57656) = 19069 := of_decide_eq_true (by kernel_check_true)

private theorem move57657 : moveTest 57657 = true := by kernel_check_true
private theorem target57657 : target (flat 57657) = 19067 := of_decide_eq_true (by kernel_check_true)

private theorem move57658 : moveTest 57658 = true := by kernel_check_true
private theorem target57658 : target (flat 57658) = 19051 := of_decide_eq_true (by kernel_check_true)

private theorem move57659 : moveTest 57659 = true := by kernel_check_true
private theorem target57659 : target (flat 57659) = 19061 := of_decide_eq_true (by kernel_check_true)

private theorem move57660 : moveTest 57660 = true := by kernel_check_true
private theorem target57660 : target (flat 57660) = 19067 := of_decide_eq_true (by kernel_check_true)

private theorem move57661 : moveTest 57661 = true := by kernel_check_true
private theorem target57661 : target (flat 57661) = 19051 := of_decide_eq_true (by kernel_check_true)

private theorem move57662 : moveTest 57662 = true := by kernel_check_true
private theorem target57662 : target (flat 57662) = 19061 := of_decide_eq_true (by kernel_check_true)

private theorem move57663 : moveTest 57663 = true := by kernel_check_true
private theorem target57663 : target (flat 57663) = 19067 := of_decide_eq_true (by kernel_check_true)

private theorem move57664 : moveTest 57664 = true := by kernel_check_true
private theorem target57664 : target (flat 57664) = 19067 := of_decide_eq_true (by kernel_check_true)

theorem moves11 (a : ℕ) (lo : 57649 ≤ a) (hi : a < 57665) :
    CheckedAddress a := by
  have choice : a = 57649 ∨ a = 57650 ∨ a = 57651 ∨ a = 57652 ∨ a = 57653 ∨ a = 57654 ∨ a = 57655 ∨ a = 57656 ∨ a = 57657 ∨ a = 57658 ∨ a = 57659 ∨ a = 57660 ∨ a = 57661 ∨ a = 57662 ∨ a = 57663 ∨ a = 57664 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target57649]
    exact ⟨move57649, price19073⟩
  · unfold CheckedAddress
    rw [target57650]
    exact ⟨move57650, price19073⟩
  · unfold CheckedAddress
    rw [target57651]
    exact ⟨move57651, price19075⟩
  · unfold CheckedAddress
    rw [target57652]
    exact ⟨move57652, price19075⟩
  · unfold CheckedAddress
    rw [target57653]
    exact ⟨move57653, price19053⟩
  · unfold CheckedAddress
    rw [target57654]
    exact ⟨move57654, price19053⟩
  · unfold CheckedAddress
    rw [target57655]
    exact ⟨move57655, price19069⟩
  · unfold CheckedAddress
    rw [target57656]
    exact ⟨move57656, price19069⟩
  · unfold CheckedAddress
    rw [target57657]
    exact ⟨move57657, price19067⟩
  · unfold CheckedAddress
    rw [target57658]
    exact ⟨move57658, price19051⟩
  · unfold CheckedAddress
    rw [target57659]
    exact ⟨move57659, price19061⟩
  · unfold CheckedAddress
    rw [target57660]
    exact ⟨move57660, price19067⟩
  · unfold CheckedAddress
    rw [target57661]
    exact ⟨move57661, price19051⟩
  · unfold CheckedAddress
    rw [target57662]
    exact ⟨move57662, price19061⟩
  · unfold CheckedAddress
    rw [target57663]
    exact ⟨move57663, price19067⟩
  · unfold CheckedAddress
    rw [target57664]
    exact ⟨move57664, price19067⟩

end Levine.RankThreeLowCharts.Chart286
