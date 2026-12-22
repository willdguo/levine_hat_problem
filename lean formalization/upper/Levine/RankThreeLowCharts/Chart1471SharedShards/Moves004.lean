import Levine.RankThreeLowCharts.Chart1471SharedShards.Input
import Levine.RankThreeLowCharts.Chart1471SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart1471SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart1471SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart1471SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart1471SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart1471SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart1471SharedShards.Prices013

namespace Levine.RankThreeLowCharts.Chart1471
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move114651 : moveTest 114651 = true := by kernel_check_true
private theorem target114651 : target (flat 114651) = 50102 := of_decide_eq_true (by kernel_check_true)

private theorem move114652 : moveTest 114652 = true := by kernel_check_true
private theorem target114652 : target (flat 114652) = 50100 := of_decide_eq_true (by kernel_check_true)

private theorem move114653 : moveTest 114653 = true := by kernel_check_true
private theorem target114653 : target (flat 114653) = 50108 := of_decide_eq_true (by kernel_check_true)

private theorem move114654 : moveTest 114654 = true := by kernel_check_true
private theorem target114654 : target (flat 114654) = 50104 := of_decide_eq_true (by kernel_check_true)

private theorem move114655 : moveTest 114655 = true := by kernel_check_true
private theorem target114655 : target (flat 114655) = 50109 := of_decide_eq_true (by kernel_check_true)

private theorem move114656 : moveTest 114656 = true := by kernel_check_true
private theorem target114656 : target (flat 114656) = 50106 := of_decide_eq_true (by kernel_check_true)

private theorem move114657 : moveTest 114657 = true := by kernel_check_true
private theorem target114657 : target (flat 114657) = 50119 := of_decide_eq_true (by kernel_check_true)

private theorem move114658 : moveTest 114658 = true := by kernel_check_true
private theorem target114658 : target (flat 114658) = 50121 := of_decide_eq_true (by kernel_check_true)


theorem moves4 (a : ℕ) (lo : 114651 ≤ a) (hi : a < 114659) :
    CheckedAddress a := by
  have choice : a = 114651 ∨ a = 114652 ∨ a = 114653 ∨ a = 114654 ∨ a = 114655 ∨ a = 114656 ∨ a = 114657 ∨ a = 114658 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target114651]
    exact ⟨move114651, price50102⟩
  · unfold CheckedAddress
    rw [target114652]
    exact ⟨move114652, price50100⟩
  · unfold CheckedAddress
    rw [target114653]
    exact ⟨move114653, price50108⟩
  · unfold CheckedAddress
    rw [target114654]
    exact ⟨move114654, price50104⟩
  · unfold CheckedAddress
    rw [target114655]
    exact ⟨move114655, price50109⟩
  · unfold CheckedAddress
    rw [target114656]
    exact ⟨move114656, price50106⟩
  · unfold CheckedAddress
    rw [target114657]
    exact ⟨move114657, price50119⟩
  · unfold CheckedAddress
    rw [target114658]
    exact ⟨move114658, price50121⟩

end Levine.RankThreeLowCharts.Chart1471
