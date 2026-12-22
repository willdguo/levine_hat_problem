import Levine.RankThreeLowCharts.Chart1043SharedShards.Input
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

private theorem move107139 : moveTest 107139 = true := by kernel_check_true
private theorem target107139 : target (flat 107139) = 45372 := of_decide_eq_true (by kernel_check_true)

private theorem move107140 : moveTest 107140 = true := by kernel_check_true
private theorem target107140 : target (flat 107140) = 45374 := of_decide_eq_true (by kernel_check_true)

private theorem move107141 : moveTest 107141 = true := by kernel_check_true
private theorem target107141 : target (flat 107141) = 45374 := of_decide_eq_true (by kernel_check_true)

private theorem move107142 : moveTest 107142 = true := by kernel_check_true
private theorem target107142 : target (flat 107142) = 45372 := of_decide_eq_true (by kernel_check_true)

private theorem move107143 : moveTest 107143 = true := by kernel_check_true
private theorem target107143 : target (flat 107143) = 45371 := of_decide_eq_true (by kernel_check_true)

private theorem move107144 : moveTest 107144 = true := by kernel_check_true
private theorem target107144 : target (flat 107144) = 45373 := of_decide_eq_true (by kernel_check_true)

private theorem move107145 : moveTest 107145 = true := by kernel_check_true
private theorem target107145 : target (flat 107145) = 45379 := of_decide_eq_true (by kernel_check_true)

private theorem move107146 : moveTest 107146 = true := by kernel_check_true
private theorem target107146 : target (flat 107146) = 45375 := of_decide_eq_true (by kernel_check_true)


theorem moves12 (a : ℕ) (lo : 107139 ≤ a) (hi : a < 107147) :
    CheckedAddress a := by
  have choice : a = 107139 ∨ a = 107140 ∨ a = 107141 ∨ a = 107142 ∨ a = 107143 ∨ a = 107144 ∨ a = 107145 ∨ a = 107146 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target107139]
    exact ⟨move107139, price45372⟩
  · unfold CheckedAddress
    rw [target107140]
    exact ⟨move107140, price45374⟩
  · unfold CheckedAddress
    rw [target107141]
    exact ⟨move107141, price45374⟩
  · unfold CheckedAddress
    rw [target107142]
    exact ⟨move107142, price45372⟩
  · unfold CheckedAddress
    rw [target107143]
    exact ⟨move107143, price45371⟩
  · unfold CheckedAddress
    rw [target107144]
    exact ⟨move107144, price45373⟩
  · unfold CheckedAddress
    rw [target107145]
    exact ⟨move107145, price45379⟩
  · unfold CheckedAddress
    rw [target107146]
    exact ⟨move107146, price45375⟩

end Levine.RankThreeLowCharts.Chart1043
