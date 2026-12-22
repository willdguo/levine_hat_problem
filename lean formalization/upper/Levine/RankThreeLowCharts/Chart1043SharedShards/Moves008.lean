import Levine.RankThreeLowCharts.Chart1043SharedShards.Input
import Levine.RankThreeLowCharts.Chart1043SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart1043SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart1043SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart1043SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart1043SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart1043SharedShards.Prices008

namespace Levine.RankThreeLowCharts.Chart1043
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move107107 : moveTest 107107 = true := by kernel_check_true
private theorem target107107 : target (flat 107107) = 45370 := of_decide_eq_true (by kernel_check_true)

private theorem move107108 : moveTest 107108 = true := by kernel_check_true
private theorem target107108 : target (flat 107108) = 45368 := of_decide_eq_true (by kernel_check_true)

private theorem move107109 : moveTest 107109 = true := by kernel_check_true
private theorem target107109 : target (flat 107109) = 45364 := of_decide_eq_true (by kernel_check_true)

private theorem move107110 : moveTest 107110 = true := by kernel_check_true
private theorem target107110 : target (flat 107110) = 45374 := of_decide_eq_true (by kernel_check_true)

private theorem move107111 : moveTest 107111 = true := by kernel_check_true
private theorem target107111 : target (flat 107111) = 45373 := of_decide_eq_true (by kernel_check_true)

private theorem move107112 : moveTest 107112 = true := by kernel_check_true
private theorem target107112 : target (flat 107112) = 45378 := of_decide_eq_true (by kernel_check_true)

private theorem move107113 : moveTest 107113 = true := by kernel_check_true
private theorem target107113 : target (flat 107113) = 45379 := of_decide_eq_true (by kernel_check_true)

private theorem move107114 : moveTest 107114 = true := by kernel_check_true
private theorem target107114 : target (flat 107114) = 45371 := of_decide_eq_true (by kernel_check_true)


theorem moves8 (a : ℕ) (lo : 107107 ≤ a) (hi : a < 107115) :
    CheckedAddress a := by
  have choice : a = 107107 ∨ a = 107108 ∨ a = 107109 ∨ a = 107110 ∨ a = 107111 ∨ a = 107112 ∨ a = 107113 ∨ a = 107114 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target107107]
    exact ⟨move107107, price45370⟩
  · unfold CheckedAddress
    rw [target107108]
    exact ⟨move107108, price45368⟩
  · unfold CheckedAddress
    rw [target107109]
    exact ⟨move107109, price45364⟩
  · unfold CheckedAddress
    rw [target107110]
    exact ⟨move107110, price45374⟩
  · unfold CheckedAddress
    rw [target107111]
    exact ⟨move107111, price45373⟩
  · unfold CheckedAddress
    rw [target107112]
    exact ⟨move107112, price45378⟩
  · unfold CheckedAddress
    rw [target107113]
    exact ⟨move107113, price45379⟩
  · unfold CheckedAddress
    rw [target107114]
    exact ⟨move107114, price45371⟩

end Levine.RankThreeLowCharts.Chart1043
