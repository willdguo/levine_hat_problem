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

private theorem move115991 : moveTest 115991 = true := by kernel_check_true
private theorem target115991 : target (flat 115991) = 50483 := of_decide_eq_true (by kernel_check_true)

private theorem move115992 : moveTest 115992 = true := by kernel_check_true
private theorem target115992 : target (flat 115992) = 50487 := of_decide_eq_true (by kernel_check_true)

private theorem move115993 : moveTest 115993 = true := by kernel_check_true
private theorem target115993 : target (flat 115993) = 50487 := of_decide_eq_true (by kernel_check_true)

private theorem move115994 : moveTest 115994 = true := by kernel_check_true
private theorem target115994 : target (flat 115994) = 50487 := of_decide_eq_true (by kernel_check_true)

private theorem move115995 : moveTest 115995 = true := by kernel_check_true
private theorem target115995 : target (flat 115995) = 50487 := of_decide_eq_true (by kernel_check_true)

private theorem move115996 : moveTest 115996 = true := by kernel_check_true
private theorem target115996 : target (flat 115996) = 50487 := of_decide_eq_true (by kernel_check_true)

private theorem move115997 : moveTest 115997 = true := by kernel_check_true
private theorem target115997 : target (flat 115997) = 50487 := of_decide_eq_true (by kernel_check_true)

private theorem move115998 : moveTest 115998 = true := by kernel_check_true
private theorem target115998 : target (flat 115998) = 50485 := of_decide_eq_true (by kernel_check_true)


theorem moves16 (a : ℕ) (lo : 115991 ≤ a) (hi : a < 115999) :
    CheckedAddress a := by
  have choice : a = 115991 ∨ a = 115992 ∨ a = 115993 ∨ a = 115994 ∨ a = 115995 ∨ a = 115996 ∨ a = 115997 ∨ a = 115998 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target115991]
    exact ⟨move115991, price50483⟩
  · unfold CheckedAddress
    rw [target115992]
    exact ⟨move115992, price50487⟩
  · unfold CheckedAddress
    rw [target115993]
    exact ⟨move115993, price50487⟩
  · unfold CheckedAddress
    rw [target115994]
    exact ⟨move115994, price50487⟩
  · unfold CheckedAddress
    rw [target115995]
    exact ⟨move115995, price50487⟩
  · unfold CheckedAddress
    rw [target115996]
    exact ⟨move115996, price50487⟩
  · unfold CheckedAddress
    rw [target115997]
    exact ⟨move115997, price50487⟩
  · unfold CheckedAddress
    rw [target115998]
    exact ⟨move115998, price50485⟩

end Levine.RankThreeLowCharts.Chart1520
