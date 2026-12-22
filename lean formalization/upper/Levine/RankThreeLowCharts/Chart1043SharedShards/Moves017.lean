import Levine.RankThreeLowCharts.Chart1043SharedShards.Input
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

private theorem move107179 : moveTest 107179 = true := by kernel_check_true
private theorem target107179 : target (flat 107179) = 45378 := of_decide_eq_true (by kernel_check_true)

private theorem move107180 : moveTest 107180 = true := by kernel_check_true
private theorem target107180 : target (flat 107180) = 45379 := of_decide_eq_true (by kernel_check_true)

private theorem move107181 : moveTest 107181 = true := by kernel_check_true
private theorem target107181 : target (flat 107181) = 45374 := of_decide_eq_true (by kernel_check_true)

private theorem move107182 : moveTest 107182 = true := by kernel_check_true
private theorem target107182 : target (flat 107182) = 45373 := of_decide_eq_true (by kernel_check_true)

private theorem move107183 : moveTest 107183 = true := by kernel_check_true
private theorem target107183 : target (flat 107183) = 45377 := of_decide_eq_true (by kernel_check_true)

private theorem move107184 : moveTest 107184 = true := by kernel_check_true
private theorem target107184 : target (flat 107184) = 45375 := of_decide_eq_true (by kernel_check_true)

private theorem move107185 : moveTest 107185 = true := by kernel_check_true
private theorem target107185 : target (flat 107185) = 45379 := of_decide_eq_true (by kernel_check_true)

private theorem move107186 : moveTest 107186 = true := by kernel_check_true
private theorem target107186 : target (flat 107186) = 45378 := of_decide_eq_true (by kernel_check_true)


theorem moves17 (a : ℕ) (lo : 107179 ≤ a) (hi : a < 107187) :
    CheckedAddress a := by
  have choice : a = 107179 ∨ a = 107180 ∨ a = 107181 ∨ a = 107182 ∨ a = 107183 ∨ a = 107184 ∨ a = 107185 ∨ a = 107186 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target107179]
    exact ⟨move107179, price45378⟩
  · unfold CheckedAddress
    rw [target107180]
    exact ⟨move107180, price45379⟩
  · unfold CheckedAddress
    rw [target107181]
    exact ⟨move107181, price45374⟩
  · unfold CheckedAddress
    rw [target107182]
    exact ⟨move107182, price45373⟩
  · unfold CheckedAddress
    rw [target107183]
    exact ⟨move107183, price45377⟩
  · unfold CheckedAddress
    rw [target107184]
    exact ⟨move107184, price45375⟩
  · unfold CheckedAddress
    rw [target107185]
    exact ⟨move107185, price45379⟩
  · unfold CheckedAddress
    rw [target107186]
    exact ⟨move107186, price45378⟩

end Levine.RankThreeLowCharts.Chart1043
