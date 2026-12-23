import Levine.RankThreeLowCharts.Chart80SharedShards.Input
import Levine.RankThreeLowCharts.Chart80SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart80SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart80SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart80SharedShards.Prices012

namespace Levine.RankThreeLowCharts.Chart80
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move29482 : moveTest 29482 = true := by kernel_check_true
private theorem target29482 : target (flat 29482) = 8407 := of_decide_eq_true (by kernel_check_true)

private theorem move29483 : moveTest 29483 = true := by kernel_check_true
private theorem target29483 : target (flat 29483) = 8407 := of_decide_eq_true (by kernel_check_true)

private theorem move29484 : moveTest 29484 = true := by kernel_check_true
private theorem target29484 : target (flat 29484) = 8399 := of_decide_eq_true (by kernel_check_true)

private theorem move29485 : moveTest 29485 = true := by kernel_check_true
private theorem target29485 : target (flat 29485) = 8399 := of_decide_eq_true (by kernel_check_true)

private theorem move29486 : moveTest 29486 = true := by kernel_check_true
private theorem target29486 : target (flat 29486) = 8385 := of_decide_eq_true (by kernel_check_true)

private theorem move29487 : moveTest 29487 = true := by kernel_check_true
private theorem target29487 : target (flat 29487) = 8403 := of_decide_eq_true (by kernel_check_true)

private theorem move29488 : moveTest 29488 = true := by kernel_check_true
private theorem target29488 : target (flat 29488) = 8385 := of_decide_eq_true (by kernel_check_true)

private theorem move29489 : moveTest 29489 = true := by kernel_check_true
private theorem target29489 : target (flat 29489) = 8403 := of_decide_eq_true (by kernel_check_true)

theorem moves11 (a : ℕ) (lo : 29482 ≤ a) (hi : a < 29490) :
    CheckedAddress a := by
  have choice : a = 29482 ∨ a = 29483 ∨ a = 29484 ∨ a = 29485 ∨ a = 29486 ∨ a = 29487 ∨ a = 29488 ∨ a = 29489 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target29482]
    exact ⟨move29482, price8407⟩
  · unfold CheckedAddress
    rw [target29483]
    exact ⟨move29483, price8407⟩
  · unfold CheckedAddress
    rw [target29484]
    exact ⟨move29484, price8399⟩
  · unfold CheckedAddress
    rw [target29485]
    exact ⟨move29485, price8399⟩
  · unfold CheckedAddress
    rw [target29486]
    exact ⟨move29486, price8385⟩
  · unfold CheckedAddress
    rw [target29487]
    exact ⟨move29487, price8403⟩
  · unfold CheckedAddress
    rw [target29488]
    exact ⟨move29488, price8385⟩
  · unfold CheckedAddress
    rw [target29489]
    exact ⟨move29489, price8403⟩

end Levine.RankThreeLowCharts.Chart80
