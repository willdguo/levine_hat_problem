import Levine.RankThreeLowCharts.Chart71SharedShards.Input
import Levine.RankThreeLowCharts.Chart71SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart71SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart71SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart71SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart71SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart71SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart71SharedShards.Prices017
import Levine.RankThreeLowCharts.Chart71SharedShards.Prices019

namespace Levine.RankThreeLowCharts.Chart71
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move27459 : moveTest 27459 = true := by kernel_check_true
private theorem target27459 : target (flat 27459) = 6685 := of_decide_eq_true (by kernel_check_true)

private theorem move27460 : moveTest 27460 = true := by kernel_check_true
private theorem target27460 : target (flat 27460) = 6682 := of_decide_eq_true (by kernel_check_true)

private theorem move27461 : moveTest 27461 = true := by kernel_check_true
private theorem target27461 : target (flat 27461) = 6664 := of_decide_eq_true (by kernel_check_true)

private theorem move27462 : moveTest 27462 = true := by kernel_check_true
private theorem target27462 : target (flat 27462) = 6674 := of_decide_eq_true (by kernel_check_true)

private theorem move27463 : moveTest 27463 = true := by kernel_check_true
private theorem target27463 : target (flat 27463) = 6694 := of_decide_eq_true (by kernel_check_true)

private theorem move27464 : moveTest 27464 = true := by kernel_check_true
private theorem target27464 : target (flat 27464) = 6690 := of_decide_eq_true (by kernel_check_true)

private theorem move27465 : moveTest 27465 = true := by kernel_check_true
private theorem target27465 : target (flat 27465) = 6681 := of_decide_eq_true (by kernel_check_true)

private theorem move27466 : moveTest 27466 = true := by kernel_check_true
private theorem target27466 : target (flat 27466) = 6678 := of_decide_eq_true (by kernel_check_true)

theorem moves1 (a : ℕ) (lo : 27459 ≤ a) (hi : a < 27467) :
    CheckedAddress a := by
  have choice : a = 27459 ∨ a = 27460 ∨ a = 27461 ∨ a = 27462 ∨ a = 27463 ∨ a = 27464 ∨ a = 27465 ∨ a = 27466 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target27459]
    exact ⟨move27459, price6685⟩
  · unfold CheckedAddress
    rw [target27460]
    exact ⟨move27460, price6682⟩
  · unfold CheckedAddress
    rw [target27461]
    exact ⟨move27461, price6664⟩
  · unfold CheckedAddress
    rw [target27462]
    exact ⟨move27462, price6674⟩
  · unfold CheckedAddress
    rw [target27463]
    exact ⟨move27463, price6694⟩
  · unfold CheckedAddress
    rw [target27464]
    exact ⟨move27464, price6690⟩
  · unfold CheckedAddress
    rw [target27465]
    exact ⟨move27465, price6681⟩
  · unfold CheckedAddress
    rw [target27466]
    exact ⟨move27466, price6678⟩

end Levine.RankThreeLowCharts.Chart71
