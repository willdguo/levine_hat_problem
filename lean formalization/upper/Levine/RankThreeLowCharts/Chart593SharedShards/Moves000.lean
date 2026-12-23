import Levine.RankThreeLowCharts.Chart593SharedShards.Input
import Levine.RankThreeLowCharts.Chart593SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart593SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart593SharedShards.Prices015
import Levine.RankThreeLowCharts.Chart593SharedShards.Prices016
import Levine.RankThreeLowCharts.Chart593SharedShards.Prices022

namespace Levine.RankThreeLowCharts.Chart593
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move86173 : moveTest 86173 = true := by kernel_check_true
private theorem target86173 : target (flat 86173) = 34835 := of_decide_eq_true (by kernel_check_true)

private theorem move86174 : moveTest 86174 = true := by kernel_check_true
private theorem target86174 : target (flat 86174) = 34859 := of_decide_eq_true (by kernel_check_true)

private theorem move86175 : moveTest 86175 = true := by kernel_check_true
private theorem target86175 : target (flat 86175) = 34860 := of_decide_eq_true (by kernel_check_true)

private theorem move86176 : moveTest 86176 = true := by kernel_check_true
private theorem target86176 : target (flat 86176) = 34836 := of_decide_eq_true (by kernel_check_true)

private theorem move86177 : moveTest 86177 = true := by kernel_check_true
private theorem target86177 : target (flat 86177) = 34833 := of_decide_eq_true (by kernel_check_true)

private theorem move86178 : moveTest 86178 = true := by kernel_check_true
private theorem target86178 : target (flat 86178) = 34872 := of_decide_eq_true (by kernel_check_true)

private theorem move86179 : moveTest 86179 = true := by kernel_check_true
private theorem target86179 : target (flat 86179) = 34858 := of_decide_eq_true (by kernel_check_true)

private theorem move86180 : moveTest 86180 = true := by kernel_check_true
private theorem target86180 : target (flat 86180) = 34834 := of_decide_eq_true (by kernel_check_true)

theorem moves0 (a : ℕ) (lo : 86173 ≤ a) (hi : a < 86181) :
    CheckedAddress a := by
  have choice : a = 86173 ∨ a = 86174 ∨ a = 86175 ∨ a = 86176 ∨ a = 86177 ∨ a = 86178 ∨ a = 86179 ∨ a = 86180 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target86173]
    exact ⟨move86173, price34835⟩
  · unfold CheckedAddress
    rw [target86174]
    exact ⟨move86174, price34859⟩
  · unfold CheckedAddress
    rw [target86175]
    exact ⟨move86175, price34860⟩
  · unfold CheckedAddress
    rw [target86176]
    exact ⟨move86176, price34836⟩
  · unfold CheckedAddress
    rw [target86177]
    exact ⟨move86177, price34833⟩
  · unfold CheckedAddress
    rw [target86178]
    exact ⟨move86178, price34872⟩
  · unfold CheckedAddress
    rw [target86179]
    exact ⟨move86179, price34858⟩
  · unfold CheckedAddress
    rw [target86180]
    exact ⟨move86180, price34834⟩

end Levine.RankThreeLowCharts.Chart593
