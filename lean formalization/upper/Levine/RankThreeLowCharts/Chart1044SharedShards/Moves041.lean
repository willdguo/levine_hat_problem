import Levine.RankThreeLowCharts.Chart1044SharedShards.Input
import Levine.RankThreeLowCharts.Chart1044SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart1044SharedShards.Prices002

namespace Levine.RankThreeLowCharts.Chart1044
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move107579 : moveTest 107579 = true := by kernel_check_true
private theorem target107579 : target (flat 107579) = 45384 := of_decide_eq_true (by kernel_check_true)

private theorem move107580 : moveTest 107580 = true := by kernel_check_true
private theorem target107580 : target (flat 107580) = 45384 := of_decide_eq_true (by kernel_check_true)

private theorem move107581 : moveTest 107581 = true := by kernel_check_true
private theorem target107581 : target (flat 107581) = 45380 := of_decide_eq_true (by kernel_check_true)

private theorem move107582 : moveTest 107582 = true := by kernel_check_true
private theorem target107582 : target (flat 107582) = 45384 := of_decide_eq_true (by kernel_check_true)

private theorem move107583 : moveTest 107583 = true := by kernel_check_true
private theorem target107583 : target (flat 107583) = 45384 := of_decide_eq_true (by kernel_check_true)

private theorem move107584 : moveTest 107584 = true := by kernel_check_true
private theorem target107584 : target (flat 107584) = 45380 := of_decide_eq_true (by kernel_check_true)

private theorem move107585 : moveTest 107585 = true := by kernel_check_true
private theorem target107585 : target (flat 107585) = 45384 := of_decide_eq_true (by kernel_check_true)

private theorem move107586 : moveTest 107586 = true := by kernel_check_true
private theorem target107586 : target (flat 107586) = 45384 := of_decide_eq_true (by kernel_check_true)

theorem moves41 (a : ℕ) (lo : 107579 ≤ a) (hi : a < 107587) :
    CheckedAddress a := by
  have choice : a = 107579 ∨ a = 107580 ∨ a = 107581 ∨ a = 107582 ∨ a = 107583 ∨ a = 107584 ∨ a = 107585 ∨ a = 107586 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target107579]
    exact ⟨move107579, price45384⟩
  · unfold CheckedAddress
    rw [target107580]
    exact ⟨move107580, price45384⟩
  · unfold CheckedAddress
    rw [target107581]
    exact ⟨move107581, price45380⟩
  · unfold CheckedAddress
    rw [target107582]
    exact ⟨move107582, price45384⟩
  · unfold CheckedAddress
    rw [target107583]
    exact ⟨move107583, price45384⟩
  · unfold CheckedAddress
    rw [target107584]
    exact ⟨move107584, price45380⟩
  · unfold CheckedAddress
    rw [target107585]
    exact ⟨move107585, price45384⟩
  · unfold CheckedAddress
    rw [target107586]
    exact ⟨move107586, price45384⟩

end Levine.RankThreeLowCharts.Chart1044
