import Levine.RankThreeLowCharts.Chart642SharedShards.Input
import Levine.RankThreeLowCharts.Chart642SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart642SharedShards.Prices015
import Levine.RankThreeLowCharts.Chart642SharedShards.Prices016

namespace Levine.RankThreeLowCharts.Chart642
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move88865 : moveTest 88865 = true := by kernel_check_true
private theorem target88865 : target (flat 88865) = 36235 := of_decide_eq_true (by kernel_check_true)

private theorem move88866 : moveTest 88866 = true := by kernel_check_true
private theorem target88866 : target (flat 88866) = 36235 := of_decide_eq_true (by kernel_check_true)

private theorem move88867 : moveTest 88867 = true := by kernel_check_true
private theorem target88867 : target (flat 88867) = 36261 := of_decide_eq_true (by kernel_check_true)

private theorem move88868 : moveTest 88868 = true := by kernel_check_true
private theorem target88868 : target (flat 88868) = 36262 := of_decide_eq_true (by kernel_check_true)

private theorem move88869 : moveTest 88869 = true := by kernel_check_true
private theorem target88869 : target (flat 88869) = 36261 := of_decide_eq_true (by kernel_check_true)

private theorem move88870 : moveTest 88870 = true := by kernel_check_true
private theorem target88870 : target (flat 88870) = 36261 := of_decide_eq_true (by kernel_check_true)

private theorem move88871 : moveTest 88871 = true := by kernel_check_true
private theorem target88871 : target (flat 88871) = 36262 := of_decide_eq_true (by kernel_check_true)

private theorem move88872 : moveTest 88872 = true := by kernel_check_true
private theorem target88872 : target (flat 88872) = 36261 := of_decide_eq_true (by kernel_check_true)

theorem moves2 (a : ℕ) (lo : 88865 ≤ a) (hi : a < 88873) :
    CheckedAddress a := by
  have choice : a = 88865 ∨ a = 88866 ∨ a = 88867 ∨ a = 88868 ∨ a = 88869 ∨ a = 88870 ∨ a = 88871 ∨ a = 88872 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target88865]
    exact ⟨move88865, price36235⟩
  · unfold CheckedAddress
    rw [target88866]
    exact ⟨move88866, price36235⟩
  · unfold CheckedAddress
    rw [target88867]
    exact ⟨move88867, price36261⟩
  · unfold CheckedAddress
    rw [target88868]
    exact ⟨move88868, price36262⟩
  · unfold CheckedAddress
    rw [target88869]
    exact ⟨move88869, price36261⟩
  · unfold CheckedAddress
    rw [target88870]
    exact ⟨move88870, price36261⟩
  · unfold CheckedAddress
    rw [target88871]
    exact ⟨move88871, price36262⟩
  · unfold CheckedAddress
    rw [target88872]
    exact ⟨move88872, price36261⟩

end Levine.RankThreeLowCharts.Chart642
