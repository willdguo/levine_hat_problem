import Levine.RankThreeLowCharts.Chart428SharedShards.Input
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices013

namespace Levine.RankThreeLowCharts.Chart428
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move68331 : moveTest 68331 = true := by kernel_check_true
private theorem target68331 : target (flat 68331) = 24105 := of_decide_eq_true (by kernel_check_true)

private theorem move68332 : moveTest 68332 = true := by kernel_check_true
private theorem target68332 : target (flat 68332) = 24105 := of_decide_eq_true (by kernel_check_true)

private theorem move68333 : moveTest 68333 = true := by kernel_check_true
private theorem target68333 : target (flat 68333) = 24104 := of_decide_eq_true (by kernel_check_true)

private theorem move68334 : moveTest 68334 = true := by kernel_check_true
private theorem target68334 : target (flat 68334) = 24104 := of_decide_eq_true (by kernel_check_true)

private theorem move68335 : moveTest 68335 = true := by kernel_check_true
private theorem target68335 : target (flat 68335) = 24101 := of_decide_eq_true (by kernel_check_true)

private theorem move68336 : moveTest 68336 = true := by kernel_check_true
private theorem target68336 : target (flat 68336) = 24101 := of_decide_eq_true (by kernel_check_true)

private theorem move68337 : moveTest 68337 = true := by kernel_check_true
private theorem target68337 : target (flat 68337) = 24104 := of_decide_eq_true (by kernel_check_true)

private theorem move68338 : moveTest 68338 = true := by kernel_check_true
private theorem target68338 : target (flat 68338) = 24104 := of_decide_eq_true (by kernel_check_true)

theorem moves42 (a : ℕ) (lo : 68331 ≤ a) (hi : a < 68339) :
    CheckedAddress a := by
  have choice : a = 68331 ∨ a = 68332 ∨ a = 68333 ∨ a = 68334 ∨ a = 68335 ∨ a = 68336 ∨ a = 68337 ∨ a = 68338 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target68331]
    exact ⟨move68331, price24105⟩
  · unfold CheckedAddress
    rw [target68332]
    exact ⟨move68332, price24105⟩
  · unfold CheckedAddress
    rw [target68333]
    exact ⟨move68333, price24104⟩
  · unfold CheckedAddress
    rw [target68334]
    exact ⟨move68334, price24104⟩
  · unfold CheckedAddress
    rw [target68335]
    exact ⟨move68335, price24101⟩
  · unfold CheckedAddress
    rw [target68336]
    exact ⟨move68336, price24101⟩
  · unfold CheckedAddress
    rw [target68337]
    exact ⟨move68337, price24104⟩
  · unfold CheckedAddress
    rw [target68338]
    exact ⟨move68338, price24104⟩

end Levine.RankThreeLowCharts.Chart428
