import Levine.RankThreeLowCharts.Chart428SharedShards.Input
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices013

namespace Levine.RankThreeLowCharts.Chart428
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move68523 : moveTest 68523 = true := by kernel_check_true
private theorem target68523 : target (flat 68523) = 24101 := of_decide_eq_true (by kernel_check_true)

private theorem move68524 : moveTest 68524 = true := by kernel_check_true
private theorem target68524 : target (flat 68524) = 24105 := of_decide_eq_true (by kernel_check_true)

private theorem move68525 : moveTest 68525 = true := by kernel_check_true
private theorem target68525 : target (flat 68525) = 24105 := of_decide_eq_true (by kernel_check_true)

private theorem move68526 : moveTest 68526 = true := by kernel_check_true
private theorem target68526 : target (flat 68526) = 24101 := of_decide_eq_true (by kernel_check_true)

private theorem move68527 : moveTest 68527 = true := by kernel_check_true
private theorem target68527 : target (flat 68527) = 24103 := of_decide_eq_true (by kernel_check_true)

private theorem move68528 : moveTest 68528 = true := by kernel_check_true
private theorem target68528 : target (flat 68528) = 24104 := of_decide_eq_true (by kernel_check_true)

private theorem move68529 : moveTest 68529 = true := by kernel_check_true
private theorem target68529 : target (flat 68529) = 24103 := of_decide_eq_true (by kernel_check_true)

private theorem move68530 : moveTest 68530 = true := by kernel_check_true
private theorem target68530 : target (flat 68530) = 24104 := of_decide_eq_true (by kernel_check_true)

theorem moves66 (a : ℕ) (lo : 68523 ≤ a) (hi : a < 68531) :
    CheckedAddress a := by
  have choice : a = 68523 ∨ a = 68524 ∨ a = 68525 ∨ a = 68526 ∨ a = 68527 ∨ a = 68528 ∨ a = 68529 ∨ a = 68530 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target68523]
    exact ⟨move68523, price24101⟩
  · unfold CheckedAddress
    rw [target68524]
    exact ⟨move68524, price24105⟩
  · unfold CheckedAddress
    rw [target68525]
    exact ⟨move68525, price24105⟩
  · unfold CheckedAddress
    rw [target68526]
    exact ⟨move68526, price24101⟩
  · unfold CheckedAddress
    rw [target68527]
    exact ⟨move68527, price24103⟩
  · unfold CheckedAddress
    rw [target68528]
    exact ⟨move68528, price24104⟩
  · unfold CheckedAddress
    rw [target68529]
    exact ⟨move68529, price24103⟩
  · unfold CheckedAddress
    rw [target68530]
    exact ⟨move68530, price24104⟩

end Levine.RankThreeLowCharts.Chart428
