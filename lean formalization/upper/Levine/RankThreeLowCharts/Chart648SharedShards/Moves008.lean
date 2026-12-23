import Levine.RankThreeLowCharts.Chart648SharedShards.Input
import Levine.RankThreeLowCharts.Chart648SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart648SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart648SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart648SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart648SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart648SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart648SharedShards.Prices015
import Levine.RankThreeLowCharts.Chart648SharedShards.Prices016

namespace Levine.RankThreeLowCharts.Chart648
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move89192 : moveTest 89192 = true := by kernel_check_true
private theorem target89192 : target (flat 89192) = 36386 := of_decide_eq_true (by kernel_check_true)

private theorem move89193 : moveTest 89193 = true := by kernel_check_true
private theorem target89193 : target (flat 89193) = 36412 := of_decide_eq_true (by kernel_check_true)

private theorem move89194 : moveTest 89194 = true := by kernel_check_true
private theorem target89194 : target (flat 89194) = 36408 := of_decide_eq_true (by kernel_check_true)

private theorem move89195 : moveTest 89195 = true := by kernel_check_true
private theorem target89195 : target (flat 89195) = 36396 := of_decide_eq_true (by kernel_check_true)

private theorem move89196 : moveTest 89196 = true := by kernel_check_true
private theorem target89196 : target (flat 89196) = 36389 := of_decide_eq_true (by kernel_check_true)

private theorem move89197 : moveTest 89197 = true := by kernel_check_true
private theorem target89197 : target (flat 89197) = 36402 := of_decide_eq_true (by kernel_check_true)

private theorem move89198 : moveTest 89198 = true := by kernel_check_true
private theorem target89198 : target (flat 89198) = 36415 := of_decide_eq_true (by kernel_check_true)

private theorem move89199 : moveTest 89199 = true := by kernel_check_true
private theorem target89199 : target (flat 89199) = 36390 := of_decide_eq_true (by kernel_check_true)

theorem moves8 (a : ℕ) (lo : 89192 ≤ a) (hi : a < 89200) :
    CheckedAddress a := by
  have choice : a = 89192 ∨ a = 89193 ∨ a = 89194 ∨ a = 89195 ∨ a = 89196 ∨ a = 89197 ∨ a = 89198 ∨ a = 89199 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target89192]
    exact ⟨move89192, price36386⟩
  · unfold CheckedAddress
    rw [target89193]
    exact ⟨move89193, price36412⟩
  · unfold CheckedAddress
    rw [target89194]
    exact ⟨move89194, price36408⟩
  · unfold CheckedAddress
    rw [target89195]
    exact ⟨move89195, price36396⟩
  · unfold CheckedAddress
    rw [target89196]
    exact ⟨move89196, price36389⟩
  · unfold CheckedAddress
    rw [target89197]
    exact ⟨move89197, price36402⟩
  · unfold CheckedAddress
    rw [target89198]
    exact ⟨move89198, price36415⟩
  · unfold CheckedAddress
    rw [target89199]
    exact ⟨move89199, price36390⟩

end Levine.RankThreeLowCharts.Chart648
