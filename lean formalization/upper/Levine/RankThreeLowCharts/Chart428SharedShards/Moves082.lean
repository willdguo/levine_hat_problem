import Levine.RankThreeLowCharts.Chart428SharedShards.Input
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices015

namespace Levine.RankThreeLowCharts.Chart428
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move68651 : moveTest 68651 = true := by kernel_check_true
private theorem target68651 : target (flat 68651) = 24084 := of_decide_eq_true (by kernel_check_true)

private theorem move68652 : moveTest 68652 = true := by kernel_check_true
private theorem target68652 : target (flat 68652) = 24095 := of_decide_eq_true (by kernel_check_true)

private theorem move68653 : moveTest 68653 = true := by kernel_check_true
private theorem target68653 : target (flat 68653) = 24095 := of_decide_eq_true (by kernel_check_true)

private theorem move68654 : moveTest 68654 = true := by kernel_check_true
private theorem target68654 : target (flat 68654) = 24086 := of_decide_eq_true (by kernel_check_true)

private theorem move68655 : moveTest 68655 = true := by kernel_check_true
private theorem target68655 : target (flat 68655) = 24108 := of_decide_eq_true (by kernel_check_true)

private theorem move68656 : moveTest 68656 = true := by kernel_check_true
private theorem target68656 : target (flat 68656) = 24108 := of_decide_eq_true (by kernel_check_true)

private theorem move68657 : moveTest 68657 = true := by kernel_check_true
private theorem target68657 : target (flat 68657) = 24107 := of_decide_eq_true (by kernel_check_true)

private theorem move68658 : moveTest 68658 = true := by kernel_check_true
private theorem target68658 : target (flat 68658) = 24107 := of_decide_eq_true (by kernel_check_true)

theorem moves82 (a : ℕ) (lo : 68651 ≤ a) (hi : a < 68659) :
    CheckedAddress a := by
  have choice : a = 68651 ∨ a = 68652 ∨ a = 68653 ∨ a = 68654 ∨ a = 68655 ∨ a = 68656 ∨ a = 68657 ∨ a = 68658 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target68651]
    exact ⟨move68651, price24084⟩
  · unfold CheckedAddress
    rw [target68652]
    exact ⟨move68652, price24095⟩
  · unfold CheckedAddress
    rw [target68653]
    exact ⟨move68653, price24095⟩
  · unfold CheckedAddress
    rw [target68654]
    exact ⟨move68654, price24086⟩
  · unfold CheckedAddress
    rw [target68655]
    exact ⟨move68655, price24108⟩
  · unfold CheckedAddress
    rw [target68656]
    exact ⟨move68656, price24108⟩
  · unfold CheckedAddress
    rw [target68657]
    exact ⟨move68657, price24107⟩
  · unfold CheckedAddress
    rw [target68658]
    exact ⟨move68658, price24107⟩

end Levine.RankThreeLowCharts.Chart428
