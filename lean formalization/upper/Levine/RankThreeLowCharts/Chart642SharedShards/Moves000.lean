import Levine.RankThreeLowCharts.Chart642SharedShards.Input
import Levine.RankThreeLowCharts.Chart642SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart642SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart642SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart642SharedShards.Prices015
import Levine.RankThreeLowCharts.Chart642SharedShards.Prices016

namespace Levine.RankThreeLowCharts.Chart642
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move88849 : moveTest 88849 = true := by kernel_check_true
private theorem target88849 : target (flat 88849) = 36260 := of_decide_eq_true (by kernel_check_true)

private theorem move88850 : moveTest 88850 = true := by kernel_check_true
private theorem target88850 : target (flat 88850) = 36260 := of_decide_eq_true (by kernel_check_true)

private theorem move88851 : moveTest 88851 = true := by kernel_check_true
private theorem target88851 : target (flat 88851) = 36234 := of_decide_eq_true (by kernel_check_true)

private theorem move88852 : moveTest 88852 = true := by kernel_check_true
private theorem target88852 : target (flat 88852) = 36234 := of_decide_eq_true (by kernel_check_true)

private theorem move88853 : moveTest 88853 = true := by kernel_check_true
private theorem target88853 : target (flat 88853) = 36260 := of_decide_eq_true (by kernel_check_true)

private theorem move88854 : moveTest 88854 = true := by kernel_check_true
private theorem target88854 : target (flat 88854) = 36236 := of_decide_eq_true (by kernel_check_true)

private theorem move88855 : moveTest 88855 = true := by kernel_check_true
private theorem target88855 : target (flat 88855) = 36249 := of_decide_eq_true (by kernel_check_true)

private theorem move88856 : moveTest 88856 = true := by kernel_check_true
private theorem target88856 : target (flat 88856) = 36263 := of_decide_eq_true (by kernel_check_true)

theorem moves0 (a : ℕ) (lo : 88849 ≤ a) (hi : a < 88857) :
    CheckedAddress a := by
  have choice : a = 88849 ∨ a = 88850 ∨ a = 88851 ∨ a = 88852 ∨ a = 88853 ∨ a = 88854 ∨ a = 88855 ∨ a = 88856 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target88849]
    exact ⟨move88849, price36260⟩
  · unfold CheckedAddress
    rw [target88850]
    exact ⟨move88850, price36260⟩
  · unfold CheckedAddress
    rw [target88851]
    exact ⟨move88851, price36234⟩
  · unfold CheckedAddress
    rw [target88852]
    exact ⟨move88852, price36234⟩
  · unfold CheckedAddress
    rw [target88853]
    exact ⟨move88853, price36260⟩
  · unfold CheckedAddress
    rw [target88854]
    exact ⟨move88854, price36236⟩
  · unfold CheckedAddress
    rw [target88855]
    exact ⟨move88855, price36249⟩
  · unfold CheckedAddress
    rw [target88856]
    exact ⟨move88856, price36263⟩

end Levine.RankThreeLowCharts.Chart642
