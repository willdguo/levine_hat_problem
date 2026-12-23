import Levine.RankThreeLowCharts.Chart428SharedShards.Input
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices015

namespace Levine.RankThreeLowCharts.Chart428
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move68275 : moveTest 68275 = true := by kernel_check_true
private theorem target68275 : target (flat 68275) = 24086 := of_decide_eq_true (by kernel_check_true)

private theorem move68276 : moveTest 68276 = true := by kernel_check_true
private theorem target68276 : target (flat 68276) = 24092 := of_decide_eq_true (by kernel_check_true)

private theorem move68277 : moveTest 68277 = true := by kernel_check_true
private theorem target68277 : target (flat 68277) = 24107 := of_decide_eq_true (by kernel_check_true)

private theorem move68278 : moveTest 68278 = true := by kernel_check_true
private theorem target68278 : target (flat 68278) = 24107 := of_decide_eq_true (by kernel_check_true)

private theorem move68279 : moveTest 68279 = true := by kernel_check_true
private theorem target68279 : target (flat 68279) = 24084 := of_decide_eq_true (by kernel_check_true)

private theorem move68280 : moveTest 68280 = true := by kernel_check_true
private theorem target68280 : target (flat 68280) = 24108 := of_decide_eq_true (by kernel_check_true)

private theorem move68281 : moveTest 68281 = true := by kernel_check_true
private theorem target68281 : target (flat 68281) = 24108 := of_decide_eq_true (by kernel_check_true)

private theorem move68282 : moveTest 68282 = true := by kernel_check_true
private theorem target68282 : target (flat 68282) = 24106 := of_decide_eq_true (by kernel_check_true)

theorem moves35 (a : ℕ) (lo : 68275 ≤ a) (hi : a < 68283) :
    CheckedAddress a := by
  have choice : a = 68275 ∨ a = 68276 ∨ a = 68277 ∨ a = 68278 ∨ a = 68279 ∨ a = 68280 ∨ a = 68281 ∨ a = 68282 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target68275]
    exact ⟨move68275, price24086⟩
  · unfold CheckedAddress
    rw [target68276]
    exact ⟨move68276, price24092⟩
  · unfold CheckedAddress
    rw [target68277]
    exact ⟨move68277, price24107⟩
  · unfold CheckedAddress
    rw [target68278]
    exact ⟨move68278, price24107⟩
  · unfold CheckedAddress
    rw [target68279]
    exact ⟨move68279, price24084⟩
  · unfold CheckedAddress
    rw [target68280]
    exact ⟨move68280, price24108⟩
  · unfold CheckedAddress
    rw [target68281]
    exact ⟨move68281, price24108⟩
  · unfold CheckedAddress
    rw [target68282]
    exact ⟨move68282, price24106⟩

end Levine.RankThreeLowCharts.Chart428
