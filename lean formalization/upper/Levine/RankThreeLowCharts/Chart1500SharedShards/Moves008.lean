import Levine.RankThreeLowCharts.Chart1500SharedShards.Input
import Levine.RankThreeLowCharts.Chart1500SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart1500SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart1500SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart1500SharedShards.Prices015
import Levine.RankThreeLowCharts.Chart1500SharedShards.Prices019
import Levine.RankThreeLowCharts.Chart1500SharedShards.Prices020

namespace Levine.RankThreeLowCharts.Chart1500
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move115561 : moveTest 115561 = true := by kernel_check_true
private theorem target115561 : target (flat 115561) = 50402 := of_decide_eq_true (by kernel_check_true)

private theorem move115562 : moveTest 115562 = true := by kernel_check_true
private theorem target115562 : target (flat 115562) = 50418 := of_decide_eq_true (by kernel_check_true)

private theorem move115563 : moveTest 115563 = true := by kernel_check_true
private theorem target115563 : target (flat 115563) = 50427 := of_decide_eq_true (by kernel_check_true)

private theorem move115564 : moveTest 115564 = true := by kernel_check_true
private theorem target115564 : target (flat 115564) = 50425 := of_decide_eq_true (by kernel_check_true)

private theorem move115565 : moveTest 115565 = true := by kernel_check_true
private theorem target115565 : target (flat 115565) = 50394 := of_decide_eq_true (by kernel_check_true)

private theorem move115566 : moveTest 115566 = true := by kernel_check_true
private theorem target115566 : target (flat 115566) = 50394 := of_decide_eq_true (by kernel_check_true)

private theorem move115567 : moveTest 115567 = true := by kernel_check_true
private theorem target115567 : target (flat 115567) = 50388 := of_decide_eq_true (by kernel_check_true)

private theorem move115568 : moveTest 115568 = true := by kernel_check_true
private theorem target115568 : target (flat 115568) = 50393 := of_decide_eq_true (by kernel_check_true)

theorem moves8 (a : ℕ) (lo : 115561 ≤ a) (hi : a < 115569) :
    CheckedAddress a := by
  have choice : a = 115561 ∨ a = 115562 ∨ a = 115563 ∨ a = 115564 ∨ a = 115565 ∨ a = 115566 ∨ a = 115567 ∨ a = 115568 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target115561]
    exact ⟨move115561, price50402⟩
  · unfold CheckedAddress
    rw [target115562]
    exact ⟨move115562, price50418⟩
  · unfold CheckedAddress
    rw [target115563]
    exact ⟨move115563, price50427⟩
  · unfold CheckedAddress
    rw [target115564]
    exact ⟨move115564, price50425⟩
  · unfold CheckedAddress
    rw [target115565]
    exact ⟨move115565, price50394⟩
  · unfold CheckedAddress
    rw [target115566]
    exact ⟨move115566, price50394⟩
  · unfold CheckedAddress
    rw [target115567]
    exact ⟨move115567, price50388⟩
  · unfold CheckedAddress
    rw [target115568]
    exact ⟨move115568, price50393⟩

end Levine.RankThreeLowCharts.Chart1500
