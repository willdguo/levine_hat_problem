import Levine.RankThreeLowCharts.Chart428SharedShards.Input
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices013

namespace Levine.RankThreeLowCharts.Chart428
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move68051 : moveTest 68051 = true := by kernel_check_true
private theorem target68051 : target (flat 68051) = 24105 := of_decide_eq_true (by kernel_check_true)

private theorem move68052 : moveTest 68052 = true := by kernel_check_true
private theorem target68052 : target (flat 68052) = 24105 := of_decide_eq_true (by kernel_check_true)

private theorem move68053 : moveTest 68053 = true := by kernel_check_true
private theorem target68053 : target (flat 68053) = 24105 := of_decide_eq_true (by kernel_check_true)

private theorem move68054 : moveTest 68054 = true := by kernel_check_true
private theorem target68054 : target (flat 68054) = 24105 := of_decide_eq_true (by kernel_check_true)

private theorem move68055 : moveTest 68055 = true := by kernel_check_true
private theorem target68055 : target (flat 68055) = 24105 := of_decide_eq_true (by kernel_check_true)

private theorem move68056 : moveTest 68056 = true := by kernel_check_true
private theorem target68056 : target (flat 68056) = 24105 := of_decide_eq_true (by kernel_check_true)

private theorem move68057 : moveTest 68057 = true := by kernel_check_true
private theorem target68057 : target (flat 68057) = 24105 := of_decide_eq_true (by kernel_check_true)

private theorem move68058 : moveTest 68058 = true := by kernel_check_true
private theorem target68058 : target (flat 68058) = 24105 := of_decide_eq_true (by kernel_check_true)

theorem moves7 (a : ℕ) (lo : 68051 ≤ a) (hi : a < 68059) :
    CheckedAddress a := by
  have choice : a = 68051 ∨ a = 68052 ∨ a = 68053 ∨ a = 68054 ∨ a = 68055 ∨ a = 68056 ∨ a = 68057 ∨ a = 68058 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target68051]
    exact ⟨move68051, price24105⟩
  · unfold CheckedAddress
    rw [target68052]
    exact ⟨move68052, price24105⟩
  · unfold CheckedAddress
    rw [target68053]
    exact ⟨move68053, price24105⟩
  · unfold CheckedAddress
    rw [target68054]
    exact ⟨move68054, price24105⟩
  · unfold CheckedAddress
    rw [target68055]
    exact ⟨move68055, price24105⟩
  · unfold CheckedAddress
    rw [target68056]
    exact ⟨move68056, price24105⟩
  · unfold CheckedAddress
    rw [target68057]
    exact ⟨move68057, price24105⟩
  · unfold CheckedAddress
    rw [target68058]
    exact ⟨move68058, price24105⟩

end Levine.RankThreeLowCharts.Chart428
