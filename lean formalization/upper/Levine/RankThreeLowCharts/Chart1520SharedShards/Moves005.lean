import Levine.RankThreeLowCharts.Chart1520SharedShards.Input
import Levine.RankThreeLowCharts.Chart1520SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart1520SharedShards.Prices003

namespace Levine.RankThreeLowCharts.Chart1520
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move115903 : moveTest 115903 = true := by kernel_check_true
private theorem target115903 : target (flat 115903) = 50487 := of_decide_eq_true (by kernel_check_true)

private theorem move115904 : moveTest 115904 = true := by kernel_check_true
private theorem target115904 : target (flat 115904) = 50487 := of_decide_eq_true (by kernel_check_true)

private theorem move115905 : moveTest 115905 = true := by kernel_check_true
private theorem target115905 : target (flat 115905) = 50486 := of_decide_eq_true (by kernel_check_true)

private theorem move115906 : moveTest 115906 = true := by kernel_check_true
private theorem target115906 : target (flat 115906) = 50488 := of_decide_eq_true (by kernel_check_true)

private theorem move115907 : moveTest 115907 = true := by kernel_check_true
private theorem target115907 : target (flat 115907) = 50488 := of_decide_eq_true (by kernel_check_true)

private theorem move115908 : moveTest 115908 = true := by kernel_check_true
private theorem target115908 : target (flat 115908) = 50488 := of_decide_eq_true (by kernel_check_true)

private theorem move115909 : moveTest 115909 = true := by kernel_check_true
private theorem target115909 : target (flat 115909) = 50486 := of_decide_eq_true (by kernel_check_true)

private theorem move115910 : moveTest 115910 = true := by kernel_check_true
private theorem target115910 : target (flat 115910) = 50488 := of_decide_eq_true (by kernel_check_true)


theorem moves5 (a : ℕ) (lo : 115903 ≤ a) (hi : a < 115911) :
    CheckedAddress a := by
  have choice : a = 115903 ∨ a = 115904 ∨ a = 115905 ∨ a = 115906 ∨ a = 115907 ∨ a = 115908 ∨ a = 115909 ∨ a = 115910 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target115903]
    exact ⟨move115903, price50487⟩
  · unfold CheckedAddress
    rw [target115904]
    exact ⟨move115904, price50487⟩
  · unfold CheckedAddress
    rw [target115905]
    exact ⟨move115905, price50486⟩
  · unfold CheckedAddress
    rw [target115906]
    exact ⟨move115906, price50488⟩
  · unfold CheckedAddress
    rw [target115907]
    exact ⟨move115907, price50488⟩
  · unfold CheckedAddress
    rw [target115908]
    exact ⟨move115908, price50488⟩
  · unfold CheckedAddress
    rw [target115909]
    exact ⟨move115909, price50486⟩
  · unfold CheckedAddress
    rw [target115910]
    exact ⟨move115910, price50488⟩

end Levine.RankThreeLowCharts.Chart1520
