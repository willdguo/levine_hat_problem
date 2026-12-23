import Levine.RankThreeLowCharts.Chart826SharedShards.Input
import Levine.RankThreeLowCharts.Chart826SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart826SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart826SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart826SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart826SharedShards.Prices023

namespace Levine.RankThreeLowCharts.Chart826
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move98482 : moveTest 98482 = true := by kernel_check_true
private theorem target98482 : target (flat 98482) = 41925 := of_decide_eq_true (by kernel_check_true)

private theorem move98483 : moveTest 98483 = true := by kernel_check_true
private theorem target98483 : target (flat 98483) = 41932 := of_decide_eq_true (by kernel_check_true)

private theorem move98484 : moveTest 98484 = true := by kernel_check_true
private theorem target98484 : target (flat 98484) = 41939 := of_decide_eq_true (by kernel_check_true)

private theorem move98485 : moveTest 98485 = true := by kernel_check_true
private theorem target98485 : target (flat 98485) = 41940 := of_decide_eq_true (by kernel_check_true)

private theorem move98486 : moveTest 98486 = true := by kernel_check_true
private theorem target98486 : target (flat 98486) = 41963 := of_decide_eq_true (by kernel_check_true)

private theorem move98487 : moveTest 98487 = true := by kernel_check_true
private theorem target98487 : target (flat 98487) = 41962 := of_decide_eq_true (by kernel_check_true)

private theorem move98488 : moveTest 98488 = true := by kernel_check_true
private theorem target98488 : target (flat 98488) = 41963 := of_decide_eq_true (by kernel_check_true)

private theorem move98489 : moveTest 98489 = true := by kernel_check_true
private theorem target98489 : target (flat 98489) = 41962 := of_decide_eq_true (by kernel_check_true)

theorem moves2 (a : ℕ) (lo : 98482 ≤ a) (hi : a < 98490) :
    CheckedAddress a := by
  have choice : a = 98482 ∨ a = 98483 ∨ a = 98484 ∨ a = 98485 ∨ a = 98486 ∨ a = 98487 ∨ a = 98488 ∨ a = 98489 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target98482]
    exact ⟨move98482, price41925⟩
  · unfold CheckedAddress
    rw [target98483]
    exact ⟨move98483, price41932⟩
  · unfold CheckedAddress
    rw [target98484]
    exact ⟨move98484, price41939⟩
  · unfold CheckedAddress
    rw [target98485]
    exact ⟨move98485, price41940⟩
  · unfold CheckedAddress
    rw [target98486]
    exact ⟨move98486, price41963⟩
  · unfold CheckedAddress
    rw [target98487]
    exact ⟨move98487, price41962⟩
  · unfold CheckedAddress
    rw [target98488]
    exact ⟨move98488, price41963⟩
  · unfold CheckedAddress
    rw [target98489]
    exact ⟨move98489, price41962⟩

end Levine.RankThreeLowCharts.Chart826
