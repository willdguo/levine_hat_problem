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

private theorem move107195 : moveTest 107195 = true := by kernel_check_true
private theorem target107195 : target (flat 107195) = 45372 := of_decide_eq_true (by kernel_check_true)

private theorem move107196 : moveTest 107196 = true := by kernel_check_true
private theorem target107196 : target (flat 107196) = 45371 := of_decide_eq_true (by kernel_check_true)

private theorem move107197 : moveTest 107197 = true := by kernel_check_true
private theorem target107197 : target (flat 107197) = 45371 := of_decide_eq_true (by kernel_check_true)

private theorem move107198 : moveTest 107198 = true := by kernel_check_true
private theorem target107198 : target (flat 107198) = 45372 := of_decide_eq_true (by kernel_check_true)

private theorem move107199 : moveTest 107199 = true := by kernel_check_true
private theorem target107199 : target (flat 107199) = 45373 := of_decide_eq_true (by kernel_check_true)

private theorem move107200 : moveTest 107200 = true := by kernel_check_true
private theorem target107200 : target (flat 107200) = 45374 := of_decide_eq_true (by kernel_check_true)

private theorem move107201 : moveTest 107201 = true := by kernel_check_true
private theorem target107201 : target (flat 107201) = 45379 := of_decide_eq_true (by kernel_check_true)

private theorem move107202 : moveTest 107202 = true := by kernel_check_true
private theorem target107202 : target (flat 107202) = 45378 := of_decide_eq_true (by kernel_check_true)


theorem moves19 (a : ℕ) (lo : 107195 ≤ a) (hi : a < 107203) :
    CheckedAddress a := by
  have choice : a = 107195 ∨ a = 107196 ∨ a = 107197 ∨ a = 107198 ∨ a = 107199 ∨ a = 107200 ∨ a = 107201 ∨ a = 107202 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target107195]
    exact ⟨move107195, price45372⟩
  · unfold CheckedAddress
    rw [target107196]
    exact ⟨move107196, price45371⟩
  · unfold CheckedAddress
    rw [target107197]
    exact ⟨move107197, price45371⟩
  · unfold CheckedAddress
    rw [target107198]
    exact ⟨move107198, price45372⟩
  · unfold CheckedAddress
    rw [target107199]
    exact ⟨move107199, price45373⟩
  · unfold CheckedAddress
    rw [target107200]
    exact ⟨move107200, price45374⟩
  · unfold CheckedAddress
    rw [target107201]
    exact ⟨move107201, price45379⟩
  · unfold CheckedAddress
    rw [target107202]
    exact ⟨move107202, price45378⟩

end Levine.RankThreeLowCharts.Chart1043
