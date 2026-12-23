import Levine.RankThreeLowCharts.Chart1405SharedShards.Input
import Levine.RankThreeLowCharts.Chart1405SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart1405SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart1405SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart1405SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart1405SharedShards.Prices017
import Levine.RankThreeLowCharts.Chart1405SharedShards.Prices026
import Levine.RankThreeLowCharts.Chart1405SharedShards.Prices027

namespace Levine.RankThreeLowCharts.Chart1405
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move114155 : moveTest 114155 = true := by kernel_check_true
private theorem target114155 : target (flat 114155) = 49776 := of_decide_eq_true (by kernel_check_true)

private theorem move114156 : moveTest 114156 = true := by kernel_check_true
private theorem target114156 : target (flat 114156) = 49765 := of_decide_eq_true (by kernel_check_true)

private theorem move114157 : moveTest 114157 = true := by kernel_check_true
private theorem target114157 : target (flat 114157) = 49771 := of_decide_eq_true (by kernel_check_true)

private theorem move114158 : moveTest 114158 = true := by kernel_check_true
private theorem target114158 : target (flat 114158) = 49808 := of_decide_eq_true (by kernel_check_true)

private theorem move114159 : moveTest 114159 = true := by kernel_check_true
private theorem target114159 : target (flat 114159) = 49806 := of_decide_eq_true (by kernel_check_true)

private theorem move114160 : moveTest 114160 = true := by kernel_check_true
private theorem target114160 : target (flat 114160) = 49787 := of_decide_eq_true (by kernel_check_true)

private theorem move114161 : moveTest 114161 = true := by kernel_check_true
private theorem target114161 : target (flat 114161) = 49807 := of_decide_eq_true (by kernel_check_true)

private theorem move114162 : moveTest 114162 = true := by kernel_check_true
private theorem target114162 : target (flat 114162) = 49762 := of_decide_eq_true (by kernel_check_true)

theorem moves5 (a : ℕ) (lo : 114155 ≤ a) (hi : a < 114163) :
    CheckedAddress a := by
  have choice : a = 114155 ∨ a = 114156 ∨ a = 114157 ∨ a = 114158 ∨ a = 114159 ∨ a = 114160 ∨ a = 114161 ∨ a = 114162 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target114155]
    exact ⟨move114155, price49776⟩
  · unfold CheckedAddress
    rw [target114156]
    exact ⟨move114156, price49765⟩
  · unfold CheckedAddress
    rw [target114157]
    exact ⟨move114157, price49771⟩
  · unfold CheckedAddress
    rw [target114158]
    exact ⟨move114158, price49808⟩
  · unfold CheckedAddress
    rw [target114159]
    exact ⟨move114159, price49806⟩
  · unfold CheckedAddress
    rw [target114160]
    exact ⟨move114160, price49787⟩
  · unfold CheckedAddress
    rw [target114161]
    exact ⟨move114161, price49807⟩
  · unfold CheckedAddress
    rw [target114162]
    exact ⟨move114162, price49762⟩

end Levine.RankThreeLowCharts.Chart1405
