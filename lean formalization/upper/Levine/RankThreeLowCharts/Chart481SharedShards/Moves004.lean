import Levine.RankThreeLowCharts.Chart481SharedShards.Input
import Levine.RankThreeLowCharts.Chart481SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart481SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart481SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart481SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart481SharedShards.Prices015
import Levine.RankThreeLowCharts.Chart481SharedShards.Prices016

namespace Levine.RankThreeLowCharts.Chart481
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move77217 : moveTest 77217 = true := by kernel_check_true
private theorem target77217 : target (flat 77217) = 29424 := of_decide_eq_true (by kernel_check_true)

private theorem move77218 : moveTest 77218 = true := by kernel_check_true
private theorem target77218 : target (flat 77218) = 29454 := of_decide_eq_true (by kernel_check_true)

private theorem move77219 : moveTest 77219 = true := by kernel_check_true
private theorem target77219 : target (flat 77219) = 29449 := of_decide_eq_true (by kernel_check_true)

private theorem move77220 : moveTest 77220 = true := by kernel_check_true
private theorem target77220 : target (flat 77220) = 29450 := of_decide_eq_true (by kernel_check_true)

private theorem move77221 : moveTest 77221 = true := by kernel_check_true
private theorem target77221 : target (flat 77221) = 29447 := of_decide_eq_true (by kernel_check_true)

private theorem move77222 : moveTest 77222 = true := by kernel_check_true
private theorem target77222 : target (flat 77222) = 29448 := of_decide_eq_true (by kernel_check_true)

private theorem move77223 : moveTest 77223 = true := by kernel_check_true
private theorem target77223 : target (flat 77223) = 29442 := of_decide_eq_true (by kernel_check_true)

private theorem move77224 : moveTest 77224 = true := by kernel_check_true
private theorem target77224 : target (flat 77224) = 29456 := of_decide_eq_true (by kernel_check_true)

theorem moves4 (a : ℕ) (lo : 77217 ≤ a) (hi : a < 77225) :
    CheckedAddress a := by
  have choice : a = 77217 ∨ a = 77218 ∨ a = 77219 ∨ a = 77220 ∨ a = 77221 ∨ a = 77222 ∨ a = 77223 ∨ a = 77224 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target77217]
    exact ⟨move77217, price29424⟩
  · unfold CheckedAddress
    rw [target77218]
    exact ⟨move77218, price29454⟩
  · unfold CheckedAddress
    rw [target77219]
    exact ⟨move77219, price29449⟩
  · unfold CheckedAddress
    rw [target77220]
    exact ⟨move77220, price29450⟩
  · unfold CheckedAddress
    rw [target77221]
    exact ⟨move77221, price29447⟩
  · unfold CheckedAddress
    rw [target77222]
    exact ⟨move77222, price29448⟩
  · unfold CheckedAddress
    rw [target77223]
    exact ⟨move77223, price29442⟩
  · unfold CheckedAddress
    rw [target77224]
    exact ⟨move77224, price29456⟩

end Levine.RankThreeLowCharts.Chart481
