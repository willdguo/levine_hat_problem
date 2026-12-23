import Levine.RankThreeLowCharts.Chart1037SharedShards.Input
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices015

namespace Levine.RankThreeLowCharts.Chart1037
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move106639 : moveTest 106639 = true := by kernel_check_true
private theorem target106639 : target (flat 106639) = 45355 := of_decide_eq_true (by kernel_check_true)

private theorem move106640 : moveTest 106640 = true := by kernel_check_true
private theorem target106640 : target (flat 106640) = 45355 := of_decide_eq_true (by kernel_check_true)

private theorem move106641 : moveTest 106641 = true := by kernel_check_true
private theorem target106641 : target (flat 106641) = 45355 := of_decide_eq_true (by kernel_check_true)

private theorem move106642 : moveTest 106642 = true := by kernel_check_true
private theorem target106642 : target (flat 106642) = 45353 := of_decide_eq_true (by kernel_check_true)

private theorem move106643 : moveTest 106643 = true := by kernel_check_true
private theorem target106643 : target (flat 106643) = 45355 := of_decide_eq_true (by kernel_check_true)

private theorem move106644 : moveTest 106644 = true := by kernel_check_true
private theorem target106644 : target (flat 106644) = 45355 := of_decide_eq_true (by kernel_check_true)

private theorem move106645 : moveTest 106645 = true := by kernel_check_true
private theorem target106645 : target (flat 106645) = 45352 := of_decide_eq_true (by kernel_check_true)

private theorem move106646 : moveTest 106646 = true := by kernel_check_true
private theorem target106646 : target (flat 106646) = 45352 := of_decide_eq_true (by kernel_check_true)

theorem moves4 (a : ℕ) (lo : 106639 ≤ a) (hi : a < 106647) :
    CheckedAddress a := by
  have choice : a = 106639 ∨ a = 106640 ∨ a = 106641 ∨ a = 106642 ∨ a = 106643 ∨ a = 106644 ∨ a = 106645 ∨ a = 106646 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target106639]
    exact ⟨move106639, price45355⟩
  · unfold CheckedAddress
    rw [target106640]
    exact ⟨move106640, price45355⟩
  · unfold CheckedAddress
    rw [target106641]
    exact ⟨move106641, price45355⟩
  · unfold CheckedAddress
    rw [target106642]
    exact ⟨move106642, price45353⟩
  · unfold CheckedAddress
    rw [target106643]
    exact ⟨move106643, price45355⟩
  · unfold CheckedAddress
    rw [target106644]
    exact ⟨move106644, price45355⟩
  · unfold CheckedAddress
    rw [target106645]
    exact ⟨move106645, price45352⟩
  · unfold CheckedAddress
    rw [target106646]
    exact ⟨move106646, price45352⟩

end Levine.RankThreeLowCharts.Chart1037
