import Levine.RankThreeLowCharts.Chart1514SharedShards.Input
import Levine.RankThreeLowCharts.Chart1514SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart1514SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart1514SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart1514SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart1514SharedShards.Prices017

namespace Levine.RankThreeLowCharts.Chart1514
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move115595 : moveTest 115595 = true := by kernel_check_true
private theorem target115595 : target (flat 115595) = 50478 := of_decide_eq_true (by kernel_check_true)

private theorem move115596 : moveTest 115596 = true := by kernel_check_true
private theorem target115596 : target (flat 115596) = 50478 := of_decide_eq_true (by kernel_check_true)

private theorem move115597 : moveTest 115597 = true := by kernel_check_true
private theorem target115597 : target (flat 115597) = 50445 := of_decide_eq_true (by kernel_check_true)

private theorem move115598 : moveTest 115598 = true := by kernel_check_true
private theorem target115598 : target (flat 115598) = 50470 := of_decide_eq_true (by kernel_check_true)

private theorem move115599 : moveTest 115599 = true := by kernel_check_true
private theorem target115599 : target (flat 115599) = 50470 := of_decide_eq_true (by kernel_check_true)

private theorem move115600 : moveTest 115600 = true := by kernel_check_true
private theorem target115600 : target (flat 115600) = 50470 := of_decide_eq_true (by kernel_check_true)

private theorem move115601 : moveTest 115601 = true := by kernel_check_true
private theorem target115601 : target (flat 115601) = 50462 := of_decide_eq_true (by kernel_check_true)

private theorem move115602 : moveTest 115602 = true := by kernel_check_true
private theorem target115602 : target (flat 115602) = 50466 := of_decide_eq_true (by kernel_check_true)

theorem moves0 (a : ℕ) (lo : 115595 ≤ a) (hi : a < 115603) :
    CheckedAddress a := by
  have choice : a = 115595 ∨ a = 115596 ∨ a = 115597 ∨ a = 115598 ∨ a = 115599 ∨ a = 115600 ∨ a = 115601 ∨ a = 115602 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target115595]
    exact ⟨move115595, price50478⟩
  · unfold CheckedAddress
    rw [target115596]
    exact ⟨move115596, price50478⟩
  · unfold CheckedAddress
    rw [target115597]
    exact ⟨move115597, price50445⟩
  · unfold CheckedAddress
    rw [target115598]
    exact ⟨move115598, price50470⟩
  · unfold CheckedAddress
    rw [target115599]
    exact ⟨move115599, price50470⟩
  · unfold CheckedAddress
    rw [target115600]
    exact ⟨move115600, price50470⟩
  · unfold CheckedAddress
    rw [target115601]
    exact ⟨move115601, price50462⟩
  · unfold CheckedAddress
    rw [target115602]
    exact ⟨move115602, price50466⟩

end Levine.RankThreeLowCharts.Chart1514
