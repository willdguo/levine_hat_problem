import Levine.RankThreeLowCharts.Chart1323SharedShards.Input
import Levine.RankThreeLowCharts.Chart1323SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart1323SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart1323SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart1323SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart1323SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart1323SharedShards.Prices016
import Levine.RankThreeLowCharts.Chart1323SharedShards.Prices017
import Levine.RankThreeLowCharts.Chart1323SharedShards.Prices020

namespace Levine.RankThreeLowCharts.Chart1323
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move113434 : moveTest 113434 = true := by kernel_check_true
private theorem target113434 : target (flat 113434) = 49186 := of_decide_eq_true (by kernel_check_true)

private theorem move113435 : moveTest 113435 = true := by kernel_check_true
private theorem target113435 : target (flat 113435) = 49226 := of_decide_eq_true (by kernel_check_true)

private theorem move113436 : moveTest 113436 = true := by kernel_check_true
private theorem target113436 : target (flat 113436) = 49193 := of_decide_eq_true (by kernel_check_true)

private theorem move113437 : moveTest 113437 = true := by kernel_check_true
private theorem target113437 : target (flat 113437) = 49219 := of_decide_eq_true (by kernel_check_true)

private theorem move113438 : moveTest 113438 = true := by kernel_check_true
private theorem target113438 : target (flat 113438) = 49209 := of_decide_eq_true (by kernel_check_true)

private theorem move113439 : moveTest 113439 = true := by kernel_check_true
private theorem target113439 : target (flat 113439) = 49195 := of_decide_eq_true (by kernel_check_true)

private theorem move113440 : moveTest 113440 = true := by kernel_check_true
private theorem target113440 : target (flat 113440) = 49213 := of_decide_eq_true (by kernel_check_true)

private theorem move113441 : moveTest 113441 = true := by kernel_check_true
private theorem target113441 : target (flat 113441) = 49221 := of_decide_eq_true (by kernel_check_true)

theorem moves6 (a : ℕ) (lo : 113434 ≤ a) (hi : a < 113442) :
    CheckedAddress a := by
  have choice : a = 113434 ∨ a = 113435 ∨ a = 113436 ∨ a = 113437 ∨ a = 113438 ∨ a = 113439 ∨ a = 113440 ∨ a = 113441 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target113434]
    exact ⟨move113434, price49186⟩
  · unfold CheckedAddress
    rw [target113435]
    exact ⟨move113435, price49226⟩
  · unfold CheckedAddress
    rw [target113436]
    exact ⟨move113436, price49193⟩
  · unfold CheckedAddress
    rw [target113437]
    exact ⟨move113437, price49219⟩
  · unfold CheckedAddress
    rw [target113438]
    exact ⟨move113438, price49209⟩
  · unfold CheckedAddress
    rw [target113439]
    exact ⟨move113439, price49195⟩
  · unfold CheckedAddress
    rw [target113440]
    exact ⟨move113440, price49213⟩
  · unfold CheckedAddress
    rw [target113441]
    exact ⟨move113441, price49221⟩

end Levine.RankThreeLowCharts.Chart1323
