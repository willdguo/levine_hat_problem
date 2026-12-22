import Levine.RankThreeLowCharts.Chart1043SharedShards.Input
import Levine.RankThreeLowCharts.Chart1043SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart1043SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart1043SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart1043SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart1043SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart1043SharedShards.Prices008

namespace Levine.RankThreeLowCharts.Chart1043
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move107131 : moveTest 107131 = true := by kernel_check_true
private theorem target107131 : target (flat 107131) = 45369 := of_decide_eq_true (by kernel_check_true)

private theorem move107132 : moveTest 107132 = true := by kernel_check_true
private theorem target107132 : target (flat 107132) = 45378 := of_decide_eq_true (by kernel_check_true)

private theorem move107133 : moveTest 107133 = true := by kernel_check_true
private theorem target107133 : target (flat 107133) = 45376 := of_decide_eq_true (by kernel_check_true)

private theorem move107134 : moveTest 107134 = true := by kernel_check_true
private theorem target107134 : target (flat 107134) = 45375 := of_decide_eq_true (by kernel_check_true)

private theorem move107135 : moveTest 107135 = true := by kernel_check_true
private theorem target107135 : target (flat 107135) = 45377 := of_decide_eq_true (by kernel_check_true)

private theorem move107136 : moveTest 107136 = true := by kernel_check_true
private theorem target107136 : target (flat 107136) = 45379 := of_decide_eq_true (by kernel_check_true)

private theorem move107137 : moveTest 107137 = true := by kernel_check_true
private theorem target107137 : target (flat 107137) = 45373 := of_decide_eq_true (by kernel_check_true)

private theorem move107138 : moveTest 107138 = true := by kernel_check_true
private theorem target107138 : target (flat 107138) = 45371 := of_decide_eq_true (by kernel_check_true)


theorem moves11 (a : ℕ) (lo : 107131 ≤ a) (hi : a < 107139) :
    CheckedAddress a := by
  have choice : a = 107131 ∨ a = 107132 ∨ a = 107133 ∨ a = 107134 ∨ a = 107135 ∨ a = 107136 ∨ a = 107137 ∨ a = 107138 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target107131]
    exact ⟨move107131, price45369⟩
  · unfold CheckedAddress
    rw [target107132]
    exact ⟨move107132, price45378⟩
  · unfold CheckedAddress
    rw [target107133]
    exact ⟨move107133, price45376⟩
  · unfold CheckedAddress
    rw [target107134]
    exact ⟨move107134, price45375⟩
  · unfold CheckedAddress
    rw [target107135]
    exact ⟨move107135, price45377⟩
  · unfold CheckedAddress
    rw [target107136]
    exact ⟨move107136, price45379⟩
  · unfold CheckedAddress
    rw [target107137]
    exact ⟨move107137, price45373⟩
  · unfold CheckedAddress
    rw [target107138]
    exact ⟨move107138, price45371⟩

end Levine.RankThreeLowCharts.Chart1043
