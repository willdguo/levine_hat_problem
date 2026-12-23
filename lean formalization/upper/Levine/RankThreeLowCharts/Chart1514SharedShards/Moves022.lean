import Levine.RankThreeLowCharts.Chart1514SharedShards.Input
import Levine.RankThreeLowCharts.Chart1514SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart1514SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart1514SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart1514SharedShards.Prices016
import Levine.RankThreeLowCharts.Chart1514SharedShards.Prices017

namespace Levine.RankThreeLowCharts.Chart1514
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move115771 : moveTest 115771 = true := by kernel_check_true
private theorem target115771 : target (flat 115771) = 50471 := of_decide_eq_true (by kernel_check_true)

private theorem move115772 : moveTest 115772 = true := by kernel_check_true
private theorem target115772 : target (flat 115772) = 50477 := of_decide_eq_true (by kernel_check_true)

private theorem move115773 : moveTest 115773 = true := by kernel_check_true
private theorem target115773 : target (flat 115773) = 50476 := of_decide_eq_true (by kernel_check_true)

private theorem move115774 : moveTest 115774 = true := by kernel_check_true
private theorem target115774 : target (flat 115774) = 50447 := of_decide_eq_true (by kernel_check_true)

private theorem move115775 : moveTest 115775 = true := by kernel_check_true
private theorem target115775 : target (flat 115775) = 50471 := of_decide_eq_true (by kernel_check_true)

private theorem move115776 : moveTest 115776 = true := by kernel_check_true
private theorem target115776 : target (flat 115776) = 50471 := of_decide_eq_true (by kernel_check_true)

private theorem move115777 : moveTest 115777 = true := by kernel_check_true
private theorem target115777 : target (flat 115777) = 50466 := of_decide_eq_true (by kernel_check_true)

private theorem move115778 : moveTest 115778 = true := by kernel_check_true
private theorem target115778 : target (flat 115778) = 50466 := of_decide_eq_true (by kernel_check_true)

theorem moves22 (a : ℕ) (lo : 115771 ≤ a) (hi : a < 115779) :
    CheckedAddress a := by
  have choice : a = 115771 ∨ a = 115772 ∨ a = 115773 ∨ a = 115774 ∨ a = 115775 ∨ a = 115776 ∨ a = 115777 ∨ a = 115778 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target115771]
    exact ⟨move115771, price50471⟩
  · unfold CheckedAddress
    rw [target115772]
    exact ⟨move115772, price50477⟩
  · unfold CheckedAddress
    rw [target115773]
    exact ⟨move115773, price50476⟩
  · unfold CheckedAddress
    rw [target115774]
    exact ⟨move115774, price50447⟩
  · unfold CheckedAddress
    rw [target115775]
    exact ⟨move115775, price50471⟩
  · unfold CheckedAddress
    rw [target115776]
    exact ⟨move115776, price50471⟩
  · unfold CheckedAddress
    rw [target115777]
    exact ⟨move115777, price50466⟩
  · unfold CheckedAddress
    rw [target115778]
    exact ⟨move115778, price50466⟩

end Levine.RankThreeLowCharts.Chart1514
