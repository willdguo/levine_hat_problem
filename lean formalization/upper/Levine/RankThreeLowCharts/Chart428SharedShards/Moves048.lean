import Levine.RankThreeLowCharts.Chart428SharedShards.Input
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices009

namespace Levine.RankThreeLowCharts.Chart428
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move68379 : moveTest 68379 = true := by kernel_check_true
private theorem target68379 : target (flat 68379) = 24082 := of_decide_eq_true (by kernel_check_true)

private theorem move68380 : moveTest 68380 = true := by kernel_check_true
private theorem target68380 : target (flat 68380) = 24082 := of_decide_eq_true (by kernel_check_true)

private theorem move68381 : moveTest 68381 = true := by kernel_check_true
private theorem target68381 : target (flat 68381) = 24095 := of_decide_eq_true (by kernel_check_true)

private theorem move68382 : moveTest 68382 = true := by kernel_check_true
private theorem target68382 : target (flat 68382) = 24095 := of_decide_eq_true (by kernel_check_true)

private theorem move68383 : moveTest 68383 = true := by kernel_check_true
private theorem target68383 : target (flat 68383) = 24096 := of_decide_eq_true (by kernel_check_true)

private theorem move68384 : moveTest 68384 = true := by kernel_check_true
private theorem target68384 : target (flat 68384) = 24082 := of_decide_eq_true (by kernel_check_true)

private theorem move68385 : moveTest 68385 = true := by kernel_check_true
private theorem target68385 : target (flat 68385) = 24082 := of_decide_eq_true (by kernel_check_true)

private theorem move68386 : moveTest 68386 = true := by kernel_check_true
private theorem target68386 : target (flat 68386) = 24095 := of_decide_eq_true (by kernel_check_true)

theorem moves48 (a : ℕ) (lo : 68379 ≤ a) (hi : a < 68387) :
    CheckedAddress a := by
  have choice : a = 68379 ∨ a = 68380 ∨ a = 68381 ∨ a = 68382 ∨ a = 68383 ∨ a = 68384 ∨ a = 68385 ∨ a = 68386 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target68379]
    exact ⟨move68379, price24082⟩
  · unfold CheckedAddress
    rw [target68380]
    exact ⟨move68380, price24082⟩
  · unfold CheckedAddress
    rw [target68381]
    exact ⟨move68381, price24095⟩
  · unfold CheckedAddress
    rw [target68382]
    exact ⟨move68382, price24095⟩
  · unfold CheckedAddress
    rw [target68383]
    exact ⟨move68383, price24096⟩
  · unfold CheckedAddress
    rw [target68384]
    exact ⟨move68384, price24082⟩
  · unfold CheckedAddress
    rw [target68385]
    exact ⟨move68385, price24082⟩
  · unfold CheckedAddress
    rw [target68386]
    exact ⟨move68386, price24095⟩

end Levine.RankThreeLowCharts.Chart428
