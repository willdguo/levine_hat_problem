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

private theorem move79776 : moveTest 79776 = true := by kernel_check_true
private theorem target79776 : target (flat 79776) = 30600 := of_decide_eq_true (by kernel_check_true)

private theorem move79777 : moveTest 79777 = true := by kernel_check_true
private theorem target79777 : target (flat 79777) = 30609 := of_decide_eq_true (by kernel_check_true)

private theorem move79778 : moveTest 79778 = true := by kernel_check_true
private theorem target79778 : target (flat 79778) = 30636 := of_decide_eq_true (by kernel_check_true)

private theorem move79779 : moveTest 79779 = true := by kernel_check_true
private theorem target79779 : target (flat 79779) = 30621 := of_decide_eq_true (by kernel_check_true)

private theorem move79780 : moveTest 79780 = true := by kernel_check_true
private theorem target79780 : target (flat 79780) = 30599 := of_decide_eq_true (by kernel_check_true)

private theorem move79781 : moveTest 79781 = true := by kernel_check_true
private theorem target79781 : target (flat 79781) = 30608 := of_decide_eq_true (by kernel_check_true)

private theorem move79782 : moveTest 79782 = true := by kernel_check_true
private theorem target79782 : target (flat 79782) = 30635 := of_decide_eq_true (by kernel_check_true)

private theorem move79783 : moveTest 79783 = true := by kernel_check_true
private theorem target79783 : target (flat 79783) = 30620 := of_decide_eq_true (by kernel_check_true)

theorem moves12 (a : ℕ) (lo : 79776 ≤ a) (hi : a < 79784) :
    CheckedAddress a := by
  have choice : a = 79776 ∨ a = 79777 ∨ a = 79778 ∨ a = 79779 ∨ a = 79780 ∨ a = 79781 ∨ a = 79782 ∨ a = 79783 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target79776]
    exact ⟨move79776, price30600⟩
  · unfold CheckedAddress
    rw [target79777]
    exact ⟨move79777, price30609⟩
  · unfold CheckedAddress
    rw [target79778]
    exact ⟨move79778, price30636⟩
  · unfold CheckedAddress
    rw [target79779]
    exact ⟨move79779, price30621⟩
  · unfold CheckedAddress
    rw [target79780]
    exact ⟨move79780, price30599⟩
  · unfold CheckedAddress
    rw [target79781]
    exact ⟨move79781, price30608⟩
  · unfold CheckedAddress
    rw [target79782]
    exact ⟨move79782, price30635⟩
  · unfold CheckedAddress
    rw [target79783]
    exact ⟨move79783, price30620⟩

end Levine.RankThreeLowCharts.Chart504
