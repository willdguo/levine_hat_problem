import Levine.RankThreeLowCharts.Chart428SharedShards.Input
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices008

namespace Levine.RankThreeLowCharts.Chart428
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move68563 : moveTest 68563 = true := by kernel_check_true
private theorem target68563 : target (flat 68563) = 24086 := of_decide_eq_true (by kernel_check_true)

private theorem move68564 : moveTest 68564 = true := by kernel_check_true
private theorem target68564 : target (flat 68564) = 24084 := of_decide_eq_true (by kernel_check_true)

private theorem move68565 : moveTest 68565 = true := by kernel_check_true
private theorem target68565 : target (flat 68565) = 24080 := of_decide_eq_true (by kernel_check_true)

private theorem move68566 : moveTest 68566 = true := by kernel_check_true
private theorem target68566 : target (flat 68566) = 24081 := of_decide_eq_true (by kernel_check_true)

private theorem move68567 : moveTest 68567 = true := by kernel_check_true
private theorem target68567 : target (flat 68567) = 24088 := of_decide_eq_true (by kernel_check_true)

private theorem move68568 : moveTest 68568 = true := by kernel_check_true
private theorem target68568 : target (flat 68568) = 24088 := of_decide_eq_true (by kernel_check_true)

private theorem move68569 : moveTest 68569 = true := by kernel_check_true
private theorem target68569 : target (flat 68569) = 24094 := of_decide_eq_true (by kernel_check_true)

private theorem move68570 : moveTest 68570 = true := by kernel_check_true
private theorem target68570 : target (flat 68570) = 24094 := of_decide_eq_true (by kernel_check_true)

theorem moves71 (a : ℕ) (lo : 68563 ≤ a) (hi : a < 68571) :
    CheckedAddress a := by
  have choice : a = 68563 ∨ a = 68564 ∨ a = 68565 ∨ a = 68566 ∨ a = 68567 ∨ a = 68568 ∨ a = 68569 ∨ a = 68570 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target68563]
    exact ⟨move68563, price24086⟩
  · unfold CheckedAddress
    rw [target68564]
    exact ⟨move68564, price24084⟩
  · unfold CheckedAddress
    rw [target68565]
    exact ⟨move68565, price24080⟩
  · unfold CheckedAddress
    rw [target68566]
    exact ⟨move68566, price24081⟩
  · unfold CheckedAddress
    rw [target68567]
    exact ⟨move68567, price24088⟩
  · unfold CheckedAddress
    rw [target68568]
    exact ⟨move68568, price24088⟩
  · unfold CheckedAddress
    rw [target68569]
    exact ⟨move68569, price24094⟩
  · unfold CheckedAddress
    rw [target68570]
    exact ⟨move68570, price24094⟩

end Levine.RankThreeLowCharts.Chart428
