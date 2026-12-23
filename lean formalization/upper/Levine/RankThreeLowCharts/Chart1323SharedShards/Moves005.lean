import Levine.RankThreeLowCharts.Chart1323SharedShards.Input
import Levine.RankThreeLowCharts.Chart1323SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart1323SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart1323SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart1323SharedShards.Prices017
import Levine.RankThreeLowCharts.Chart1323SharedShards.Prices018

namespace Levine.RankThreeLowCharts.Chart1323
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move113426 : moveTest 113426 = true := by kernel_check_true
private theorem target113426 : target (flat 113426) = 49212 := of_decide_eq_true (by kernel_check_true)

private theorem move113427 : moveTest 113427 = true := by kernel_check_true
private theorem target113427 : target (flat 113427) = 49197 := of_decide_eq_true (by kernel_check_true)

private theorem move113428 : moveTest 113428 = true := by kernel_check_true
private theorem target113428 : target (flat 113428) = 49220 := of_decide_eq_true (by kernel_check_true)

private theorem move113429 : moveTest 113429 = true := by kernel_check_true
private theorem target113429 : target (flat 113429) = 49222 := of_decide_eq_true (by kernel_check_true)

private theorem move113430 : moveTest 113430 = true := by kernel_check_true
private theorem target113430 : target (flat 113430) = 49208 := of_decide_eq_true (by kernel_check_true)

private theorem move113431 : moveTest 113431 = true := by kernel_check_true
private theorem target113431 : target (flat 113431) = 49197 := of_decide_eq_true (by kernel_check_true)

private theorem move113432 : moveTest 113432 = true := by kernel_check_true
private theorem target113432 : target (flat 113432) = 49222 := of_decide_eq_true (by kernel_check_true)

private theorem move113433 : moveTest 113433 = true := by kernel_check_true
private theorem target113433 : target (flat 113433) = 49220 := of_decide_eq_true (by kernel_check_true)

theorem moves5 (a : ℕ) (lo : 113426 ≤ a) (hi : a < 113434) :
    CheckedAddress a := by
  have choice : a = 113426 ∨ a = 113427 ∨ a = 113428 ∨ a = 113429 ∨ a = 113430 ∨ a = 113431 ∨ a = 113432 ∨ a = 113433 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target113426]
    exact ⟨move113426, price49212⟩
  · unfold CheckedAddress
    rw [target113427]
    exact ⟨move113427, price49197⟩
  · unfold CheckedAddress
    rw [target113428]
    exact ⟨move113428, price49220⟩
  · unfold CheckedAddress
    rw [target113429]
    exact ⟨move113429, price49222⟩
  · unfold CheckedAddress
    rw [target113430]
    exact ⟨move113430, price49208⟩
  · unfold CheckedAddress
    rw [target113431]
    exact ⟨move113431, price49197⟩
  · unfold CheckedAddress
    rw [target113432]
    exact ⟨move113432, price49222⟩
  · unfold CheckedAddress
    rw [target113433]
    exact ⟨move113433, price49220⟩

end Levine.RankThreeLowCharts.Chart1323
