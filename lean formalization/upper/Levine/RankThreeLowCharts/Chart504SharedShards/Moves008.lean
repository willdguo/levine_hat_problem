import Levine.RankThreeLowCharts.Chart504SharedShards.Input
import Levine.RankThreeLowCharts.Chart504SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart504SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart504SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart504SharedShards.Prices018

namespace Levine.RankThreeLowCharts.Chart504
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move79744 : moveTest 79744 = true := by kernel_check_true
private theorem target79744 : target (flat 79744) = 30596 := of_decide_eq_true (by kernel_check_true)

private theorem move79745 : moveTest 79745 = true := by kernel_check_true
private theorem target79745 : target (flat 79745) = 30613 := of_decide_eq_true (by kernel_check_true)

private theorem move79746 : moveTest 79746 = true := by kernel_check_true
private theorem target79746 : target (flat 79746) = 30632 := of_decide_eq_true (by kernel_check_true)

private theorem move79747 : moveTest 79747 = true := by kernel_check_true
private theorem target79747 : target (flat 79747) = 30625 := of_decide_eq_true (by kernel_check_true)

private theorem move79748 : moveTest 79748 = true := by kernel_check_true
private theorem target79748 : target (flat 79748) = 30596 := of_decide_eq_true (by kernel_check_true)

private theorem move79749 : moveTest 79749 = true := by kernel_check_true
private theorem target79749 : target (flat 79749) = 30613 := of_decide_eq_true (by kernel_check_true)

private theorem move79750 : moveTest 79750 = true := by kernel_check_true
private theorem target79750 : target (flat 79750) = 30632 := of_decide_eq_true (by kernel_check_true)

private theorem move79751 : moveTest 79751 = true := by kernel_check_true
private theorem target79751 : target (flat 79751) = 30625 := of_decide_eq_true (by kernel_check_true)

theorem moves8 (a : ℕ) (lo : 79744 ≤ a) (hi : a < 79752) :
    CheckedAddress a := by
  have choice : a = 79744 ∨ a = 79745 ∨ a = 79746 ∨ a = 79747 ∨ a = 79748 ∨ a = 79749 ∨ a = 79750 ∨ a = 79751 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target79744]
    exact ⟨move79744, price30596⟩
  · unfold CheckedAddress
    rw [target79745]
    exact ⟨move79745, price30613⟩
  · unfold CheckedAddress
    rw [target79746]
    exact ⟨move79746, price30632⟩
  · unfold CheckedAddress
    rw [target79747]
    exact ⟨move79747, price30625⟩
  · unfold CheckedAddress
    rw [target79748]
    exact ⟨move79748, price30596⟩
  · unfold CheckedAddress
    rw [target79749]
    exact ⟨move79749, price30613⟩
  · unfold CheckedAddress
    rw [target79750]
    exact ⟨move79750, price30632⟩
  · unfold CheckedAddress
    rw [target79751]
    exact ⟨move79751, price30625⟩

end Levine.RankThreeLowCharts.Chart504
