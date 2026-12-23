import Levine.RankThreeLowCharts.Chart515SharedShards.Input
import Levine.RankThreeLowCharts.Chart515SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart515SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart515SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart515SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart515SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart515SharedShards.Prices016
import Levine.RankThreeLowCharts.Chart515SharedShards.Prices019

namespace Levine.RankThreeLowCharts.Chart515
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move80850 : moveTest 80850 = true := by kernel_check_true
private theorem target80850 : target (flat 80850) = 30904 := of_decide_eq_true (by kernel_check_true)

private theorem move80851 : moveTest 80851 = true := by kernel_check_true
private theorem target80851 : target (flat 80851) = 30902 := of_decide_eq_true (by kernel_check_true)

private theorem move80852 : moveTest 80852 = true := by kernel_check_true
private theorem target80852 : target (flat 80852) = 30916 := of_decide_eq_true (by kernel_check_true)

private theorem move80853 : moveTest 80853 = true := by kernel_check_true
private theorem target80853 : target (flat 80853) = 30926 := of_decide_eq_true (by kernel_check_true)

private theorem move80854 : moveTest 80854 = true := by kernel_check_true
private theorem target80854 : target (flat 80854) = 30916 := of_decide_eq_true (by kernel_check_true)

private theorem move80855 : moveTest 80855 = true := by kernel_check_true
private theorem target80855 : target (flat 80855) = 30932 := of_decide_eq_true (by kernel_check_true)

private theorem move80856 : moveTest 80856 = true := by kernel_check_true
private theorem target80856 : target (flat 80856) = 30913 := of_decide_eq_true (by kernel_check_true)

private theorem move80857 : moveTest 80857 = true := by kernel_check_true
private theorem target80857 : target (flat 80857) = 30905 := of_decide_eq_true (by kernel_check_true)

theorem moves4 (a : ℕ) (lo : 80850 ≤ a) (hi : a < 80858) :
    CheckedAddress a := by
  have choice : a = 80850 ∨ a = 80851 ∨ a = 80852 ∨ a = 80853 ∨ a = 80854 ∨ a = 80855 ∨ a = 80856 ∨ a = 80857 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target80850]
    exact ⟨move80850, price30904⟩
  · unfold CheckedAddress
    rw [target80851]
    exact ⟨move80851, price30902⟩
  · unfold CheckedAddress
    rw [target80852]
    exact ⟨move80852, price30916⟩
  · unfold CheckedAddress
    rw [target80853]
    exact ⟨move80853, price30926⟩
  · unfold CheckedAddress
    rw [target80854]
    exact ⟨move80854, price30916⟩
  · unfold CheckedAddress
    rw [target80855]
    exact ⟨move80855, price30932⟩
  · unfold CheckedAddress
    rw [target80856]
    exact ⟨move80856, price30913⟩
  · unfold CheckedAddress
    rw [target80857]
    exact ⟨move80857, price30905⟩

end Levine.RankThreeLowCharts.Chart515
