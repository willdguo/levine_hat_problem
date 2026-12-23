import Levine.RankThreeLowCharts.Chart1037SharedShards.Input
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices015

namespace Levine.RankThreeLowCharts.Chart1037
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move106623 : moveTest 106623 = true := by kernel_check_true
private theorem target106623 : target (flat 106623) = 45355 := of_decide_eq_true (by kernel_check_true)

private theorem move106624 : moveTest 106624 = true := by kernel_check_true
private theorem target106624 : target (flat 106624) = 45355 := of_decide_eq_true (by kernel_check_true)

private theorem move106625 : moveTest 106625 = true := by kernel_check_true
private theorem target106625 : target (flat 106625) = 45353 := of_decide_eq_true (by kernel_check_true)

private theorem move106626 : moveTest 106626 = true := by kernel_check_true
private theorem target106626 : target (flat 106626) = 45354 := of_decide_eq_true (by kernel_check_true)

private theorem move106627 : moveTest 106627 = true := by kernel_check_true
private theorem target106627 : target (flat 106627) = 45354 := of_decide_eq_true (by kernel_check_true)

private theorem move106628 : moveTest 106628 = true := by kernel_check_true
private theorem target106628 : target (flat 106628) = 45354 := of_decide_eq_true (by kernel_check_true)

private theorem move106629 : moveTest 106629 = true := by kernel_check_true
private theorem target106629 : target (flat 106629) = 45354 := of_decide_eq_true (by kernel_check_true)

private theorem move106630 : moveTest 106630 = true := by kernel_check_true
private theorem target106630 : target (flat 106630) = 45353 := of_decide_eq_true (by kernel_check_true)

theorem moves2 (a : ℕ) (lo : 106623 ≤ a) (hi : a < 106631) :
    CheckedAddress a := by
  have choice : a = 106623 ∨ a = 106624 ∨ a = 106625 ∨ a = 106626 ∨ a = 106627 ∨ a = 106628 ∨ a = 106629 ∨ a = 106630 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target106623]
    exact ⟨move106623, price45355⟩
  · unfold CheckedAddress
    rw [target106624]
    exact ⟨move106624, price45355⟩
  · unfold CheckedAddress
    rw [target106625]
    exact ⟨move106625, price45353⟩
  · unfold CheckedAddress
    rw [target106626]
    exact ⟨move106626, price45354⟩
  · unfold CheckedAddress
    rw [target106627]
    exact ⟨move106627, price45354⟩
  · unfold CheckedAddress
    rw [target106628]
    exact ⟨move106628, price45354⟩
  · unfold CheckedAddress
    rw [target106629]
    exact ⟨move106629, price45354⟩
  · unfold CheckedAddress
    rw [target106630]
    exact ⟨move106630, price45353⟩

end Levine.RankThreeLowCharts.Chart1037
