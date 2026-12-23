import Levine.RankThreeLowCharts.Chart1405SharedShards.Input
import Levine.RankThreeLowCharts.Chart1405SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart1405SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart1405SharedShards.Prices018
import Levine.RankThreeLowCharts.Chart1405SharedShards.Prices019
import Levine.RankThreeLowCharts.Chart1405SharedShards.Prices020
import Levine.RankThreeLowCharts.Chart1405SharedShards.Prices025

namespace Levine.RankThreeLowCharts.Chart1405
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move114147 : moveTest 114147 = true := by kernel_check_true
private theorem target114147 : target (flat 114147) = 49793 := of_decide_eq_true (by kernel_check_true)

private theorem move114148 : moveTest 114148 = true := by kernel_check_true
private theorem target114148 : target (flat 114148) = 49778 := of_decide_eq_true (by kernel_check_true)

private theorem move114149 : moveTest 114149 = true := by kernel_check_true
private theorem target114149 : target (flat 114149) = 49790 := of_decide_eq_true (by kernel_check_true)

private theorem move114150 : moveTest 114150 = true := by kernel_check_true
private theorem target114150 : target (flat 114150) = 49789 := of_decide_eq_true (by kernel_check_true)

private theorem move114151 : moveTest 114151 = true := by kernel_check_true
private theorem target114151 : target (flat 114151) = 49804 := of_decide_eq_true (by kernel_check_true)

private theorem move114152 : moveTest 114152 = true := by kernel_check_true
private theorem target114152 : target (flat 114152) = 49792 := of_decide_eq_true (by kernel_check_true)

private theorem move114153 : moveTest 114153 = true := by kernel_check_true
private theorem target114153 : target (flat 114153) = 49791 := of_decide_eq_true (by kernel_check_true)

private theorem move114154 : moveTest 114154 = true := by kernel_check_true
private theorem target114154 : target (flat 114154) = 49781 := of_decide_eq_true (by kernel_check_true)

theorem moves4 (a : ℕ) (lo : 114147 ≤ a) (hi : a < 114155) :
    CheckedAddress a := by
  have choice : a = 114147 ∨ a = 114148 ∨ a = 114149 ∨ a = 114150 ∨ a = 114151 ∨ a = 114152 ∨ a = 114153 ∨ a = 114154 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target114147]
    exact ⟨move114147, price49793⟩
  · unfold CheckedAddress
    rw [target114148]
    exact ⟨move114148, price49778⟩
  · unfold CheckedAddress
    rw [target114149]
    exact ⟨move114149, price49790⟩
  · unfold CheckedAddress
    rw [target114150]
    exact ⟨move114150, price49789⟩
  · unfold CheckedAddress
    rw [target114151]
    exact ⟨move114151, price49804⟩
  · unfold CheckedAddress
    rw [target114152]
    exact ⟨move114152, price49792⟩
  · unfold CheckedAddress
    rw [target114153]
    exact ⟨move114153, price49791⟩
  · unfold CheckedAddress
    rw [target114154]
    exact ⟨move114154, price49781⟩

end Levine.RankThreeLowCharts.Chart1405
