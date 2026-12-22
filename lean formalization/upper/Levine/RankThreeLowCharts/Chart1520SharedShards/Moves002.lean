import Levine.RankThreeLowCharts.Chart1520SharedShards.Input
import Levine.RankThreeLowCharts.Chart1520SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart1520SharedShards.Prices002

namespace Levine.RankThreeLowCharts.Chart1520
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move115879 : moveTest 115879 = true := by kernel_check_true
private theorem target115879 : target (flat 115879) = 50485 := of_decide_eq_true (by kernel_check_true)

private theorem move115880 : moveTest 115880 = true := by kernel_check_true
private theorem target115880 : target (flat 115880) = 50487 := of_decide_eq_true (by kernel_check_true)

private theorem move115881 : moveTest 115881 = true := by kernel_check_true
private theorem target115881 : target (flat 115881) = 50487 := of_decide_eq_true (by kernel_check_true)

private theorem move115882 : moveTest 115882 = true := by kernel_check_true
private theorem target115882 : target (flat 115882) = 50487 := of_decide_eq_true (by kernel_check_true)

private theorem move115883 : moveTest 115883 = true := by kernel_check_true
private theorem target115883 : target (flat 115883) = 50487 := of_decide_eq_true (by kernel_check_true)

private theorem move115884 : moveTest 115884 = true := by kernel_check_true
private theorem target115884 : target (flat 115884) = 50485 := of_decide_eq_true (by kernel_check_true)

private theorem move115885 : moveTest 115885 = true := by kernel_check_true
private theorem target115885 : target (flat 115885) = 50485 := of_decide_eq_true (by kernel_check_true)

private theorem move115886 : moveTest 115886 = true := by kernel_check_true
private theorem target115886 : target (flat 115886) = 50485 := of_decide_eq_true (by kernel_check_true)


theorem moves2 (a : ℕ) (lo : 115879 ≤ a) (hi : a < 115887) :
    CheckedAddress a := by
  have choice : a = 115879 ∨ a = 115880 ∨ a = 115881 ∨ a = 115882 ∨ a = 115883 ∨ a = 115884 ∨ a = 115885 ∨ a = 115886 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target115879]
    exact ⟨move115879, price50485⟩
  · unfold CheckedAddress
    rw [target115880]
    exact ⟨move115880, price50487⟩
  · unfold CheckedAddress
    rw [target115881]
    exact ⟨move115881, price50487⟩
  · unfold CheckedAddress
    rw [target115882]
    exact ⟨move115882, price50487⟩
  · unfold CheckedAddress
    rw [target115883]
    exact ⟨move115883, price50487⟩
  · unfold CheckedAddress
    rw [target115884]
    exact ⟨move115884, price50485⟩
  · unfold CheckedAddress
    rw [target115885]
    exact ⟨move115885, price50485⟩
  · unfold CheckedAddress
    rw [target115886]
    exact ⟨move115886, price50485⟩

end Levine.RankThreeLowCharts.Chart1520
