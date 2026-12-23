import Levine.RankThreeLowCharts.Chart285SharedShards.Input
import Levine.RankThreeLowCharts.Chart285SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart285SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart285SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart285SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart285SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart285SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart285SharedShards.Prices009

namespace Levine.RankThreeLowCharts.Chart285
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move57343 : moveTest 57343 = true := by kernel_check_true
private theorem target57343 : target (flat 57343) = 18996 := of_decide_eq_true (by kernel_check_true)

private theorem move57344 : moveTest 57344 = true := by kernel_check_true
private theorem target57344 : target (flat 57344) = 19002 := of_decide_eq_true (by kernel_check_true)

private theorem move57345 : moveTest 57345 = true := by kernel_check_true
private theorem target57345 : target (flat 57345) = 18990 := of_decide_eq_true (by kernel_check_true)

private theorem move57346 : moveTest 57346 = true := by kernel_check_true
private theorem target57346 : target (flat 57346) = 19000 := of_decide_eq_true (by kernel_check_true)

private theorem move57347 : moveTest 57347 = true := by kernel_check_true
private theorem target57347 : target (flat 57347) = 19004 := of_decide_eq_true (by kernel_check_true)

private theorem move57348 : moveTest 57348 = true := by kernel_check_true
private theorem target57348 : target (flat 57348) = 18996 := of_decide_eq_true (by kernel_check_true)

private theorem move57349 : moveTest 57349 = true := by kernel_check_true
private theorem target57349 : target (flat 57349) = 18994 := of_decide_eq_true (by kernel_check_true)

private theorem move57350 : moveTest 57350 = true := by kernel_check_true
private theorem target57350 : target (flat 57350) = 19006 := of_decide_eq_true (by kernel_check_true)

theorem moves2 (a : ℕ) (lo : 57343 ≤ a) (hi : a < 57351) :
    CheckedAddress a := by
  have choice : a = 57343 ∨ a = 57344 ∨ a = 57345 ∨ a = 57346 ∨ a = 57347 ∨ a = 57348 ∨ a = 57349 ∨ a = 57350 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target57343]
    exact ⟨move57343, price18996⟩
  · unfold CheckedAddress
    rw [target57344]
    exact ⟨move57344, price19002⟩
  · unfold CheckedAddress
    rw [target57345]
    exact ⟨move57345, price18990⟩
  · unfold CheckedAddress
    rw [target57346]
    exact ⟨move57346, price19000⟩
  · unfold CheckedAddress
    rw [target57347]
    exact ⟨move57347, price19004⟩
  · unfold CheckedAddress
    rw [target57348]
    exact ⟨move57348, price18996⟩
  · unfold CheckedAddress
    rw [target57349]
    exact ⟨move57349, price18994⟩
  · unfold CheckedAddress
    rw [target57350]
    exact ⟨move57350, price19006⟩

end Levine.RankThreeLowCharts.Chart285
