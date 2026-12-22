import Levine.RankThreeLowCharts.Chart1043SharedShards.Input
import Levine.RankThreeLowCharts.Chart1043SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart1043SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart1043SharedShards.Prices008

namespace Levine.RankThreeLowCharts.Chart1043
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move107171 : moveTest 107171 = true := by kernel_check_true
private theorem target107171 : target (flat 107171) = 45376 := of_decide_eq_true (by kernel_check_true)

private theorem move107172 : moveTest 107172 = true := by kernel_check_true
private theorem target107172 : target (flat 107172) = 45375 := of_decide_eq_true (by kernel_check_true)

private theorem move107173 : moveTest 107173 = true := by kernel_check_true
private theorem target107173 : target (flat 107173) = 45377 := of_decide_eq_true (by kernel_check_true)

private theorem move107174 : moveTest 107174 = true := by kernel_check_true
private theorem target107174 : target (flat 107174) = 45375 := of_decide_eq_true (by kernel_check_true)

private theorem move107175 : moveTest 107175 = true := by kernel_check_true
private theorem target107175 : target (flat 107175) = 45376 := of_decide_eq_true (by kernel_check_true)

private theorem move107176 : moveTest 107176 = true := by kernel_check_true
private theorem target107176 : target (flat 107176) = 45377 := of_decide_eq_true (by kernel_check_true)

private theorem move107177 : moveTest 107177 = true := by kernel_check_true
private theorem target107177 : target (flat 107177) = 45379 := of_decide_eq_true (by kernel_check_true)

private theorem move107178 : moveTest 107178 = true := by kernel_check_true
private theorem target107178 : target (flat 107178) = 45378 := of_decide_eq_true (by kernel_check_true)


theorem moves16 (a : ℕ) (lo : 107171 ≤ a) (hi : a < 107179) :
    CheckedAddress a := by
  have choice : a = 107171 ∨ a = 107172 ∨ a = 107173 ∨ a = 107174 ∨ a = 107175 ∨ a = 107176 ∨ a = 107177 ∨ a = 107178 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target107171]
    exact ⟨move107171, price45376⟩
  · unfold CheckedAddress
    rw [target107172]
    exact ⟨move107172, price45375⟩
  · unfold CheckedAddress
    rw [target107173]
    exact ⟨move107173, price45377⟩
  · unfold CheckedAddress
    rw [target107174]
    exact ⟨move107174, price45375⟩
  · unfold CheckedAddress
    rw [target107175]
    exact ⟨move107175, price45376⟩
  · unfold CheckedAddress
    rw [target107176]
    exact ⟨move107176, price45377⟩
  · unfold CheckedAddress
    rw [target107177]
    exact ⟨move107177, price45379⟩
  · unfold CheckedAddress
    rw [target107178]
    exact ⟨move107178, price45378⟩

end Levine.RankThreeLowCharts.Chart1043
