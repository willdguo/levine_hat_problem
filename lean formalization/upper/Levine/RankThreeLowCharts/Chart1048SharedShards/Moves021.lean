import Levine.RankThreeLowCharts.Chart1048SharedShards.Input
import Levine.RankThreeLowCharts.Chart1048SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart1048SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart1048SharedShards.Prices019
import Levine.RankThreeLowCharts.Chart1048SharedShards.Prices022

namespace Levine.RankThreeLowCharts.Chart1048
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move107755 : moveTest 107755 = true := by kernel_check_true
private theorem target107755 : target (flat 107755) = 45411 := of_decide_eq_true (by kernel_check_true)

private theorem move107756 : moveTest 107756 = true := by kernel_check_true
private theorem target107756 : target (flat 107756) = 45411 := of_decide_eq_true (by kernel_check_true)

private theorem move107757 : moveTest 107757 = true := by kernel_check_true
private theorem target107757 : target (flat 107757) = 45416 := of_decide_eq_true (by kernel_check_true)

private theorem move107758 : moveTest 107758 = true := by kernel_check_true
private theorem target107758 : target (flat 107758) = 45416 := of_decide_eq_true (by kernel_check_true)

private theorem move107759 : moveTest 107759 = true := by kernel_check_true
private theorem target107759 : target (flat 107759) = 45432 := of_decide_eq_true (by kernel_check_true)

private theorem move107760 : moveTest 107760 = true := by kernel_check_true
private theorem target107760 : target (flat 107760) = 45427 := of_decide_eq_true (by kernel_check_true)

private theorem move107761 : moveTest 107761 = true := by kernel_check_true
private theorem target107761 : target (flat 107761) = 45432 := of_decide_eq_true (by kernel_check_true)

private theorem move107762 : moveTest 107762 = true := by kernel_check_true
private theorem target107762 : target (flat 107762) = 45427 := of_decide_eq_true (by kernel_check_true)

theorem moves21 (a : ℕ) (lo : 107755 ≤ a) (hi : a < 107763) :
    CheckedAddress a := by
  have choice : a = 107755 ∨ a = 107756 ∨ a = 107757 ∨ a = 107758 ∨ a = 107759 ∨ a = 107760 ∨ a = 107761 ∨ a = 107762 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target107755]
    exact ⟨move107755, price45411⟩
  · unfold CheckedAddress
    rw [target107756]
    exact ⟨move107756, price45411⟩
  · unfold CheckedAddress
    rw [target107757]
    exact ⟨move107757, price45416⟩
  · unfold CheckedAddress
    rw [target107758]
    exact ⟨move107758, price45416⟩
  · unfold CheckedAddress
    rw [target107759]
    exact ⟨move107759, price45432⟩
  · unfold CheckedAddress
    rw [target107760]
    exact ⟨move107760, price45427⟩
  · unfold CheckedAddress
    rw [target107761]
    exact ⟨move107761, price45432⟩
  · unfold CheckedAddress
    rw [target107762]
    exact ⟨move107762, price45427⟩

end Levine.RankThreeLowCharts.Chart1048
