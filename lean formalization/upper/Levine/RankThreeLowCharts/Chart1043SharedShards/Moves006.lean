import Levine.RankThreeLowCharts.Chart1043SharedShards.Input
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

private theorem move107091 : moveTest 107091 = true := by kernel_check_true
private theorem target107091 : target (flat 107091) = 45377 := of_decide_eq_true (by kernel_check_true)

private theorem move107092 : moveTest 107092 = true := by kernel_check_true
private theorem target107092 : target (flat 107092) = 45375 := of_decide_eq_true (by kernel_check_true)

private theorem move107093 : moveTest 107093 = true := by kernel_check_true
private theorem target107093 : target (flat 107093) = 45379 := of_decide_eq_true (by kernel_check_true)

private theorem move107094 : moveTest 107094 = true := by kernel_check_true
private theorem target107094 : target (flat 107094) = 45378 := of_decide_eq_true (by kernel_check_true)

private theorem move107095 : moveTest 107095 = true := by kernel_check_true
private theorem target107095 : target (flat 107095) = 45376 := of_decide_eq_true (by kernel_check_true)

private theorem move107096 : moveTest 107096 = true := by kernel_check_true
private theorem target107096 : target (flat 107096) = 45371 := of_decide_eq_true (by kernel_check_true)

private theorem move107097 : moveTest 107097 = true := by kernel_check_true
private theorem target107097 : target (flat 107097) = 45374 := of_decide_eq_true (by kernel_check_true)

private theorem move107098 : moveTest 107098 = true := by kernel_check_true
private theorem target107098 : target (flat 107098) = 45373 := of_decide_eq_true (by kernel_check_true)


theorem moves6 (a : ℕ) (lo : 107091 ≤ a) (hi : a < 107099) :
    CheckedAddress a := by
  have choice : a = 107091 ∨ a = 107092 ∨ a = 107093 ∨ a = 107094 ∨ a = 107095 ∨ a = 107096 ∨ a = 107097 ∨ a = 107098 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target107091]
    exact ⟨move107091, price45377⟩
  · unfold CheckedAddress
    rw [target107092]
    exact ⟨move107092, price45375⟩
  · unfold CheckedAddress
    rw [target107093]
    exact ⟨move107093, price45379⟩
  · unfold CheckedAddress
    rw [target107094]
    exact ⟨move107094, price45378⟩
  · unfold CheckedAddress
    rw [target107095]
    exact ⟨move107095, price45376⟩
  · unfold CheckedAddress
    rw [target107096]
    exact ⟨move107096, price45371⟩
  · unfold CheckedAddress
    rw [target107097]
    exact ⟨move107097, price45374⟩
  · unfold CheckedAddress
    rw [target107098]
    exact ⟨move107098, price45373⟩

end Levine.RankThreeLowCharts.Chart1043
