import Levine.RankThreeLowCharts.Chart1520SharedShards.Input
import Levine.RankThreeLowCharts.Chart1520SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart1520SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart1520SharedShards.Prices003

namespace Levine.RankThreeLowCharts.Chart1520
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move115927 : moveTest 115927 = true := by kernel_check_true
private theorem target115927 : target (flat 115927) = 50484 := of_decide_eq_true (by kernel_check_true)

private theorem move115928 : moveTest 115928 = true := by kernel_check_true
private theorem target115928 : target (flat 115928) = 50484 := of_decide_eq_true (by kernel_check_true)

private theorem move115929 : moveTest 115929 = true := by kernel_check_true
private theorem target115929 : target (flat 115929) = 50486 := of_decide_eq_true (by kernel_check_true)

private theorem move115930 : moveTest 115930 = true := by kernel_check_true
private theorem target115930 : target (flat 115930) = 50488 := of_decide_eq_true (by kernel_check_true)

private theorem move115931 : moveTest 115931 = true := by kernel_check_true
private theorem target115931 : target (flat 115931) = 50488 := of_decide_eq_true (by kernel_check_true)

private theorem move115932 : moveTest 115932 = true := by kernel_check_true
private theorem target115932 : target (flat 115932) = 50487 := of_decide_eq_true (by kernel_check_true)

private theorem move115933 : moveTest 115933 = true := by kernel_check_true
private theorem target115933 : target (flat 115933) = 50487 := of_decide_eq_true (by kernel_check_true)

private theorem move115934 : moveTest 115934 = true := by kernel_check_true
private theorem target115934 : target (flat 115934) = 50485 := of_decide_eq_true (by kernel_check_true)


theorem moves8 (a : ℕ) (lo : 115927 ≤ a) (hi : a < 115935) :
    CheckedAddress a := by
  have choice : a = 115927 ∨ a = 115928 ∨ a = 115929 ∨ a = 115930 ∨ a = 115931 ∨ a = 115932 ∨ a = 115933 ∨ a = 115934 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target115927]
    exact ⟨move115927, price50484⟩
  · unfold CheckedAddress
    rw [target115928]
    exact ⟨move115928, price50484⟩
  · unfold CheckedAddress
    rw [target115929]
    exact ⟨move115929, price50486⟩
  · unfold CheckedAddress
    rw [target115930]
    exact ⟨move115930, price50488⟩
  · unfold CheckedAddress
    rw [target115931]
    exact ⟨move115931, price50488⟩
  · unfold CheckedAddress
    rw [target115932]
    exact ⟨move115932, price50487⟩
  · unfold CheckedAddress
    rw [target115933]
    exact ⟨move115933, price50487⟩
  · unfold CheckedAddress
    rw [target115934]
    exact ⟨move115934, price50485⟩

end Levine.RankThreeLowCharts.Chart1520
