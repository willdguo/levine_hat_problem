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

private theorem move107403 : moveTest 107403 = true := by kernel_check_true
private theorem target107403 : target (flat 107403) = 45385 := of_decide_eq_true (by kernel_check_true)

private theorem move107404 : moveTest 107404 = true := by kernel_check_true
private theorem target107404 : target (flat 107404) = 45383 := of_decide_eq_true (by kernel_check_true)

private theorem move107405 : moveTest 107405 = true := by kernel_check_true
private theorem target107405 : target (flat 107405) = 45382 := of_decide_eq_true (by kernel_check_true)

private theorem move107406 : moveTest 107406 = true := by kernel_check_true
private theorem target107406 : target (flat 107406) = 45386 := of_decide_eq_true (by kernel_check_true)

private theorem move107407 : moveTest 107407 = true := by kernel_check_true
private theorem target107407 : target (flat 107407) = 45385 := of_decide_eq_true (by kernel_check_true)

private theorem move107408 : moveTest 107408 = true := by kernel_check_true
private theorem target107408 : target (flat 107408) = 45383 := of_decide_eq_true (by kernel_check_true)

private theorem move107409 : moveTest 107409 = true := by kernel_check_true
private theorem target107409 : target (flat 107409) = 45382 := of_decide_eq_true (by kernel_check_true)

private theorem move107410 : moveTest 107410 = true := by kernel_check_true
private theorem target107410 : target (flat 107410) = 45386 := of_decide_eq_true (by kernel_check_true)


theorem moves19 (a : ℕ) (lo : 107403 ≤ a) (hi : a < 107411) :
    CheckedAddress a := by
  have choice : a = 107403 ∨ a = 107404 ∨ a = 107405 ∨ a = 107406 ∨ a = 107407 ∨ a = 107408 ∨ a = 107409 ∨ a = 107410 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target107403]
    exact ⟨move107403, price45385⟩
  · unfold CheckedAddress
    rw [target107404]
    exact ⟨move107404, price45383⟩
  · unfold CheckedAddress
    rw [target107405]
    exact ⟨move107405, price45382⟩
  · unfold CheckedAddress
    rw [target107406]
    exact ⟨move107406, price45386⟩
  · unfold CheckedAddress
    rw [target107407]
    exact ⟨move107407, price45385⟩
  · unfold CheckedAddress
    rw [target107408]
    exact ⟨move107408, price45383⟩
  · unfold CheckedAddress
    rw [target107409]
    exact ⟨move107409, price45382⟩
  · unfold CheckedAddress
    rw [target107410]
    exact ⟨move107410, price45386⟩

end Levine.RankThreeLowCharts.Chart1044
