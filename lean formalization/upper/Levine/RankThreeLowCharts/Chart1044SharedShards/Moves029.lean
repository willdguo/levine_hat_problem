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

private theorem move107483 : moveTest 107483 = true := by kernel_check_true
private theorem target107483 : target (flat 107483) = 45383 := of_decide_eq_true (by kernel_check_true)

private theorem move107484 : moveTest 107484 = true := by kernel_check_true
private theorem target107484 : target (flat 107484) = 45386 := of_decide_eq_true (by kernel_check_true)

private theorem move107485 : moveTest 107485 = true := by kernel_check_true
private theorem target107485 : target (flat 107485) = 45385 := of_decide_eq_true (by kernel_check_true)

private theorem move107486 : moveTest 107486 = true := by kernel_check_true
private theorem target107486 : target (flat 107486) = 45382 := of_decide_eq_true (by kernel_check_true)

private theorem move107487 : moveTest 107487 = true := by kernel_check_true
private theorem target107487 : target (flat 107487) = 45383 := of_decide_eq_true (by kernel_check_true)

private theorem move107488 : moveTest 107488 = true := by kernel_check_true
private theorem target107488 : target (flat 107488) = 45386 := of_decide_eq_true (by kernel_check_true)

private theorem move107489 : moveTest 107489 = true := by kernel_check_true
private theorem target107489 : target (flat 107489) = 45385 := of_decide_eq_true (by kernel_check_true)

private theorem move107490 : moveTest 107490 = true := by kernel_check_true
private theorem target107490 : target (flat 107490) = 45382 := of_decide_eq_true (by kernel_check_true)


theorem moves29 (a : ℕ) (lo : 107483 ≤ a) (hi : a < 107491) :
    CheckedAddress a := by
  have choice : a = 107483 ∨ a = 107484 ∨ a = 107485 ∨ a = 107486 ∨ a = 107487 ∨ a = 107488 ∨ a = 107489 ∨ a = 107490 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target107483]
    exact ⟨move107483, price45383⟩
  · unfold CheckedAddress
    rw [target107484]
    exact ⟨move107484, price45386⟩
  · unfold CheckedAddress
    rw [target107485]
    exact ⟨move107485, price45385⟩
  · unfold CheckedAddress
    rw [target107486]
    exact ⟨move107486, price45382⟩
  · unfold CheckedAddress
    rw [target107487]
    exact ⟨move107487, price45383⟩
  · unfold CheckedAddress
    rw [target107488]
    exact ⟨move107488, price45386⟩
  · unfold CheckedAddress
    rw [target107489]
    exact ⟨move107489, price45385⟩
  · unfold CheckedAddress
    rw [target107490]
    exact ⟨move107490, price45382⟩

end Levine.RankThreeLowCharts.Chart1044
