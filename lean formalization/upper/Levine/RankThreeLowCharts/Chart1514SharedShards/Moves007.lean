import Levine.RankThreeLowCharts.Chart1514SharedShards.Input
import Levine.RankThreeLowCharts.Chart1514SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart1514SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart1514SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart1514SharedShards.Prices004

namespace Levine.RankThreeLowCharts.Chart1514
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move115651 : moveTest 115651 = true := by kernel_check_true
private theorem target115651 : target (flat 115651) = 50450 := of_decide_eq_true (by kernel_check_true)

private theorem move115652 : moveTest 115652 = true := by kernel_check_true
private theorem target115652 : target (flat 115652) = 50452 := of_decide_eq_true (by kernel_check_true)

private theorem move115653 : moveTest 115653 = true := by kernel_check_true
private theorem target115653 : target (flat 115653) = 50449 := of_decide_eq_true (by kernel_check_true)

private theorem move115654 : moveTest 115654 = true := by kernel_check_true
private theorem target115654 : target (flat 115654) = 50452 := of_decide_eq_true (by kernel_check_true)

private theorem move115655 : moveTest 115655 = true := by kernel_check_true
private theorem target115655 : target (flat 115655) = 50452 := of_decide_eq_true (by kernel_check_true)

private theorem move115656 : moveTest 115656 = true := by kernel_check_true
private theorem target115656 : target (flat 115656) = 50443 := of_decide_eq_true (by kernel_check_true)

private theorem move115657 : moveTest 115657 = true := by kernel_check_true
private theorem target115657 : target (flat 115657) = 50448 := of_decide_eq_true (by kernel_check_true)

private theorem move115658 : moveTest 115658 = true := by kernel_check_true
private theorem target115658 : target (flat 115658) = 50448 := of_decide_eq_true (by kernel_check_true)

theorem moves7 (a : ℕ) (lo : 115651 ≤ a) (hi : a < 115659) :
    CheckedAddress a := by
  have choice : a = 115651 ∨ a = 115652 ∨ a = 115653 ∨ a = 115654 ∨ a = 115655 ∨ a = 115656 ∨ a = 115657 ∨ a = 115658 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target115651]
    exact ⟨move115651, price50450⟩
  · unfold CheckedAddress
    rw [target115652]
    exact ⟨move115652, price50452⟩
  · unfold CheckedAddress
    rw [target115653]
    exact ⟨move115653, price50449⟩
  · unfold CheckedAddress
    rw [target115654]
    exact ⟨move115654, price50452⟩
  · unfold CheckedAddress
    rw [target115655]
    exact ⟨move115655, price50452⟩
  · unfold CheckedAddress
    rw [target115656]
    exact ⟨move115656, price50443⟩
  · unfold CheckedAddress
    rw [target115657]
    exact ⟨move115657, price50448⟩
  · unfold CheckedAddress
    rw [target115658]
    exact ⟨move115658, price50448⟩

end Levine.RankThreeLowCharts.Chart1514
