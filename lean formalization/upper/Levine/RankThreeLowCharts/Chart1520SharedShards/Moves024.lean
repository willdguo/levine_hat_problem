import Levine.RankThreeLowCharts.Chart1520SharedShards.Input
import Levine.RankThreeLowCharts.Chart1520SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart1520SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart1520SharedShards.Prices002

namespace Levine.RankThreeLowCharts.Chart1520
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move116055 : moveTest 116055 = true := by kernel_check_true
private theorem target116055 : target (flat 116055) = 50482 := of_decide_eq_true (by kernel_check_true)

private theorem move116056 : moveTest 116056 = true := by kernel_check_true
private theorem target116056 : target (flat 116056) = 50482 := of_decide_eq_true (by kernel_check_true)

private theorem move116057 : moveTest 116057 = true := by kernel_check_true
private theorem target116057 : target (flat 116057) = 50487 := of_decide_eq_true (by kernel_check_true)

private theorem move116058 : moveTest 116058 = true := by kernel_check_true
private theorem target116058 : target (flat 116058) = 50487 := of_decide_eq_true (by kernel_check_true)

private theorem move116059 : moveTest 116059 = true := by kernel_check_true
private theorem target116059 : target (flat 116059) = 50487 := of_decide_eq_true (by kernel_check_true)

private theorem move116060 : moveTest 116060 = true := by kernel_check_true
private theorem target116060 : target (flat 116060) = 50487 := of_decide_eq_true (by kernel_check_true)

private theorem move116061 : moveTest 116061 = true := by kernel_check_true
private theorem target116061 : target (flat 116061) = 50485 := of_decide_eq_true (by kernel_check_true)

private theorem move116062 : moveTest 116062 = true := by kernel_check_true
private theorem target116062 : target (flat 116062) = 50485 := of_decide_eq_true (by kernel_check_true)


theorem moves24 (a : ℕ) (lo : 116055 ≤ a) (hi : a < 116063) :
    CheckedAddress a := by
  have choice : a = 116055 ∨ a = 116056 ∨ a = 116057 ∨ a = 116058 ∨ a = 116059 ∨ a = 116060 ∨ a = 116061 ∨ a = 116062 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target116055]
    exact ⟨move116055, price50482⟩
  · unfold CheckedAddress
    rw [target116056]
    exact ⟨move116056, price50482⟩
  · unfold CheckedAddress
    rw [target116057]
    exact ⟨move116057, price50487⟩
  · unfold CheckedAddress
    rw [target116058]
    exact ⟨move116058, price50487⟩
  · unfold CheckedAddress
    rw [target116059]
    exact ⟨move116059, price50487⟩
  · unfold CheckedAddress
    rw [target116060]
    exact ⟨move116060, price50487⟩
  · unfold CheckedAddress
    rw [target116061]
    exact ⟨move116061, price50485⟩
  · unfold CheckedAddress
    rw [target116062]
    exact ⟨move116062, price50485⟩

end Levine.RankThreeLowCharts.Chart1520
