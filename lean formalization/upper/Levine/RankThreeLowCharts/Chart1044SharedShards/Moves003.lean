import Levine.RankThreeLowCharts.Chart1044SharedShards.Input
import Levine.RankThreeLowCharts.Chart1044SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart1044SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart1044SharedShards.Prices003

namespace Levine.RankThreeLowCharts.Chart1044
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move107275 : moveTest 107275 = true := by kernel_check_true
private theorem target107275 : target (flat 107275) = 45382 := of_decide_eq_true (by kernel_check_true)

private theorem move107276 : moveTest 107276 = true := by kernel_check_true
private theorem target107276 : target (flat 107276) = 45385 := of_decide_eq_true (by kernel_check_true)

private theorem move107277 : moveTest 107277 = true := by kernel_check_true
private theorem target107277 : target (flat 107277) = 45383 := of_decide_eq_true (by kernel_check_true)

private theorem move107278 : moveTest 107278 = true := by kernel_check_true
private theorem target107278 : target (flat 107278) = 45386 := of_decide_eq_true (by kernel_check_true)

private theorem move107279 : moveTest 107279 = true := by kernel_check_true
private theorem target107279 : target (flat 107279) = 45382 := of_decide_eq_true (by kernel_check_true)

private theorem move107280 : moveTest 107280 = true := by kernel_check_true
private theorem target107280 : target (flat 107280) = 45386 := of_decide_eq_true (by kernel_check_true)

private theorem move107281 : moveTest 107281 = true := by kernel_check_true
private theorem target107281 : target (flat 107281) = 45383 := of_decide_eq_true (by kernel_check_true)

private theorem move107282 : moveTest 107282 = true := by kernel_check_true
private theorem target107282 : target (flat 107282) = 45385 := of_decide_eq_true (by kernel_check_true)


theorem moves3 (a : ℕ) (lo : 107275 ≤ a) (hi : a < 107283) :
    CheckedAddress a := by
  have choice : a = 107275 ∨ a = 107276 ∨ a = 107277 ∨ a = 107278 ∨ a = 107279 ∨ a = 107280 ∨ a = 107281 ∨ a = 107282 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target107275]
    exact ⟨move107275, price45382⟩
  · unfold CheckedAddress
    rw [target107276]
    exact ⟨move107276, price45385⟩
  · unfold CheckedAddress
    rw [target107277]
    exact ⟨move107277, price45383⟩
  · unfold CheckedAddress
    rw [target107278]
    exact ⟨move107278, price45386⟩
  · unfold CheckedAddress
    rw [target107279]
    exact ⟨move107279, price45382⟩
  · unfold CheckedAddress
    rw [target107280]
    exact ⟨move107280, price45386⟩
  · unfold CheckedAddress
    rw [target107281]
    exact ⟨move107281, price45383⟩
  · unfold CheckedAddress
    rw [target107282]
    exact ⟨move107282, price45385⟩

end Levine.RankThreeLowCharts.Chart1044
