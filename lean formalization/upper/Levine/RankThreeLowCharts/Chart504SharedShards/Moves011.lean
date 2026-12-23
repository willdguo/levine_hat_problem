import Levine.RankThreeLowCharts.Chart504SharedShards.Input
import Levine.RankThreeLowCharts.Chart504SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart504SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart504SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart504SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart504SharedShards.Prices019
import Levine.RankThreeLowCharts.Chart504SharedShards.Prices020

namespace Levine.RankThreeLowCharts.Chart504
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move79768 : moveTest 79768 = true := by kernel_check_true
private theorem target79768 : target (flat 79768) = 30600 := of_decide_eq_true (by kernel_check_true)

private theorem move79769 : moveTest 79769 = true := by kernel_check_true
private theorem target79769 : target (flat 79769) = 30609 := of_decide_eq_true (by kernel_check_true)

private theorem move79770 : moveTest 79770 = true := by kernel_check_true
private theorem target79770 : target (flat 79770) = 30599 := of_decide_eq_true (by kernel_check_true)

private theorem move79771 : moveTest 79771 = true := by kernel_check_true
private theorem target79771 : target (flat 79771) = 30608 := of_decide_eq_true (by kernel_check_true)

private theorem move79772 : moveTest 79772 = true := by kernel_check_true
private theorem target79772 : target (flat 79772) = 30636 := of_decide_eq_true (by kernel_check_true)

private theorem move79773 : moveTest 79773 = true := by kernel_check_true
private theorem target79773 : target (flat 79773) = 30635 := of_decide_eq_true (by kernel_check_true)

private theorem move79774 : moveTest 79774 = true := by kernel_check_true
private theorem target79774 : target (flat 79774) = 30621 := of_decide_eq_true (by kernel_check_true)

private theorem move79775 : moveTest 79775 = true := by kernel_check_true
private theorem target79775 : target (flat 79775) = 30620 := of_decide_eq_true (by kernel_check_true)

theorem moves11 (a : ℕ) (lo : 79768 ≤ a) (hi : a < 79776) :
    CheckedAddress a := by
  have choice : a = 79768 ∨ a = 79769 ∨ a = 79770 ∨ a = 79771 ∨ a = 79772 ∨ a = 79773 ∨ a = 79774 ∨ a = 79775 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target79768]
    exact ⟨move79768, price30600⟩
  · unfold CheckedAddress
    rw [target79769]
    exact ⟨move79769, price30609⟩
  · unfold CheckedAddress
    rw [target79770]
    exact ⟨move79770, price30599⟩
  · unfold CheckedAddress
    rw [target79771]
    exact ⟨move79771, price30608⟩
  · unfold CheckedAddress
    rw [target79772]
    exact ⟨move79772, price30636⟩
  · unfold CheckedAddress
    rw [target79773]
    exact ⟨move79773, price30635⟩
  · unfold CheckedAddress
    rw [target79774]
    exact ⟨move79774, price30621⟩
  · unfold CheckedAddress
    rw [target79775]
    exact ⟨move79775, price30620⟩

end Levine.RankThreeLowCharts.Chart504
