import Levine.RankThreeLowCharts.Chart1520SharedShards.Input
import Levine.RankThreeLowCharts.Chart1520SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart1520SharedShards.Prices002

namespace Levine.RankThreeLowCharts.Chart1520
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move115895 : moveTest 115895 = true := by kernel_check_true
private theorem target115895 : target (flat 115895) = 50483 := of_decide_eq_true (by kernel_check_true)

private theorem move115896 : moveTest 115896 = true := by kernel_check_true
private theorem target115896 : target (flat 115896) = 50483 := of_decide_eq_true (by kernel_check_true)

private theorem move115897 : moveTest 115897 = true := by kernel_check_true
private theorem target115897 : target (flat 115897) = 50483 := of_decide_eq_true (by kernel_check_true)

private theorem move115898 : moveTest 115898 = true := by kernel_check_true
private theorem target115898 : target (flat 115898) = 50483 := of_decide_eq_true (by kernel_check_true)

private theorem move115899 : moveTest 115899 = true := by kernel_check_true
private theorem target115899 : target (flat 115899) = 50483 := of_decide_eq_true (by kernel_check_true)

private theorem move115900 : moveTest 115900 = true := by kernel_check_true
private theorem target115900 : target (flat 115900) = 50483 := of_decide_eq_true (by kernel_check_true)

private theorem move115901 : moveTest 115901 = true := by kernel_check_true
private theorem target115901 : target (flat 115901) = 50487 := of_decide_eq_true (by kernel_check_true)

private theorem move115902 : moveTest 115902 = true := by kernel_check_true
private theorem target115902 : target (flat 115902) = 50487 := of_decide_eq_true (by kernel_check_true)


theorem moves4 (a : ℕ) (lo : 115895 ≤ a) (hi : a < 115903) :
    CheckedAddress a := by
  have choice : a = 115895 ∨ a = 115896 ∨ a = 115897 ∨ a = 115898 ∨ a = 115899 ∨ a = 115900 ∨ a = 115901 ∨ a = 115902 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target115895]
    exact ⟨move115895, price50483⟩
  · unfold CheckedAddress
    rw [target115896]
    exact ⟨move115896, price50483⟩
  · unfold CheckedAddress
    rw [target115897]
    exact ⟨move115897, price50483⟩
  · unfold CheckedAddress
    rw [target115898]
    exact ⟨move115898, price50483⟩
  · unfold CheckedAddress
    rw [target115899]
    exact ⟨move115899, price50483⟩
  · unfold CheckedAddress
    rw [target115900]
    exact ⟨move115900, price50483⟩
  · unfold CheckedAddress
    rw [target115901]
    exact ⟨move115901, price50487⟩
  · unfold CheckedAddress
    rw [target115902]
    exact ⟨move115902, price50487⟩

end Levine.RankThreeLowCharts.Chart1520
