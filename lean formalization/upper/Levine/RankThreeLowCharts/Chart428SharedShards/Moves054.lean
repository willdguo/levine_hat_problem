import Levine.RankThreeLowCharts.Chart428SharedShards.Input
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices015

namespace Levine.RankThreeLowCharts.Chart428
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move68427 : moveTest 68427 = true := by kernel_check_true
private theorem target68427 : target (flat 68427) = 24108 := of_decide_eq_true (by kernel_check_true)

private theorem move68428 : moveTest 68428 = true := by kernel_check_true
private theorem target68428 : target (flat 68428) = 24095 := of_decide_eq_true (by kernel_check_true)

private theorem move68429 : moveTest 68429 = true := by kernel_check_true
private theorem target68429 : target (flat 68429) = 24095 := of_decide_eq_true (by kernel_check_true)

private theorem move68430 : moveTest 68430 = true := by kernel_check_true
private theorem target68430 : target (flat 68430) = 24086 := of_decide_eq_true (by kernel_check_true)

private theorem move68431 : moveTest 68431 = true := by kernel_check_true
private theorem target68431 : target (flat 68431) = 24107 := of_decide_eq_true (by kernel_check_true)

private theorem move68432 : moveTest 68432 = true := by kernel_check_true
private theorem target68432 : target (flat 68432) = 24107 := of_decide_eq_true (by kernel_check_true)

private theorem move68433 : moveTest 68433 = true := by kernel_check_true
private theorem target68433 : target (flat 68433) = 24093 := of_decide_eq_true (by kernel_check_true)

private theorem move68434 : moveTest 68434 = true := by kernel_check_true
private theorem target68434 : target (flat 68434) = 24088 := of_decide_eq_true (by kernel_check_true)

theorem moves54 (a : ℕ) (lo : 68427 ≤ a) (hi : a < 68435) :
    CheckedAddress a := by
  have choice : a = 68427 ∨ a = 68428 ∨ a = 68429 ∨ a = 68430 ∨ a = 68431 ∨ a = 68432 ∨ a = 68433 ∨ a = 68434 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target68427]
    exact ⟨move68427, price24108⟩
  · unfold CheckedAddress
    rw [target68428]
    exact ⟨move68428, price24095⟩
  · unfold CheckedAddress
    rw [target68429]
    exact ⟨move68429, price24095⟩
  · unfold CheckedAddress
    rw [target68430]
    exact ⟨move68430, price24086⟩
  · unfold CheckedAddress
    rw [target68431]
    exact ⟨move68431, price24107⟩
  · unfold CheckedAddress
    rw [target68432]
    exact ⟨move68432, price24107⟩
  · unfold CheckedAddress
    rw [target68433]
    exact ⟨move68433, price24093⟩
  · unfold CheckedAddress
    rw [target68434]
    exact ⟨move68434, price24088⟩

end Levine.RankThreeLowCharts.Chart428
