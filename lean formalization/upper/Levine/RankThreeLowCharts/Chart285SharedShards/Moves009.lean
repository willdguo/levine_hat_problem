import Levine.RankThreeLowCharts.Chart285SharedShards.Input
import Levine.RankThreeLowCharts.Chart285SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart285SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart285SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart285SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart285SharedShards.Prices009

namespace Levine.RankThreeLowCharts.Chart285
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move57399 : moveTest 57399 = true := by kernel_check_true
private theorem target57399 : target (flat 57399) = 18991 := of_decide_eq_true (by kernel_check_true)

private theorem move57400 : moveTest 57400 = true := by kernel_check_true
private theorem target57400 : target (flat 57400) = 19001 := of_decide_eq_true (by kernel_check_true)

private theorem move57401 : moveTest 57401 = true := by kernel_check_true
private theorem target57401 : target (flat 57401) = 19005 := of_decide_eq_true (by kernel_check_true)

private theorem move57402 : moveTest 57402 = true := by kernel_check_true
private theorem target57402 : target (flat 57402) = 19001 := of_decide_eq_true (by kernel_check_true)

private theorem move57403 : moveTest 57403 = true := by kernel_check_true
private theorem target57403 : target (flat 57403) = 19005 := of_decide_eq_true (by kernel_check_true)

private theorem move57404 : moveTest 57404 = true := by kernel_check_true
private theorem target57404 : target (flat 57404) = 19003 := of_decide_eq_true (by kernel_check_true)

private theorem move57405 : moveTest 57405 = true := by kernel_check_true
private theorem target57405 : target (flat 57405) = 19003 := of_decide_eq_true (by kernel_check_true)

private theorem move57406 : moveTest 57406 = true := by kernel_check_true
private theorem target57406 : target (flat 57406) = 18987 := of_decide_eq_true (by kernel_check_true)

theorem moves9 (a : ℕ) (lo : 57399 ≤ a) (hi : a < 57407) :
    CheckedAddress a := by
  have choice : a = 57399 ∨ a = 57400 ∨ a = 57401 ∨ a = 57402 ∨ a = 57403 ∨ a = 57404 ∨ a = 57405 ∨ a = 57406 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target57399]
    exact ⟨move57399, price18991⟩
  · unfold CheckedAddress
    rw [target57400]
    exact ⟨move57400, price19001⟩
  · unfold CheckedAddress
    rw [target57401]
    exact ⟨move57401, price19005⟩
  · unfold CheckedAddress
    rw [target57402]
    exact ⟨move57402, price19001⟩
  · unfold CheckedAddress
    rw [target57403]
    exact ⟨move57403, price19005⟩
  · unfold CheckedAddress
    rw [target57404]
    exact ⟨move57404, price19003⟩
  · unfold CheckedAddress
    rw [target57405]
    exact ⟨move57405, price19003⟩
  · unfold CheckedAddress
    rw [target57406]
    exact ⟨move57406, price18987⟩

end Levine.RankThreeLowCharts.Chart285
