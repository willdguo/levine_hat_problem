import Levine.RankThreeLowCharts.Chart613SharedShards.Input
import Levine.RankThreeLowCharts.Chart613SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart613SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart613SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart613SharedShards.Prices016
import Levine.RankThreeLowCharts.Chart613SharedShards.Prices017
import Levine.RankThreeLowCharts.Chart613SharedShards.Prices019
import Levine.RankThreeLowCharts.Chart613SharedShards.Prices020

namespace Levine.RankThreeLowCharts.Chart613
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move86450 : moveTest 86450 = true := by kernel_check_true
private theorem target86450 : target (flat 86450) = 35080 := of_decide_eq_true (by kernel_check_true)

private theorem move86451 : moveTest 86451 = true := by kernel_check_true
private theorem target86451 : target (flat 86451) = 35075 := of_decide_eq_true (by kernel_check_true)

private theorem move86452 : moveTest 86452 = true := by kernel_check_true
private theorem target86452 : target (flat 86452) = 35046 := of_decide_eq_true (by kernel_check_true)

private theorem move86453 : moveTest 86453 = true := by kernel_check_true
private theorem target86453 : target (flat 86453) = 35048 := of_decide_eq_true (by kernel_check_true)

private theorem move86454 : moveTest 86454 = true := by kernel_check_true
private theorem target86454 : target (flat 86454) = 35072 := of_decide_eq_true (by kernel_check_true)

private theorem move86455 : moveTest 86455 = true := by kernel_check_true
private theorem target86455 : target (flat 86455) = 35054 := of_decide_eq_true (by kernel_check_true)

private theorem move86456 : moveTest 86456 = true := by kernel_check_true
private theorem target86456 : target (flat 86456) = 35079 := of_decide_eq_true (by kernel_check_true)

private theorem move86457 : moveTest 86457 = true := by kernel_check_true
private theorem target86457 : target (flat 86457) = 35078 := of_decide_eq_true (by kernel_check_true)

theorem moves8 (a : ℕ) (lo : 86450 ≤ a) (hi : a < 86458) :
    CheckedAddress a := by
  have choice : a = 86450 ∨ a = 86451 ∨ a = 86452 ∨ a = 86453 ∨ a = 86454 ∨ a = 86455 ∨ a = 86456 ∨ a = 86457 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target86450]
    exact ⟨move86450, price35080⟩
  · unfold CheckedAddress
    rw [target86451]
    exact ⟨move86451, price35075⟩
  · unfold CheckedAddress
    rw [target86452]
    exact ⟨move86452, price35046⟩
  · unfold CheckedAddress
    rw [target86453]
    exact ⟨move86453, price35048⟩
  · unfold CheckedAddress
    rw [target86454]
    exact ⟨move86454, price35072⟩
  · unfold CheckedAddress
    rw [target86455]
    exact ⟨move86455, price35054⟩
  · unfold CheckedAddress
    rw [target86456]
    exact ⟨move86456, price35079⟩
  · unfold CheckedAddress
    rw [target86457]
    exact ⟨move86457, price35078⟩

end Levine.RankThreeLowCharts.Chart613
