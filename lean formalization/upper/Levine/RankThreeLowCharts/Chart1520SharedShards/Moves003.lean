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

private theorem move115887 : moveTest 115887 = true := by kernel_check_true
private theorem target115887 : target (flat 115887) = 50485 := of_decide_eq_true (by kernel_check_true)

private theorem move115888 : moveTest 115888 = true := by kernel_check_true
private theorem target115888 : target (flat 115888) = 50487 := of_decide_eq_true (by kernel_check_true)

private theorem move115889 : moveTest 115889 = true := by kernel_check_true
private theorem target115889 : target (flat 115889) = 50487 := of_decide_eq_true (by kernel_check_true)

private theorem move115890 : moveTest 115890 = true := by kernel_check_true
private theorem target115890 : target (flat 115890) = 50487 := of_decide_eq_true (by kernel_check_true)

private theorem move115891 : moveTest 115891 = true := by kernel_check_true
private theorem target115891 : target (flat 115891) = 50487 := of_decide_eq_true (by kernel_check_true)

private theorem move115892 : moveTest 115892 = true := by kernel_check_true
private theorem target115892 : target (flat 115892) = 50482 := of_decide_eq_true (by kernel_check_true)

private theorem move115893 : moveTest 115893 = true := by kernel_check_true
private theorem target115893 : target (flat 115893) = 50482 := of_decide_eq_true (by kernel_check_true)

private theorem move115894 : moveTest 115894 = true := by kernel_check_true
private theorem target115894 : target (flat 115894) = 50482 := of_decide_eq_true (by kernel_check_true)


theorem moves3 (a : ℕ) (lo : 115887 ≤ a) (hi : a < 115895) :
    CheckedAddress a := by
  have choice : a = 115887 ∨ a = 115888 ∨ a = 115889 ∨ a = 115890 ∨ a = 115891 ∨ a = 115892 ∨ a = 115893 ∨ a = 115894 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target115887]
    exact ⟨move115887, price50485⟩
  · unfold CheckedAddress
    rw [target115888]
    exact ⟨move115888, price50487⟩
  · unfold CheckedAddress
    rw [target115889]
    exact ⟨move115889, price50487⟩
  · unfold CheckedAddress
    rw [target115890]
    exact ⟨move115890, price50487⟩
  · unfold CheckedAddress
    rw [target115891]
    exact ⟨move115891, price50487⟩
  · unfold CheckedAddress
    rw [target115892]
    exact ⟨move115892, price50482⟩
  · unfold CheckedAddress
    rw [target115893]
    exact ⟨move115893, price50482⟩
  · unfold CheckedAddress
    rw [target115894]
    exact ⟨move115894, price50482⟩

end Levine.RankThreeLowCharts.Chart1520
