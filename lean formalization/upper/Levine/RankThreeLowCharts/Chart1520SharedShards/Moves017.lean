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

private theorem move115999 : moveTest 115999 = true := by kernel_check_true
private theorem target115999 : target (flat 115999) = 50485 := of_decide_eq_true (by kernel_check_true)

private theorem move116000 : moveTest 116000 = true := by kernel_check_true
private theorem target116000 : target (flat 116000) = 50482 := of_decide_eq_true (by kernel_check_true)

private theorem move116001 : moveTest 116001 = true := by kernel_check_true
private theorem target116001 : target (flat 116001) = 50482 := of_decide_eq_true (by kernel_check_true)

private theorem move116002 : moveTest 116002 = true := by kernel_check_true
private theorem target116002 : target (flat 116002) = 50482 := of_decide_eq_true (by kernel_check_true)

private theorem move116003 : moveTest 116003 = true := by kernel_check_true
private theorem target116003 : target (flat 116003) = 50487 := of_decide_eq_true (by kernel_check_true)

private theorem move116004 : moveTest 116004 = true := by kernel_check_true
private theorem target116004 : target (flat 116004) = 50487 := of_decide_eq_true (by kernel_check_true)

private theorem move116005 : moveTest 116005 = true := by kernel_check_true
private theorem target116005 : target (flat 116005) = 50485 := of_decide_eq_true (by kernel_check_true)

private theorem move116006 : moveTest 116006 = true := by kernel_check_true
private theorem target116006 : target (flat 116006) = 50485 := of_decide_eq_true (by kernel_check_true)


theorem moves17 (a : ℕ) (lo : 115999 ≤ a) (hi : a < 116007) :
    CheckedAddress a := by
  have choice : a = 115999 ∨ a = 116000 ∨ a = 116001 ∨ a = 116002 ∨ a = 116003 ∨ a = 116004 ∨ a = 116005 ∨ a = 116006 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target115999]
    exact ⟨move115999, price50485⟩
  · unfold CheckedAddress
    rw [target116000]
    exact ⟨move116000, price50482⟩
  · unfold CheckedAddress
    rw [target116001]
    exact ⟨move116001, price50482⟩
  · unfold CheckedAddress
    rw [target116002]
    exact ⟨move116002, price50482⟩
  · unfold CheckedAddress
    rw [target116003]
    exact ⟨move116003, price50487⟩
  · unfold CheckedAddress
    rw [target116004]
    exact ⟨move116004, price50487⟩
  · unfold CheckedAddress
    rw [target116005]
    exact ⟨move116005, price50485⟩
  · unfold CheckedAddress
    rw [target116006]
    exact ⟨move116006, price50485⟩

end Levine.RankThreeLowCharts.Chart1520
