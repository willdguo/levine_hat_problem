import Levine.RankThreeLowCharts.Chart219SharedShards.Input
import Levine.RankThreeLowCharts.Chart219SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart219SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart219SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart219SharedShards.Prices010

namespace Levine.RankThreeLowCharts.Chart219
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move45665 : moveTest 45665 = true := by kernel_check_true
private theorem target45665 : target (flat 45665) = 16619 := of_decide_eq_true (by kernel_check_true)

private theorem move45666 : moveTest 45666 = true := by kernel_check_true
private theorem target45666 : target (flat 45666) = 16638 := of_decide_eq_true (by kernel_check_true)

private theorem move45667 : moveTest 45667 = true := by kernel_check_true
private theorem target45667 : target (flat 45667) = 16638 := of_decide_eq_true (by kernel_check_true)

private theorem move45668 : moveTest 45668 = true := by kernel_check_true
private theorem target45668 : target (flat 45668) = 16637 := of_decide_eq_true (by kernel_check_true)

private theorem move45669 : moveTest 45669 = true := by kernel_check_true
private theorem target45669 : target (flat 45669) = 16637 := of_decide_eq_true (by kernel_check_true)

private theorem move45670 : moveTest 45670 = true := by kernel_check_true
private theorem target45670 : target (flat 45670) = 16617 := of_decide_eq_true (by kernel_check_true)

private theorem move45671 : moveTest 45671 = true := by kernel_check_true
private theorem target45671 : target (flat 45671) = 16617 := of_decide_eq_true (by kernel_check_true)

private theorem move45672 : moveTest 45672 = true := by kernel_check_true
private theorem target45672 : target (flat 45672) = 16627 := of_decide_eq_true (by kernel_check_true)

theorem moves34 (a : ℕ) (lo : 45665 ≤ a) (hi : a < 45673) :
    CheckedAddress a := by
  have choice : a = 45665 ∨ a = 45666 ∨ a = 45667 ∨ a = 45668 ∨ a = 45669 ∨ a = 45670 ∨ a = 45671 ∨ a = 45672 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target45665]
    exact ⟨move45665, price16619⟩
  · unfold CheckedAddress
    rw [target45666]
    exact ⟨move45666, price16638⟩
  · unfold CheckedAddress
    rw [target45667]
    exact ⟨move45667, price16638⟩
  · unfold CheckedAddress
    rw [target45668]
    exact ⟨move45668, price16637⟩
  · unfold CheckedAddress
    rw [target45669]
    exact ⟨move45669, price16637⟩
  · unfold CheckedAddress
    rw [target45670]
    exact ⟨move45670, price16617⟩
  · unfold CheckedAddress
    rw [target45671]
    exact ⟨move45671, price16617⟩
  · unfold CheckedAddress
    rw [target45672]
    exact ⟨move45672, price16627⟩

end Levine.RankThreeLowCharts.Chart219
