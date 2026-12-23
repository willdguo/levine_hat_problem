import Levine.RankThreeLowCharts.Chart1037SharedShards.Input
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices015

namespace Levine.RankThreeLowCharts.Chart1037
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move106647 : moveTest 106647 = true := by kernel_check_true
private theorem target106647 : target (flat 106647) = 45355 := of_decide_eq_true (by kernel_check_true)

private theorem move106648 : moveTest 106648 = true := by kernel_check_true
private theorem target106648 : target (flat 106648) = 45355 := of_decide_eq_true (by kernel_check_true)

private theorem move106649 : moveTest 106649 = true := by kernel_check_true
private theorem target106649 : target (flat 106649) = 45353 := of_decide_eq_true (by kernel_check_true)

private theorem move106650 : moveTest 106650 = true := by kernel_check_true
private theorem target106650 : target (flat 106650) = 45354 := of_decide_eq_true (by kernel_check_true)

private theorem move106651 : moveTest 106651 = true := by kernel_check_true
private theorem target106651 : target (flat 106651) = 45354 := of_decide_eq_true (by kernel_check_true)

private theorem move106652 : moveTest 106652 = true := by kernel_check_true
private theorem target106652 : target (flat 106652) = 45354 := of_decide_eq_true (by kernel_check_true)

private theorem move106653 : moveTest 106653 = true := by kernel_check_true
private theorem target106653 : target (flat 106653) = 45354 := of_decide_eq_true (by kernel_check_true)

private theorem move106654 : moveTest 106654 = true := by kernel_check_true
private theorem target106654 : target (flat 106654) = 45353 := of_decide_eq_true (by kernel_check_true)

theorem moves5 (a : ℕ) (lo : 106647 ≤ a) (hi : a < 106655) :
    CheckedAddress a := by
  have choice : a = 106647 ∨ a = 106648 ∨ a = 106649 ∨ a = 106650 ∨ a = 106651 ∨ a = 106652 ∨ a = 106653 ∨ a = 106654 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target106647]
    exact ⟨move106647, price45355⟩
  · unfold CheckedAddress
    rw [target106648]
    exact ⟨move106648, price45355⟩
  · unfold CheckedAddress
    rw [target106649]
    exact ⟨move106649, price45353⟩
  · unfold CheckedAddress
    rw [target106650]
    exact ⟨move106650, price45354⟩
  · unfold CheckedAddress
    rw [target106651]
    exact ⟨move106651, price45354⟩
  · unfold CheckedAddress
    rw [target106652]
    exact ⟨move106652, price45354⟩
  · unfold CheckedAddress
    rw [target106653]
    exact ⟨move106653, price45354⟩
  · unfold CheckedAddress
    rw [target106654]
    exact ⟨move106654, price45353⟩

end Levine.RankThreeLowCharts.Chart1037
