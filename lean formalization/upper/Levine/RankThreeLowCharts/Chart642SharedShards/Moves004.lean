import Levine.RankThreeLowCharts.Chart642SharedShards.Input
import Levine.RankThreeLowCharts.Chart642SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart642SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart642SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart642SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart642SharedShards.Prices022
import Levine.RankThreeLowCharts.Chart642SharedShards.Prices024

namespace Levine.RankThreeLowCharts.Chart642
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move88881 : moveTest 88881 = true := by kernel_check_true
private theorem target88881 : target (flat 88881) = 36257 := of_decide_eq_true (by kernel_check_true)

private theorem move88882 : moveTest 88882 = true := by kernel_check_true
private theorem target88882 : target (flat 88882) = 36279 := of_decide_eq_true (by kernel_check_true)

private theorem move88883 : moveTest 88883 = true := by kernel_check_true
private theorem target88883 : target (flat 88883) = 36275 := of_decide_eq_true (by kernel_check_true)

private theorem move88884 : moveTest 88884 = true := by kernel_check_true
private theorem target88884 : target (flat 88884) = 36244 := of_decide_eq_true (by kernel_check_true)

private theorem move88885 : moveTest 88885 = true := by kernel_check_true
private theorem target88885 : target (flat 88885) = 36253 := of_decide_eq_true (by kernel_check_true)

private theorem move88886 : moveTest 88886 = true := by kernel_check_true
private theorem target88886 : target (flat 88886) = 36254 := of_decide_eq_true (by kernel_check_true)

private theorem move88887 : moveTest 88887 = true := by kernel_check_true
private theorem target88887 : target (flat 88887) = 36253 := of_decide_eq_true (by kernel_check_true)

private theorem move88888 : moveTest 88888 = true := by kernel_check_true
private theorem target88888 : target (flat 88888) = 36257 := of_decide_eq_true (by kernel_check_true)

theorem moves4 (a : ℕ) (lo : 88881 ≤ a) (hi : a < 88889) :
    CheckedAddress a := by
  have choice : a = 88881 ∨ a = 88882 ∨ a = 88883 ∨ a = 88884 ∨ a = 88885 ∨ a = 88886 ∨ a = 88887 ∨ a = 88888 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target88881]
    exact ⟨move88881, price36257⟩
  · unfold CheckedAddress
    rw [target88882]
    exact ⟨move88882, price36279⟩
  · unfold CheckedAddress
    rw [target88883]
    exact ⟨move88883, price36275⟩
  · unfold CheckedAddress
    rw [target88884]
    exact ⟨move88884, price36244⟩
  · unfold CheckedAddress
    rw [target88885]
    exact ⟨move88885, price36253⟩
  · unfold CheckedAddress
    rw [target88886]
    exact ⟨move88886, price36254⟩
  · unfold CheckedAddress
    rw [target88887]
    exact ⟨move88887, price36253⟩
  · unfold CheckedAddress
    rw [target88888]
    exact ⟨move88888, price36257⟩

end Levine.RankThreeLowCharts.Chart642
