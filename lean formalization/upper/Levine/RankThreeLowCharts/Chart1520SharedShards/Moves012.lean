import Levine.RankThreeLowCharts.Chart1520SharedShards.Input
import Levine.RankThreeLowCharts.Chart1520SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart1520SharedShards.Prices003

namespace Levine.RankThreeLowCharts.Chart1520
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move115959 : moveTest 115959 = true := by kernel_check_true
private theorem target115959 : target (flat 115959) = 50488 := of_decide_eq_true (by kernel_check_true)

private theorem move115960 : moveTest 115960 = true := by kernel_check_true
private theorem target115960 : target (flat 115960) = 50486 := of_decide_eq_true (by kernel_check_true)

private theorem move115961 : moveTest 115961 = true := by kernel_check_true
private theorem target115961 : target (flat 115961) = 50488 := of_decide_eq_true (by kernel_check_true)

private theorem move115962 : moveTest 115962 = true := by kernel_check_true
private theorem target115962 : target (flat 115962) = 50488 := of_decide_eq_true (by kernel_check_true)

private theorem move115963 : moveTest 115963 = true := by kernel_check_true
private theorem target115963 : target (flat 115963) = 50488 := of_decide_eq_true (by kernel_check_true)

private theorem move115964 : moveTest 115964 = true := by kernel_check_true
private theorem target115964 : target (flat 115964) = 50486 := of_decide_eq_true (by kernel_check_true)

private theorem move115965 : moveTest 115965 = true := by kernel_check_true
private theorem target115965 : target (flat 115965) = 50488 := of_decide_eq_true (by kernel_check_true)

private theorem move115966 : moveTest 115966 = true := by kernel_check_true
private theorem target115966 : target (flat 115966) = 50486 := of_decide_eq_true (by kernel_check_true)


theorem moves12 (a : ℕ) (lo : 115959 ≤ a) (hi : a < 115967) :
    CheckedAddress a := by
  have choice : a = 115959 ∨ a = 115960 ∨ a = 115961 ∨ a = 115962 ∨ a = 115963 ∨ a = 115964 ∨ a = 115965 ∨ a = 115966 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target115959]
    exact ⟨move115959, price50488⟩
  · unfold CheckedAddress
    rw [target115960]
    exact ⟨move115960, price50486⟩
  · unfold CheckedAddress
    rw [target115961]
    exact ⟨move115961, price50488⟩
  · unfold CheckedAddress
    rw [target115962]
    exact ⟨move115962, price50488⟩
  · unfold CheckedAddress
    rw [target115963]
    exact ⟨move115963, price50488⟩
  · unfold CheckedAddress
    rw [target115964]
    exact ⟨move115964, price50486⟩
  · unfold CheckedAddress
    rw [target115965]
    exact ⟨move115965, price50488⟩
  · unfold CheckedAddress
    rw [target115966]
    exact ⟨move115966, price50486⟩

end Levine.RankThreeLowCharts.Chart1520
