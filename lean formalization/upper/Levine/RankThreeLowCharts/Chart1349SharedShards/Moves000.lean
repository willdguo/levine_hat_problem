import Levine.RankThreeLowCharts.Chart1349SharedShards.Input
import Levine.RankThreeLowCharts.Chart1349SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart1349SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart1349SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart1349SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart1349SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart1349SharedShards.Prices012

namespace Levine.RankThreeLowCharts.Chart1349
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move113850 : moveTest 113850 = true := by kernel_check_true
private theorem target113850 : target (flat 113850) = 49514 := of_decide_eq_true (by kernel_check_true)

private theorem move113851 : moveTest 113851 = true := by kernel_check_true
private theorem target113851 : target (flat 113851) = 49516 := of_decide_eq_true (by kernel_check_true)

private theorem move113852 : moveTest 113852 = true := by kernel_check_true
private theorem target113852 : target (flat 113852) = 49515 := of_decide_eq_true (by kernel_check_true)

private theorem move113853 : moveTest 113853 = true := by kernel_check_true
private theorem target113853 : target (flat 113853) = 49513 := of_decide_eq_true (by kernel_check_true)

private theorem move113854 : moveTest 113854 = true := by kernel_check_true
private theorem target113854 : target (flat 113854) = 49523 := of_decide_eq_true (by kernel_check_true)

private theorem move113855 : moveTest 113855 = true := by kernel_check_true
private theorem target113855 : target (flat 113855) = 49520 := of_decide_eq_true (by kernel_check_true)

private theorem move113856 : moveTest 113856 = true := by kernel_check_true
private theorem target113856 : target (flat 113856) = 49521 := of_decide_eq_true (by kernel_check_true)

private theorem move113857 : moveTest 113857 = true := by kernel_check_true
private theorem target113857 : target (flat 113857) = 49508 := of_decide_eq_true (by kernel_check_true)

theorem moves0 (a : ℕ) (lo : 113850 ≤ a) (hi : a < 113858) :
    CheckedAddress a := by
  have choice : a = 113850 ∨ a = 113851 ∨ a = 113852 ∨ a = 113853 ∨ a = 113854 ∨ a = 113855 ∨ a = 113856 ∨ a = 113857 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target113850]
    exact ⟨move113850, price49514⟩
  · unfold CheckedAddress
    rw [target113851]
    exact ⟨move113851, price49516⟩
  · unfold CheckedAddress
    rw [target113852]
    exact ⟨move113852, price49515⟩
  · unfold CheckedAddress
    rw [target113853]
    exact ⟨move113853, price49513⟩
  · unfold CheckedAddress
    rw [target113854]
    exact ⟨move113854, price49523⟩
  · unfold CheckedAddress
    rw [target113855]
    exact ⟨move113855, price49520⟩
  · unfold CheckedAddress
    rw [target113856]
    exact ⟨move113856, price49521⟩
  · unfold CheckedAddress
    rw [target113857]
    exact ⟨move113857, price49508⟩

end Levine.RankThreeLowCharts.Chart1349
