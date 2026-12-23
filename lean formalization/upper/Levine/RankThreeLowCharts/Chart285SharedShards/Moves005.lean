import Levine.RankThreeLowCharts.Chart285SharedShards.Input
import Levine.RankThreeLowCharts.Chart285SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart285SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart285SharedShards.Prices015
import Levine.RankThreeLowCharts.Chart285SharedShards.Prices020

namespace Levine.RankThreeLowCharts.Chart285
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move57367 : moveTest 57367 = true := by kernel_check_true
private theorem target57367 : target (flat 57367) = 19008 := of_decide_eq_true (by kernel_check_true)

private theorem move57368 : moveTest 57368 = true := by kernel_check_true
private theorem target57368 : target (flat 57368) = 19017 := of_decide_eq_true (by kernel_check_true)

private theorem move57369 : moveTest 57369 = true := by kernel_check_true
private theorem target57369 : target (flat 57369) = 19008 := of_decide_eq_true (by kernel_check_true)

private theorem move57370 : moveTest 57370 = true := by kernel_check_true
private theorem target57370 : target (flat 57370) = 19017 := of_decide_eq_true (by kernel_check_true)

private theorem move57371 : moveTest 57371 = true := by kernel_check_true
private theorem target57371 : target (flat 57371) = 19027 := of_decide_eq_true (by kernel_check_true)

private theorem move57372 : moveTest 57372 = true := by kernel_check_true
private theorem target57372 : target (flat 57372) = 19027 := of_decide_eq_true (by kernel_check_true)

private theorem move57373 : moveTest 57373 = true := by kernel_check_true
private theorem target57373 : target (flat 57373) = 19016 := of_decide_eq_true (by kernel_check_true)

private theorem move57374 : moveTest 57374 = true := by kernel_check_true
private theorem target57374 : target (flat 57374) = 19016 := of_decide_eq_true (by kernel_check_true)

theorem moves5 (a : ℕ) (lo : 57367 ≤ a) (hi : a < 57375) :
    CheckedAddress a := by
  have choice : a = 57367 ∨ a = 57368 ∨ a = 57369 ∨ a = 57370 ∨ a = 57371 ∨ a = 57372 ∨ a = 57373 ∨ a = 57374 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target57367]
    exact ⟨move57367, price19008⟩
  · unfold CheckedAddress
    rw [target57368]
    exact ⟨move57368, price19017⟩
  · unfold CheckedAddress
    rw [target57369]
    exact ⟨move57369, price19008⟩
  · unfold CheckedAddress
    rw [target57370]
    exact ⟨move57370, price19017⟩
  · unfold CheckedAddress
    rw [target57371]
    exact ⟨move57371, price19027⟩
  · unfold CheckedAddress
    rw [target57372]
    exact ⟨move57372, price19027⟩
  · unfold CheckedAddress
    rw [target57373]
    exact ⟨move57373, price19016⟩
  · unfold CheckedAddress
    rw [target57374]
    exact ⟨move57374, price19016⟩

end Levine.RankThreeLowCharts.Chart285
