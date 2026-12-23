import Levine.RankThreeLowCharts.Chart826SharedShards.Input
import Levine.RankThreeLowCharts.Chart826SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart826SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart826SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart826SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart826SharedShards.Prices015

namespace Levine.RankThreeLowCharts.Chart826
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move98554 : moveTest 98554 = true := by kernel_check_true
private theorem target98554 : target (flat 98554) = 41929 := of_decide_eq_true (by kernel_check_true)

private theorem move98555 : moveTest 98555 = true := by kernel_check_true
private theorem target98555 : target (flat 98555) = 41944 := of_decide_eq_true (by kernel_check_true)

private theorem move98556 : moveTest 98556 = true := by kernel_check_true
private theorem target98556 : target (flat 98556) = 41936 := of_decide_eq_true (by kernel_check_true)

private theorem move98557 : moveTest 98557 = true := by kernel_check_true
private theorem target98557 : target (flat 98557) = 41942 := of_decide_eq_true (by kernel_check_true)

private theorem move98558 : moveTest 98558 = true := by kernel_check_true
private theorem target98558 : target (flat 98558) = 41945 := of_decide_eq_true (by kernel_check_true)

private theorem move98559 : moveTest 98559 = true := by kernel_check_true
private theorem target98559 : target (flat 98559) = 41943 := of_decide_eq_true (by kernel_check_true)

private theorem move98560 : moveTest 98560 = true := by kernel_check_true
private theorem target98560 : target (flat 98560) = 41937 := of_decide_eq_true (by kernel_check_true)

private theorem move98561 : moveTest 98561 = true := by kernel_check_true
private theorem target98561 : target (flat 98561) = 41946 := of_decide_eq_true (by kernel_check_true)

theorem moves11 (a : ℕ) (lo : 98554 ≤ a) (hi : a < 98562) :
    CheckedAddress a := by
  have choice : a = 98554 ∨ a = 98555 ∨ a = 98556 ∨ a = 98557 ∨ a = 98558 ∨ a = 98559 ∨ a = 98560 ∨ a = 98561 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target98554]
    exact ⟨move98554, price41929⟩
  · unfold CheckedAddress
    rw [target98555]
    exact ⟨move98555, price41944⟩
  · unfold CheckedAddress
    rw [target98556]
    exact ⟨move98556, price41936⟩
  · unfold CheckedAddress
    rw [target98557]
    exact ⟨move98557, price41942⟩
  · unfold CheckedAddress
    rw [target98558]
    exact ⟨move98558, price41945⟩
  · unfold CheckedAddress
    rw [target98559]
    exact ⟨move98559, price41943⟩
  · unfold CheckedAddress
    rw [target98560]
    exact ⟨move98560, price41937⟩
  · unfold CheckedAddress
    rw [target98561]
    exact ⟨move98561, price41946⟩

end Levine.RankThreeLowCharts.Chart826
