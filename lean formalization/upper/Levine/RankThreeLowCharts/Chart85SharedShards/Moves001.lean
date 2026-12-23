import Levine.RankThreeLowCharts.Chart85SharedShards.Input
import Levine.RankThreeLowCharts.Chart85SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart85SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart85SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart85SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart85SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart85SharedShards.Prices015
import Levine.RankThreeLowCharts.Chart85SharedShards.Prices017
import Levine.RankThreeLowCharts.Chart85SharedShards.Prices018

namespace Levine.RankThreeLowCharts.Chart85
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move30855 : moveTest 30855 = true := by kernel_check_true
private theorem target30855 : target (flat 30855) = 9336 := of_decide_eq_true (by kernel_check_true)

private theorem move30856 : moveTest 30856 = true := by kernel_check_true
private theorem target30856 : target (flat 30856) = 9327 := of_decide_eq_true (by kernel_check_true)

private theorem move30857 : moveTest 30857 = true := by kernel_check_true
private theorem target30857 : target (flat 30857) = 9332 := of_decide_eq_true (by kernel_check_true)

private theorem move30858 : moveTest 30858 = true := by kernel_check_true
private theorem target30858 : target (flat 30858) = 9325 := of_decide_eq_true (by kernel_check_true)

private theorem move30859 : moveTest 30859 = true := by kernel_check_true
private theorem target30859 : target (flat 30859) = 9318 := of_decide_eq_true (by kernel_check_true)

private theorem move30860 : moveTest 30860 = true := by kernel_check_true
private theorem target30860 : target (flat 30860) = 9309 := of_decide_eq_true (by kernel_check_true)

private theorem move30861 : moveTest 30861 = true := by kernel_check_true
private theorem target30861 : target (flat 30861) = 9338 := of_decide_eq_true (by kernel_check_true)

private theorem move30862 : moveTest 30862 = true := by kernel_check_true
private theorem target30862 : target (flat 30862) = 9329 := of_decide_eq_true (by kernel_check_true)

theorem moves1 (a : ℕ) (lo : 30855 ≤ a) (hi : a < 30863) :
    CheckedAddress a := by
  have choice : a = 30855 ∨ a = 30856 ∨ a = 30857 ∨ a = 30858 ∨ a = 30859 ∨ a = 30860 ∨ a = 30861 ∨ a = 30862 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target30855]
    exact ⟨move30855, price9336⟩
  · unfold CheckedAddress
    rw [target30856]
    exact ⟨move30856, price9327⟩
  · unfold CheckedAddress
    rw [target30857]
    exact ⟨move30857, price9332⟩
  · unfold CheckedAddress
    rw [target30858]
    exact ⟨move30858, price9325⟩
  · unfold CheckedAddress
    rw [target30859]
    exact ⟨move30859, price9318⟩
  · unfold CheckedAddress
    rw [target30860]
    exact ⟨move30860, price9309⟩
  · unfold CheckedAddress
    rw [target30861]
    exact ⟨move30861, price9338⟩
  · unfold CheckedAddress
    rw [target30862]
    exact ⟨move30862, price9329⟩

end Levine.RankThreeLowCharts.Chart85
