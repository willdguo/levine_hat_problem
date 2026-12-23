import Levine.RankThreeLowCharts.Chart71SharedShards.Input
import Levine.RankThreeLowCharts.Chart71SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart71SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart71SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart71SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart71SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart71SharedShards.Prices015
import Levine.RankThreeLowCharts.Chart71SharedShards.Prices018

namespace Levine.RankThreeLowCharts.Chart71
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move27451 : moveTest 27451 = true := by kernel_check_true
private theorem target27451 : target (flat 27451) = 6679 := of_decide_eq_true (by kernel_check_true)

private theorem move27452 : moveTest 27452 = true := by kernel_check_true
private theorem target27452 : target (flat 27452) = 6683 := of_decide_eq_true (by kernel_check_true)

private theorem move27453 : moveTest 27453 = true := by kernel_check_true
private theorem target27453 : target (flat 27453) = 6681 := of_decide_eq_true (by kernel_check_true)

private theorem move27454 : moveTest 27454 = true := by kernel_check_true
private theorem target27454 : target (flat 27454) = 6678 := of_decide_eq_true (by kernel_check_true)

private theorem move27455 : moveTest 27455 = true := by kernel_check_true
private theorem target27455 : target (flat 27455) = 6661 := of_decide_eq_true (by kernel_check_true)

private theorem move27456 : moveTest 27456 = true := by kernel_check_true
private theorem target27456 : target (flat 27456) = 6671 := of_decide_eq_true (by kernel_check_true)

private theorem move27457 : moveTest 27457 = true := by kernel_check_true
private theorem target27457 : target (flat 27457) = 6693 := of_decide_eq_true (by kernel_check_true)

private theorem move27458 : moveTest 27458 = true := by kernel_check_true
private theorem target27458 : target (flat 27458) = 6687 := of_decide_eq_true (by kernel_check_true)

theorem moves0 (a : ℕ) (lo : 27451 ≤ a) (hi : a < 27459) :
    CheckedAddress a := by
  have choice : a = 27451 ∨ a = 27452 ∨ a = 27453 ∨ a = 27454 ∨ a = 27455 ∨ a = 27456 ∨ a = 27457 ∨ a = 27458 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target27451]
    exact ⟨move27451, price6679⟩
  · unfold CheckedAddress
    rw [target27452]
    exact ⟨move27452, price6683⟩
  · unfold CheckedAddress
    rw [target27453]
    exact ⟨move27453, price6681⟩
  · unfold CheckedAddress
    rw [target27454]
    exact ⟨move27454, price6678⟩
  · unfold CheckedAddress
    rw [target27455]
    exact ⟨move27455, price6661⟩
  · unfold CheckedAddress
    rw [target27456]
    exact ⟨move27456, price6671⟩
  · unfold CheckedAddress
    rw [target27457]
    exact ⟨move27457, price6693⟩
  · unfold CheckedAddress
    rw [target27458]
    exact ⟨move27458, price6687⟩

end Levine.RankThreeLowCharts.Chart71
