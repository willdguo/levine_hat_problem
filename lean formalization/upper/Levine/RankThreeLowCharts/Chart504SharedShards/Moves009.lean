import Levine.RankThreeLowCharts.Chart504SharedShards.Input
import Levine.RankThreeLowCharts.Chart504SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart504SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart504SharedShards.Prices015
import Levine.RankThreeLowCharts.Chart504SharedShards.Prices019

namespace Levine.RankThreeLowCharts.Chart504
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move79752 : moveTest 79752 = true := by kernel_check_true
private theorem target79752 : target (flat 79752) = 30599 := of_decide_eq_true (by kernel_check_true)

private theorem move79753 : moveTest 79753 = true := by kernel_check_true
private theorem target79753 : target (flat 79753) = 30615 := of_decide_eq_true (by kernel_check_true)

private theorem move79754 : moveTest 79754 = true := by kernel_check_true
private theorem target79754 : target (flat 79754) = 30635 := of_decide_eq_true (by kernel_check_true)

private theorem move79755 : moveTest 79755 = true := by kernel_check_true
private theorem target79755 : target (flat 79755) = 30627 := of_decide_eq_true (by kernel_check_true)

private theorem move79756 : moveTest 79756 = true := by kernel_check_true
private theorem target79756 : target (flat 79756) = 30599 := of_decide_eq_true (by kernel_check_true)

private theorem move79757 : moveTest 79757 = true := by kernel_check_true
private theorem target79757 : target (flat 79757) = 30615 := of_decide_eq_true (by kernel_check_true)

private theorem move79758 : moveTest 79758 = true := by kernel_check_true
private theorem target79758 : target (flat 79758) = 30635 := of_decide_eq_true (by kernel_check_true)

private theorem move79759 : moveTest 79759 = true := by kernel_check_true
private theorem target79759 : target (flat 79759) = 30627 := of_decide_eq_true (by kernel_check_true)

theorem moves9 (a : ℕ) (lo : 79752 ≤ a) (hi : a < 79760) :
    CheckedAddress a := by
  have choice : a = 79752 ∨ a = 79753 ∨ a = 79754 ∨ a = 79755 ∨ a = 79756 ∨ a = 79757 ∨ a = 79758 ∨ a = 79759 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target79752]
    exact ⟨move79752, price30599⟩
  · unfold CheckedAddress
    rw [target79753]
    exact ⟨move79753, price30615⟩
  · unfold CheckedAddress
    rw [target79754]
    exact ⟨move79754, price30635⟩
  · unfold CheckedAddress
    rw [target79755]
    exact ⟨move79755, price30627⟩
  · unfold CheckedAddress
    rw [target79756]
    exact ⟨move79756, price30599⟩
  · unfold CheckedAddress
    rw [target79757]
    exact ⟨move79757, price30615⟩
  · unfold CheckedAddress
    rw [target79758]
    exact ⟨move79758, price30635⟩
  · unfold CheckedAddress
    rw [target79759]
    exact ⟨move79759, price30627⟩

end Levine.RankThreeLowCharts.Chart504
