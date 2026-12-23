import Levine.RankThreeLowCharts.Chart918SharedShards.Input
import Levine.RankThreeLowCharts.Chart918SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart918SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart918SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart918SharedShards.Prices016
import Levine.RankThreeLowCharts.Chart918SharedShards.Prices018
import Levine.RankThreeLowCharts.Chart918SharedShards.Prices021
import Levine.RankThreeLowCharts.Chart918SharedShards.Prices022

namespace Levine.RankThreeLowCharts.Chart918
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move101466 : moveTest 101466 = true := by kernel_check_true
private theorem target101466 : target (flat 101466) = 43789 := of_decide_eq_true (by kernel_check_true)

private theorem move101467 : moveTest 101467 = true := by kernel_check_true
private theorem target101467 : target (flat 101467) = 43792 := of_decide_eq_true (by kernel_check_true)

private theorem move101468 : moveTest 101468 = true := by kernel_check_true
private theorem target101468 : target (flat 101468) = 43832 := of_decide_eq_true (by kernel_check_true)

private theorem move101469 : moveTest 101469 = true := by kernel_check_true
private theorem target101469 : target (flat 101469) = 43823 := of_decide_eq_true (by kernel_check_true)

private theorem move101470 : moveTest 101470 = true := by kernel_check_true
private theorem target101470 : target (flat 101470) = 43820 := of_decide_eq_true (by kernel_check_true)

private theorem move101471 : moveTest 101471 = true := by kernel_check_true
private theorem target101471 : target (flat 101471) = 43787 := of_decide_eq_true (by kernel_check_true)

private theorem move101472 : moveTest 101472 = true := by kernel_check_true
private theorem target101472 : target (flat 101472) = 43790 := of_decide_eq_true (by kernel_check_true)

private theorem move101473 : moveTest 101473 = true := by kernel_check_true
private theorem target101473 : target (flat 101473) = 43829 := of_decide_eq_true (by kernel_check_true)

theorem moves1 (a : ℕ) (lo : 101466 ≤ a) (hi : a < 101474) :
    CheckedAddress a := by
  have choice : a = 101466 ∨ a = 101467 ∨ a = 101468 ∨ a = 101469 ∨ a = 101470 ∨ a = 101471 ∨ a = 101472 ∨ a = 101473 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target101466]
    exact ⟨move101466, price43789⟩
  · unfold CheckedAddress
    rw [target101467]
    exact ⟨move101467, price43792⟩
  · unfold CheckedAddress
    rw [target101468]
    exact ⟨move101468, price43832⟩
  · unfold CheckedAddress
    rw [target101469]
    exact ⟨move101469, price43823⟩
  · unfold CheckedAddress
    rw [target101470]
    exact ⟨move101470, price43820⟩
  · unfold CheckedAddress
    rw [target101471]
    exact ⟨move101471, price43787⟩
  · unfold CheckedAddress
    rw [target101472]
    exact ⟨move101472, price43790⟩
  · unfold CheckedAddress
    rw [target101473]
    exact ⟨move101473, price43829⟩

end Levine.RankThreeLowCharts.Chart918
