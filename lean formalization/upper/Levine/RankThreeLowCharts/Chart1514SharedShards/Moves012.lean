import Levine.RankThreeLowCharts.Chart1514SharedShards.Input
import Levine.RankThreeLowCharts.Chart1514SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart1514SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart1514SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart1514SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart1514SharedShards.Prices016
import Levine.RankThreeLowCharts.Chart1514SharedShards.Prices017

namespace Levine.RankThreeLowCharts.Chart1514
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move115691 : moveTest 115691 = true := by kernel_check_true
private theorem target115691 : target (flat 115691) = 50476 := of_decide_eq_true (by kernel_check_true)

private theorem move115692 : moveTest 115692 = true := by kernel_check_true
private theorem target115692 : target (flat 115692) = 50477 := of_decide_eq_true (by kernel_check_true)

private theorem move115693 : moveTest 115693 = true := by kernel_check_true
private theorem target115693 : target (flat 115693) = 50467 := of_decide_eq_true (by kernel_check_true)

private theorem move115694 : moveTest 115694 = true := by kernel_check_true
private theorem target115694 : target (flat 115694) = 50463 := of_decide_eq_true (by kernel_check_true)

private theorem move115695 : moveTest 115695 = true := by kernel_check_true
private theorem target115695 : target (flat 115695) = 50471 := of_decide_eq_true (by kernel_check_true)

private theorem move115696 : moveTest 115696 = true := by kernel_check_true
private theorem target115696 : target (flat 115696) = 50477 := of_decide_eq_true (by kernel_check_true)

private theorem move115697 : moveTest 115697 = true := by kernel_check_true
private theorem target115697 : target (flat 115697) = 50476 := of_decide_eq_true (by kernel_check_true)

private theorem move115698 : moveTest 115698 = true := by kernel_check_true
private theorem target115698 : target (flat 115698) = 50447 := of_decide_eq_true (by kernel_check_true)

theorem moves12 (a : ℕ) (lo : 115691 ≤ a) (hi : a < 115699) :
    CheckedAddress a := by
  have choice : a = 115691 ∨ a = 115692 ∨ a = 115693 ∨ a = 115694 ∨ a = 115695 ∨ a = 115696 ∨ a = 115697 ∨ a = 115698 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target115691]
    exact ⟨move115691, price50476⟩
  · unfold CheckedAddress
    rw [target115692]
    exact ⟨move115692, price50477⟩
  · unfold CheckedAddress
    rw [target115693]
    exact ⟨move115693, price50467⟩
  · unfold CheckedAddress
    rw [target115694]
    exact ⟨move115694, price50463⟩
  · unfold CheckedAddress
    rw [target115695]
    exact ⟨move115695, price50471⟩
  · unfold CheckedAddress
    rw [target115696]
    exact ⟨move115696, price50477⟩
  · unfold CheckedAddress
    rw [target115697]
    exact ⟨move115697, price50476⟩
  · unfold CheckedAddress
    rw [target115698]
    exact ⟨move115698, price50447⟩

end Levine.RankThreeLowCharts.Chart1514
