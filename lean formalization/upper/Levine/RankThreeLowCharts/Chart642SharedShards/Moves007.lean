import Levine.RankThreeLowCharts.Chart642SharedShards.Input
import Levine.RankThreeLowCharts.Chart642SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart642SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart642SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart642SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart642SharedShards.Prices012

namespace Levine.RankThreeLowCharts.Chart642
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move88905 : moveTest 88905 = true := by kernel_check_true
private theorem target88905 : target (flat 88905) = 36252 := of_decide_eq_true (by kernel_check_true)

private theorem move88906 : moveTest 88906 = true := by kernel_check_true
private theorem target88906 : target (flat 88906) = 36255 := of_decide_eq_true (by kernel_check_true)

private theorem move88907 : moveTest 88907 = true := by kernel_check_true
private theorem target88907 : target (flat 88907) = 36241 := of_decide_eq_true (by kernel_check_true)

private theorem move88908 : moveTest 88908 = true := by kernel_check_true
private theorem target88908 : target (flat 88908) = 36240 := of_decide_eq_true (by kernel_check_true)

private theorem move88909 : moveTest 88909 = true := by kernel_check_true
private theorem target88909 : target (flat 88909) = 36232 := of_decide_eq_true (by kernel_check_true)

private theorem move88910 : moveTest 88910 = true := by kernel_check_true
private theorem target88910 : target (flat 88910) = 36255 := of_decide_eq_true (by kernel_check_true)

private theorem move88911 : moveTest 88911 = true := by kernel_check_true
private theorem target88911 : target (flat 88911) = 36252 := of_decide_eq_true (by kernel_check_true)

private theorem move88912 : moveTest 88912 = true := by kernel_check_true
private theorem target88912 : target (flat 88912) = 36234 := of_decide_eq_true (by kernel_check_true)

theorem moves7 (a : ℕ) (lo : 88905 ≤ a) (hi : a < 88913) :
    CheckedAddress a := by
  have choice : a = 88905 ∨ a = 88906 ∨ a = 88907 ∨ a = 88908 ∨ a = 88909 ∨ a = 88910 ∨ a = 88911 ∨ a = 88912 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target88905]
    exact ⟨move88905, price36252⟩
  · unfold CheckedAddress
    rw [target88906]
    exact ⟨move88906, price36255⟩
  · unfold CheckedAddress
    rw [target88907]
    exact ⟨move88907, price36241⟩
  · unfold CheckedAddress
    rw [target88908]
    exact ⟨move88908, price36240⟩
  · unfold CheckedAddress
    rw [target88909]
    exact ⟨move88909, price36232⟩
  · unfold CheckedAddress
    rw [target88910]
    exact ⟨move88910, price36255⟩
  · unfold CheckedAddress
    rw [target88911]
    exact ⟨move88911, price36252⟩
  · unfold CheckedAddress
    rw [target88912]
    exact ⟨move88912, price36234⟩

end Levine.RankThreeLowCharts.Chart642
