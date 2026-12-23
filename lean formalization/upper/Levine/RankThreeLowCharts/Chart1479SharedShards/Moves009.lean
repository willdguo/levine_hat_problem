import Levine.RankThreeLowCharts.Chart1479SharedShards.Input
import Levine.RankThreeLowCharts.Chart1479SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart1479SharedShards.Prices016
import Levine.RankThreeLowCharts.Chart1479SharedShards.Prices017
import Levine.RankThreeLowCharts.Chart1479SharedShards.Prices018

namespace Levine.RankThreeLowCharts.Chart1479
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move115277 : moveTest 115277 = true := by kernel_check_true
private theorem target115277 : target (flat 115277) = 50266 := of_decide_eq_true (by kernel_check_true)

private theorem move115278 : moveTest 115278 = true := by kernel_check_true
private theorem target115278 : target (flat 115278) = 50265 := of_decide_eq_true (by kernel_check_true)

private theorem move115279 : moveTest 115279 = true := by kernel_check_true
private theorem target115279 : target (flat 115279) = 50290 := of_decide_eq_true (by kernel_check_true)

private theorem move115280 : moveTest 115280 = true := by kernel_check_true
private theorem target115280 : target (flat 115280) = 50290 := of_decide_eq_true (by kernel_check_true)

private theorem move115281 : moveTest 115281 = true := by kernel_check_true
private theorem target115281 : target (flat 115281) = 50293 := of_decide_eq_true (by kernel_check_true)

private theorem move115282 : moveTest 115282 = true := by kernel_check_true
private theorem target115282 : target (flat 115282) = 50293 := of_decide_eq_true (by kernel_check_true)

private theorem move115283 : moveTest 115283 = true := by kernel_check_true
private theorem target115283 : target (flat 115283) = 50291 := of_decide_eq_true (by kernel_check_true)

private theorem move115284 : moveTest 115284 = true := by kernel_check_true
private theorem target115284 : target (flat 115284) = 50292 := of_decide_eq_true (by kernel_check_true)

theorem moves9 (a : ℕ) (lo : 115277 ≤ a) (hi : a < 115285) :
    CheckedAddress a := by
  have choice : a = 115277 ∨ a = 115278 ∨ a = 115279 ∨ a = 115280 ∨ a = 115281 ∨ a = 115282 ∨ a = 115283 ∨ a = 115284 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target115277]
    exact ⟨move115277, price50266⟩
  · unfold CheckedAddress
    rw [target115278]
    exact ⟨move115278, price50265⟩
  · unfold CheckedAddress
    rw [target115279]
    exact ⟨move115279, price50290⟩
  · unfold CheckedAddress
    rw [target115280]
    exact ⟨move115280, price50290⟩
  · unfold CheckedAddress
    rw [target115281]
    exact ⟨move115281, price50293⟩
  · unfold CheckedAddress
    rw [target115282]
    exact ⟨move115282, price50293⟩
  · unfold CheckedAddress
    rw [target115283]
    exact ⟨move115283, price50291⟩
  · unfold CheckedAddress
    rw [target115284]
    exact ⟨move115284, price50292⟩

end Levine.RankThreeLowCharts.Chart1479
