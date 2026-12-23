import Levine.RankThreeLowCharts.Chart826SharedShards.Input
import Levine.RankThreeLowCharts.Chart826SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart826SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart826SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart826SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart826SharedShards.Prices012

namespace Levine.RankThreeLowCharts.Chart826
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move98466 : moveTest 98466 = true := by kernel_check_true
private theorem target98466 : target (flat 98466) = 41926 := of_decide_eq_true (by kernel_check_true)

private theorem move98467 : moveTest 98467 = true := by kernel_check_true
private theorem target98467 : target (flat 98467) = 41927 := of_decide_eq_true (by kernel_check_true)

private theorem move98468 : moveTest 98468 = true := by kernel_check_true
private theorem target98468 : target (flat 98468) = 41933 := of_decide_eq_true (by kernel_check_true)

private theorem move98469 : moveTest 98469 = true := by kernel_check_true
private theorem target98469 : target (flat 98469) = 41934 := of_decide_eq_true (by kernel_check_true)

private theorem move98470 : moveTest 98470 = true := by kernel_check_true
private theorem target98470 : target (flat 98470) = 41941 := of_decide_eq_true (by kernel_check_true)

private theorem move98471 : moveTest 98471 = true := by kernel_check_true
private theorem target98471 : target (flat 98471) = 41924 := of_decide_eq_true (by kernel_check_true)

private theorem move98472 : moveTest 98472 = true := by kernel_check_true
private theorem target98472 : target (flat 98472) = 41925 := of_decide_eq_true (by kernel_check_true)

private theorem move98473 : moveTest 98473 = true := by kernel_check_true
private theorem target98473 : target (flat 98473) = 41932 := of_decide_eq_true (by kernel_check_true)

theorem moves0 (a : ℕ) (lo : 98466 ≤ a) (hi : a < 98474) :
    CheckedAddress a := by
  have choice : a = 98466 ∨ a = 98467 ∨ a = 98468 ∨ a = 98469 ∨ a = 98470 ∨ a = 98471 ∨ a = 98472 ∨ a = 98473 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target98466]
    exact ⟨move98466, price41926⟩
  · unfold CheckedAddress
    rw [target98467]
    exact ⟨move98467, price41927⟩
  · unfold CheckedAddress
    rw [target98468]
    exact ⟨move98468, price41933⟩
  · unfold CheckedAddress
    rw [target98469]
    exact ⟨move98469, price41934⟩
  · unfold CheckedAddress
    rw [target98470]
    exact ⟨move98470, price41941⟩
  · unfold CheckedAddress
    rw [target98471]
    exact ⟨move98471, price41924⟩
  · unfold CheckedAddress
    rw [target98472]
    exact ⟨move98472, price41925⟩
  · unfold CheckedAddress
    rw [target98473]
    exact ⟨move98473, price41932⟩

end Levine.RankThreeLowCharts.Chart826
