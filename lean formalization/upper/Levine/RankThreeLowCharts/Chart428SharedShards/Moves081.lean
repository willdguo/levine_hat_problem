import Levine.RankThreeLowCharts.Chart428SharedShards.Input
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices015

namespace Levine.RankThreeLowCharts.Chart428
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move68643 : moveTest 68643 = true := by kernel_check_true
private theorem target68643 : target (flat 68643) = 24108 := of_decide_eq_true (by kernel_check_true)

private theorem move68644 : moveTest 68644 = true := by kernel_check_true
private theorem target68644 : target (flat 68644) = 24107 := of_decide_eq_true (by kernel_check_true)

private theorem move68645 : moveTest 68645 = true := by kernel_check_true
private theorem target68645 : target (flat 68645) = 24107 := of_decide_eq_true (by kernel_check_true)

private theorem move68646 : moveTest 68646 = true := by kernel_check_true
private theorem target68646 : target (flat 68646) = 24106 := of_decide_eq_true (by kernel_check_true)

private theorem move68647 : moveTest 68647 = true := by kernel_check_true
private theorem target68647 : target (flat 68647) = 24106 := of_decide_eq_true (by kernel_check_true)

private theorem move68648 : moveTest 68648 = true := by kernel_check_true
private theorem target68648 : target (flat 68648) = 24089 := of_decide_eq_true (by kernel_check_true)

private theorem move68649 : moveTest 68649 = true := by kernel_check_true
private theorem target68649 : target (flat 68649) = 24087 := of_decide_eq_true (by kernel_check_true)

private theorem move68650 : moveTest 68650 = true := by kernel_check_true
private theorem target68650 : target (flat 68650) = 24087 := of_decide_eq_true (by kernel_check_true)

theorem moves81 (a : ℕ) (lo : 68643 ≤ a) (hi : a < 68651) :
    CheckedAddress a := by
  have choice : a = 68643 ∨ a = 68644 ∨ a = 68645 ∨ a = 68646 ∨ a = 68647 ∨ a = 68648 ∨ a = 68649 ∨ a = 68650 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target68643]
    exact ⟨move68643, price24108⟩
  · unfold CheckedAddress
    rw [target68644]
    exact ⟨move68644, price24107⟩
  · unfold CheckedAddress
    rw [target68645]
    exact ⟨move68645, price24107⟩
  · unfold CheckedAddress
    rw [target68646]
    exact ⟨move68646, price24106⟩
  · unfold CheckedAddress
    rw [target68647]
    exact ⟨move68647, price24106⟩
  · unfold CheckedAddress
    rw [target68648]
    exact ⟨move68648, price24089⟩
  · unfold CheckedAddress
    rw [target68649]
    exact ⟨move68649, price24087⟩
  · unfold CheckedAddress
    rw [target68650]
    exact ⟨move68650, price24087⟩

end Levine.RankThreeLowCharts.Chart428
