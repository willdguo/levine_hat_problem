import Levine.RankThreeLowCharts.Chart1514SharedShards.Input
import Levine.RankThreeLowCharts.Chart1514SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart1514SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart1514SharedShards.Prices004

namespace Levine.RankThreeLowCharts.Chart1514
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move115827 : moveTest 115827 = true := by kernel_check_true
private theorem target115827 : target (flat 115827) = 50450 := of_decide_eq_true (by kernel_check_true)

private theorem move115828 : moveTest 115828 = true := by kernel_check_true
private theorem target115828 : target (flat 115828) = 50452 := of_decide_eq_true (by kernel_check_true)

private theorem move115829 : moveTest 115829 = true := by kernel_check_true
private theorem target115829 : target (flat 115829) = 50448 := of_decide_eq_true (by kernel_check_true)

private theorem move115830 : moveTest 115830 = true := by kernel_check_true
private theorem target115830 : target (flat 115830) = 50451 := of_decide_eq_true (by kernel_check_true)

private theorem move115831 : moveTest 115831 = true := by kernel_check_true
private theorem target115831 : target (flat 115831) = 50450 := of_decide_eq_true (by kernel_check_true)

private theorem move115832 : moveTest 115832 = true := by kernel_check_true
private theorem target115832 : target (flat 115832) = 50452 := of_decide_eq_true (by kernel_check_true)

private theorem move115833 : moveTest 115833 = true := by kernel_check_true
private theorem target115833 : target (flat 115833) = 50448 := of_decide_eq_true (by kernel_check_true)

private theorem move115834 : moveTest 115834 = true := by kernel_check_true
private theorem target115834 : target (flat 115834) = 50452 := of_decide_eq_true (by kernel_check_true)

theorem moves29 (a : ℕ) (lo : 115827 ≤ a) (hi : a < 115835) :
    CheckedAddress a := by
  have choice : a = 115827 ∨ a = 115828 ∨ a = 115829 ∨ a = 115830 ∨ a = 115831 ∨ a = 115832 ∨ a = 115833 ∨ a = 115834 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target115827]
    exact ⟨move115827, price50450⟩
  · unfold CheckedAddress
    rw [target115828]
    exact ⟨move115828, price50452⟩
  · unfold CheckedAddress
    rw [target115829]
    exact ⟨move115829, price50448⟩
  · unfold CheckedAddress
    rw [target115830]
    exact ⟨move115830, price50451⟩
  · unfold CheckedAddress
    rw [target115831]
    exact ⟨move115831, price50450⟩
  · unfold CheckedAddress
    rw [target115832]
    exact ⟨move115832, price50452⟩
  · unfold CheckedAddress
    rw [target115833]
    exact ⟨move115833, price50448⟩
  · unfold CheckedAddress
    rw [target115834]
    exact ⟨move115834, price50452⟩

end Levine.RankThreeLowCharts.Chart1514
