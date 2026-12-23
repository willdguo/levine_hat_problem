import Levine.RankThreeLowCharts.Chart918SharedShards.Input
import Levine.RankThreeLowCharts.Chart918SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart918SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart918SharedShards.Prices017
import Levine.RankThreeLowCharts.Chart918SharedShards.Prices018
import Levine.RankThreeLowCharts.Chart918SharedShards.Prices022

namespace Levine.RankThreeLowCharts.Chart918
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move101458 : moveTest 101458 = true := by kernel_check_true
private theorem target101458 : target (flat 101458) = 43822 := of_decide_eq_true (by kernel_check_true)

private theorem move101459 : moveTest 101459 = true := by kernel_check_true
private theorem target101459 : target (flat 101459) = 43789 := of_decide_eq_true (by kernel_check_true)

private theorem move101460 : moveTest 101460 = true := by kernel_check_true
private theorem target101460 : target (flat 101460) = 43792 := of_decide_eq_true (by kernel_check_true)

private theorem move101461 : moveTest 101461 = true := by kernel_check_true
private theorem target101461 : target (flat 101461) = 43832 := of_decide_eq_true (by kernel_check_true)

private theorem move101462 : moveTest 101462 = true := by kernel_check_true
private theorem target101462 : target (flat 101462) = 43823 := of_decide_eq_true (by kernel_check_true)

private theorem move101463 : moveTest 101463 = true := by kernel_check_true
private theorem target101463 : target (flat 101463) = 43821 := of_decide_eq_true (by kernel_check_true)

private theorem move101464 : moveTest 101464 = true := by kernel_check_true
private theorem target101464 : target (flat 101464) = 43821 := of_decide_eq_true (by kernel_check_true)

private theorem move101465 : moveTest 101465 = true := by kernel_check_true
private theorem target101465 : target (flat 101465) = 43822 := of_decide_eq_true (by kernel_check_true)

theorem moves0 (a : ℕ) (lo : 101458 ≤ a) (hi : a < 101466) :
    CheckedAddress a := by
  have choice : a = 101458 ∨ a = 101459 ∨ a = 101460 ∨ a = 101461 ∨ a = 101462 ∨ a = 101463 ∨ a = 101464 ∨ a = 101465 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target101458]
    exact ⟨move101458, price43822⟩
  · unfold CheckedAddress
    rw [target101459]
    exact ⟨move101459, price43789⟩
  · unfold CheckedAddress
    rw [target101460]
    exact ⟨move101460, price43792⟩
  · unfold CheckedAddress
    rw [target101461]
    exact ⟨move101461, price43832⟩
  · unfold CheckedAddress
    rw [target101462]
    exact ⟨move101462, price43823⟩
  · unfold CheckedAddress
    rw [target101463]
    exact ⟨move101463, price43821⟩
  · unfold CheckedAddress
    rw [target101464]
    exact ⟨move101464, price43821⟩
  · unfold CheckedAddress
    rw [target101465]
    exact ⟨move101465, price43822⟩

end Levine.RankThreeLowCharts.Chart918
