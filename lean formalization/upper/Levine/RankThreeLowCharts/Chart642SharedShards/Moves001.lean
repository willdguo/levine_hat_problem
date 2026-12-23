import Levine.RankThreeLowCharts.Chart642SharedShards.Input
import Levine.RankThreeLowCharts.Chart642SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart642SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart642SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart642SharedShards.Prices015
import Levine.RankThreeLowCharts.Chart642SharedShards.Prices016
import Levine.RankThreeLowCharts.Chart642SharedShards.Prices017

namespace Levine.RankThreeLowCharts.Chart642
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move88857 : moveTest 88857 = true := by kernel_check_true
private theorem target88857 : target (flat 88857) = 36265 := of_decide_eq_true (by kernel_check_true)

private theorem move88858 : moveTest 88858 = true := by kernel_check_true
private theorem target88858 : target (flat 88858) = 36251 := of_decide_eq_true (by kernel_check_true)

private theorem move88859 : moveTest 88859 = true := by kernel_check_true
private theorem target88859 : target (flat 88859) = 36260 := of_decide_eq_true (by kernel_check_true)

private theorem move88860 : moveTest 88860 = true := by kernel_check_true
private theorem target88860 : target (flat 88860) = 36236 := of_decide_eq_true (by kernel_check_true)

private theorem move88861 : moveTest 88861 = true := by kernel_check_true
private theorem target88861 : target (flat 88861) = 36251 := of_decide_eq_true (by kernel_check_true)

private theorem move88862 : moveTest 88862 = true := by kernel_check_true
private theorem target88862 : target (flat 88862) = 36265 := of_decide_eq_true (by kernel_check_true)

private theorem move88863 : moveTest 88863 = true := by kernel_check_true
private theorem target88863 : target (flat 88863) = 36263 := of_decide_eq_true (by kernel_check_true)

private theorem move88864 : moveTest 88864 = true := by kernel_check_true
private theorem target88864 : target (flat 88864) = 36249 := of_decide_eq_true (by kernel_check_true)

theorem moves1 (a : ℕ) (lo : 88857 ≤ a) (hi : a < 88865) :
    CheckedAddress a := by
  have choice : a = 88857 ∨ a = 88858 ∨ a = 88859 ∨ a = 88860 ∨ a = 88861 ∨ a = 88862 ∨ a = 88863 ∨ a = 88864 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target88857]
    exact ⟨move88857, price36265⟩
  · unfold CheckedAddress
    rw [target88858]
    exact ⟨move88858, price36251⟩
  · unfold CheckedAddress
    rw [target88859]
    exact ⟨move88859, price36260⟩
  · unfold CheckedAddress
    rw [target88860]
    exact ⟨move88860, price36236⟩
  · unfold CheckedAddress
    rw [target88861]
    exact ⟨move88861, price36251⟩
  · unfold CheckedAddress
    rw [target88862]
    exact ⟨move88862, price36265⟩
  · unfold CheckedAddress
    rw [target88863]
    exact ⟨move88863, price36263⟩
  · unfold CheckedAddress
    rw [target88864]
    exact ⟨move88864, price36249⟩

end Levine.RankThreeLowCharts.Chart642
