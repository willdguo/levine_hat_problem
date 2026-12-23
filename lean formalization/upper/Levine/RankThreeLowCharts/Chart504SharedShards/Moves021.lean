import Levine.RankThreeLowCharts.Chart504SharedShards.Input
import Levine.RankThreeLowCharts.Chart504SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart504SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart504SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart504SharedShards.Prices016

namespace Levine.RankThreeLowCharts.Chart504
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move79848 : moveTest 79848 = true := by kernel_check_true
private theorem target79848 : target (flat 79848) = 30629 := of_decide_eq_true (by kernel_check_true)

private theorem move79849 : moveTest 79849 = true := by kernel_check_true
private theorem target79849 : target (flat 79849) = 30625 := of_decide_eq_true (by kernel_check_true)

private theorem move79850 : moveTest 79850 = true := by kernel_check_true
private theorem target79850 : target (flat 79850) = 30629 := of_decide_eq_true (by kernel_check_true)

private theorem move79851 : moveTest 79851 = true := by kernel_check_true
private theorem target79851 : target (flat 79851) = 30625 := of_decide_eq_true (by kernel_check_true)

private theorem move79852 : moveTest 79852 = true := by kernel_check_true
private theorem target79852 : target (flat 79852) = 30618 := of_decide_eq_true (by kernel_check_true)

private theorem move79853 : moveTest 79853 = true := by kernel_check_true
private theorem target79853 : target (flat 79853) = 30618 := of_decide_eq_true (by kernel_check_true)

private theorem move79854 : moveTest 79854 = true := by kernel_check_true
private theorem target79854 : target (flat 79854) = 30622 := of_decide_eq_true (by kernel_check_true)

private theorem move79855 : moveTest 79855 = true := by kernel_check_true
private theorem target79855 : target (flat 79855) = 30622 := of_decide_eq_true (by kernel_check_true)

theorem moves21 (a : ℕ) (lo : 79848 ≤ a) (hi : a < 79856) :
    CheckedAddress a := by
  have choice : a = 79848 ∨ a = 79849 ∨ a = 79850 ∨ a = 79851 ∨ a = 79852 ∨ a = 79853 ∨ a = 79854 ∨ a = 79855 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target79848]
    exact ⟨move79848, price30629⟩
  · unfold CheckedAddress
    rw [target79849]
    exact ⟨move79849, price30625⟩
  · unfold CheckedAddress
    rw [target79850]
    exact ⟨move79850, price30629⟩
  · unfold CheckedAddress
    rw [target79851]
    exact ⟨move79851, price30625⟩
  · unfold CheckedAddress
    rw [target79852]
    exact ⟨move79852, price30618⟩
  · unfold CheckedAddress
    rw [target79853]
    exact ⟨move79853, price30618⟩
  · unfold CheckedAddress
    rw [target79854]
    exact ⟨move79854, price30622⟩
  · unfold CheckedAddress
    rw [target79855]
    exact ⟨move79855, price30622⟩

end Levine.RankThreeLowCharts.Chart504
