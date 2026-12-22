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

private theorem move107491 : moveTest 107491 = true := by kernel_check_true
private theorem target107491 : target (flat 107491) = 45383 := of_decide_eq_true (by kernel_check_true)

private theorem move107492 : moveTest 107492 = true := by kernel_check_true
private theorem target107492 : target (flat 107492) = 45386 := of_decide_eq_true (by kernel_check_true)

private theorem move107493 : moveTest 107493 = true := by kernel_check_true
private theorem target107493 : target (flat 107493) = 45385 := of_decide_eq_true (by kernel_check_true)

private theorem move107494 : moveTest 107494 = true := by kernel_check_true
private theorem target107494 : target (flat 107494) = 45382 := of_decide_eq_true (by kernel_check_true)

private theorem move107495 : moveTest 107495 = true := by kernel_check_true
private theorem target107495 : target (flat 107495) = 45383 := of_decide_eq_true (by kernel_check_true)

private theorem move107496 : moveTest 107496 = true := by kernel_check_true
private theorem target107496 : target (flat 107496) = 45385 := of_decide_eq_true (by kernel_check_true)

private theorem move107497 : moveTest 107497 = true := by kernel_check_true
private theorem target107497 : target (flat 107497) = 45386 := of_decide_eq_true (by kernel_check_true)

private theorem move107498 : moveTest 107498 = true := by kernel_check_true
private theorem target107498 : target (flat 107498) = 45382 := of_decide_eq_true (by kernel_check_true)


theorem moves30 (a : ℕ) (lo : 107491 ≤ a) (hi : a < 107499) :
    CheckedAddress a := by
  have choice : a = 107491 ∨ a = 107492 ∨ a = 107493 ∨ a = 107494 ∨ a = 107495 ∨ a = 107496 ∨ a = 107497 ∨ a = 107498 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target107491]
    exact ⟨move107491, price45383⟩
  · unfold CheckedAddress
    rw [target107492]
    exact ⟨move107492, price45386⟩
  · unfold CheckedAddress
    rw [target107493]
    exact ⟨move107493, price45385⟩
  · unfold CheckedAddress
    rw [target107494]
    exact ⟨move107494, price45382⟩
  · unfold CheckedAddress
    rw [target107495]
    exact ⟨move107495, price45383⟩
  · unfold CheckedAddress
    rw [target107496]
    exact ⟨move107496, price45385⟩
  · unfold CheckedAddress
    rw [target107497]
    exact ⟨move107497, price45386⟩
  · unfold CheckedAddress
    rw [target107498]
    exact ⟨move107498, price45382⟩

end Levine.RankThreeLowCharts.Chart1044
