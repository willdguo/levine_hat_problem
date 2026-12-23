import Levine.RankThreeLowCharts.Chart1349SharedShards.Input
import Levine.RankThreeLowCharts.Chart1349SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart1349SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart1349SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart1349SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart1349SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart1349SharedShards.Prices016
import Levine.RankThreeLowCharts.Chart1349SharedShards.Prices019
import Levine.RankThreeLowCharts.Chart1349SharedShards.Prices020

namespace Levine.RankThreeLowCharts.Chart1349
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move113858 : moveTest 113858 = true := by kernel_check_true
private theorem target113858 : target (flat 113858) = 49524 := of_decide_eq_true (by kernel_check_true)

private theorem move113859 : moveTest 113859 = true := by kernel_check_true
private theorem target113859 : target (flat 113859) = 49503 := of_decide_eq_true (by kernel_check_true)

private theorem move113860 : moveTest 113860 = true := by kernel_check_true
private theorem target113860 : target (flat 113860) = 49522 := of_decide_eq_true (by kernel_check_true)

private theorem move113861 : moveTest 113861 = true := by kernel_check_true
private theorem target113861 : target (flat 113861) = 49537 := of_decide_eq_true (by kernel_check_true)

private theorem move113862 : moveTest 113862 = true := by kernel_check_true
private theorem target113862 : target (flat 113862) = 49530 := of_decide_eq_true (by kernel_check_true)

private theorem move113863 : moveTest 113863 = true := by kernel_check_true
private theorem target113863 : target (flat 113863) = 49538 := of_decide_eq_true (by kernel_check_true)

private theorem move113864 : moveTest 113864 = true := by kernel_check_true
private theorem target113864 : target (flat 113864) = 49500 := of_decide_eq_true (by kernel_check_true)

private theorem move113865 : moveTest 113865 = true := by kernel_check_true
private theorem target113865 : target (flat 113865) = 49505 := of_decide_eq_true (by kernel_check_true)

theorem moves1 (a : ℕ) (lo : 113858 ≤ a) (hi : a < 113866) :
    CheckedAddress a := by
  have choice : a = 113858 ∨ a = 113859 ∨ a = 113860 ∨ a = 113861 ∨ a = 113862 ∨ a = 113863 ∨ a = 113864 ∨ a = 113865 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target113858]
    exact ⟨move113858, price49524⟩
  · unfold CheckedAddress
    rw [target113859]
    exact ⟨move113859, price49503⟩
  · unfold CheckedAddress
    rw [target113860]
    exact ⟨move113860, price49522⟩
  · unfold CheckedAddress
    rw [target113861]
    exact ⟨move113861, price49537⟩
  · unfold CheckedAddress
    rw [target113862]
    exact ⟨move113862, price49530⟩
  · unfold CheckedAddress
    rw [target113863]
    exact ⟨move113863, price49538⟩
  · unfold CheckedAddress
    rw [target113864]
    exact ⟨move113864, price49500⟩
  · unfold CheckedAddress
    rw [target113865]
    exact ⟨move113865, price49505⟩

end Levine.RankThreeLowCharts.Chart1349
