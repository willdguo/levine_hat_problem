import Levine.RankThreeLowCharts.Chart481SharedShards.Input
import Levine.RankThreeLowCharts.Chart481SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart481SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart481SharedShards.Prices016
import Levine.RankThreeLowCharts.Chart481SharedShards.Prices017
import Levine.RankThreeLowCharts.Chart481SharedShards.Prices021
import Levine.RankThreeLowCharts.Chart481SharedShards.Prices024
import Levine.RankThreeLowCharts.Chart481SharedShards.Prices025

namespace Levine.RankThreeLowCharts.Chart481
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move77233 : moveTest 77233 = true := by kernel_check_true
private theorem target77233 : target (flat 77233) = 29427 := of_decide_eq_true (by kernel_check_true)

private theorem move77234 : moveTest 77234 = true := by kernel_check_true
private theorem target77234 : target (flat 77234) = 29466 := of_decide_eq_true (by kernel_check_true)

private theorem move77235 : moveTest 77235 = true := by kernel_check_true
private theorem target77235 : target (flat 77235) = 29474 := of_decide_eq_true (by kernel_check_true)

private theorem move77236 : moveTest 77236 = true := by kernel_check_true
private theorem target77236 : target (flat 77236) = 29472 := of_decide_eq_true (by kernel_check_true)

private theorem move77237 : moveTest 77237 = true := by kernel_check_true
private theorem target77237 : target (flat 77237) = 29458 := of_decide_eq_true (by kernel_check_true)

private theorem move77238 : moveTest 77238 = true := by kernel_check_true
private theorem target77238 : target (flat 77238) = 29455 := of_decide_eq_true (by kernel_check_true)

private theorem move77239 : moveTest 77239 = true := by kernel_check_true
private theorem target77239 : target (flat 77239) = 29431 := of_decide_eq_true (by kernel_check_true)

private theorem move77240 : moveTest 77240 = true := by kernel_check_true
private theorem target77240 : target (flat 77240) = 29455 := of_decide_eq_true (by kernel_check_true)

theorem moves6 (a : ℕ) (lo : 77233 ≤ a) (hi : a < 77241) :
    CheckedAddress a := by
  have choice : a = 77233 ∨ a = 77234 ∨ a = 77235 ∨ a = 77236 ∨ a = 77237 ∨ a = 77238 ∨ a = 77239 ∨ a = 77240 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target77233]
    exact ⟨move77233, price29427⟩
  · unfold CheckedAddress
    rw [target77234]
    exact ⟨move77234, price29466⟩
  · unfold CheckedAddress
    rw [target77235]
    exact ⟨move77235, price29474⟩
  · unfold CheckedAddress
    rw [target77236]
    exact ⟨move77236, price29472⟩
  · unfold CheckedAddress
    rw [target77237]
    exact ⟨move77237, price29458⟩
  · unfold CheckedAddress
    rw [target77238]
    exact ⟨move77238, price29455⟩
  · unfold CheckedAddress
    rw [target77239]
    exact ⟨move77239, price29431⟩
  · unfold CheckedAddress
    rw [target77240]
    exact ⟨move77240, price29455⟩

end Levine.RankThreeLowCharts.Chart481
