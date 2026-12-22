import Levine.RankThreeLowCharts.Chart1520SharedShards.Input
import Levine.RankThreeLowCharts.Chart1520SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart1520SharedShards.Prices003

namespace Levine.RankThreeLowCharts.Chart1520
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move115967 : moveTest 115967 = true := by kernel_check_true
private theorem target115967 : target (flat 115967) = 50488 := of_decide_eq_true (by kernel_check_true)

private theorem move115968 : moveTest 115968 = true := by kernel_check_true
private theorem target115968 : target (flat 115968) = 50488 := of_decide_eq_true (by kernel_check_true)

private theorem move115969 : moveTest 115969 = true := by kernel_check_true
private theorem target115969 : target (flat 115969) = 50486 := of_decide_eq_true (by kernel_check_true)

private theorem move115970 : moveTest 115970 = true := by kernel_check_true
private theorem target115970 : target (flat 115970) = 50488 := of_decide_eq_true (by kernel_check_true)

private theorem move115971 : moveTest 115971 = true := by kernel_check_true
private theorem target115971 : target (flat 115971) = 50488 := of_decide_eq_true (by kernel_check_true)

private theorem move115972 : moveTest 115972 = true := by kernel_check_true
private theorem target115972 : target (flat 115972) = 50486 := of_decide_eq_true (by kernel_check_true)

private theorem move115973 : moveTest 115973 = true := by kernel_check_true
private theorem target115973 : target (flat 115973) = 50488 := of_decide_eq_true (by kernel_check_true)

private theorem move115974 : moveTest 115974 = true := by kernel_check_true
private theorem target115974 : target (flat 115974) = 50488 := of_decide_eq_true (by kernel_check_true)


theorem moves13 (a : ℕ) (lo : 115967 ≤ a) (hi : a < 115975) :
    CheckedAddress a := by
  have choice : a = 115967 ∨ a = 115968 ∨ a = 115969 ∨ a = 115970 ∨ a = 115971 ∨ a = 115972 ∨ a = 115973 ∨ a = 115974 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target115967]
    exact ⟨move115967, price50488⟩
  · unfold CheckedAddress
    rw [target115968]
    exact ⟨move115968, price50488⟩
  · unfold CheckedAddress
    rw [target115969]
    exact ⟨move115969, price50486⟩
  · unfold CheckedAddress
    rw [target115970]
    exact ⟨move115970, price50488⟩
  · unfold CheckedAddress
    rw [target115971]
    exact ⟨move115971, price50488⟩
  · unfold CheckedAddress
    rw [target115972]
    exact ⟨move115972, price50486⟩
  · unfold CheckedAddress
    rw [target115973]
    exact ⟨move115973, price50488⟩
  · unfold CheckedAddress
    rw [target115974]
    exact ⟨move115974, price50488⟩

end Levine.RankThreeLowCharts.Chart1520
