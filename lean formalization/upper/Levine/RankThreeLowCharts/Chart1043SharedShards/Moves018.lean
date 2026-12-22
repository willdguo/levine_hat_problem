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

private theorem move107187 : moveTest 107187 = true := by kernel_check_true
private theorem target107187 : target (flat 107187) = 45376 := of_decide_eq_true (by kernel_check_true)

private theorem move107188 : moveTest 107188 = true := by kernel_check_true
private theorem target107188 : target (flat 107188) = 45375 := of_decide_eq_true (by kernel_check_true)

private theorem move107189 : moveTest 107189 = true := by kernel_check_true
private theorem target107189 : target (flat 107189) = 45378 := of_decide_eq_true (by kernel_check_true)

private theorem move107190 : moveTest 107190 = true := by kernel_check_true
private theorem target107190 : target (flat 107190) = 45379 := of_decide_eq_true (by kernel_check_true)

private theorem move107191 : moveTest 107191 = true := by kernel_check_true
private theorem target107191 : target (flat 107191) = 45377 := of_decide_eq_true (by kernel_check_true)

private theorem move107192 : moveTest 107192 = true := by kernel_check_true
private theorem target107192 : target (flat 107192) = 45376 := of_decide_eq_true (by kernel_check_true)

private theorem move107193 : moveTest 107193 = true := by kernel_check_true
private theorem target107193 : target (flat 107193) = 45374 := of_decide_eq_true (by kernel_check_true)

private theorem move107194 : moveTest 107194 = true := by kernel_check_true
private theorem target107194 : target (flat 107194) = 45373 := of_decide_eq_true (by kernel_check_true)


theorem moves18 (a : ℕ) (lo : 107187 ≤ a) (hi : a < 107195) :
    CheckedAddress a := by
  have choice : a = 107187 ∨ a = 107188 ∨ a = 107189 ∨ a = 107190 ∨ a = 107191 ∨ a = 107192 ∨ a = 107193 ∨ a = 107194 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target107187]
    exact ⟨move107187, price45376⟩
  · unfold CheckedAddress
    rw [target107188]
    exact ⟨move107188, price45375⟩
  · unfold CheckedAddress
    rw [target107189]
    exact ⟨move107189, price45378⟩
  · unfold CheckedAddress
    rw [target107190]
    exact ⟨move107190, price45379⟩
  · unfold CheckedAddress
    rw [target107191]
    exact ⟨move107191, price45377⟩
  · unfold CheckedAddress
    rw [target107192]
    exact ⟨move107192, price45376⟩
  · unfold CheckedAddress
    rw [target107193]
    exact ⟨move107193, price45374⟩
  · unfold CheckedAddress
    rw [target107194]
    exact ⟨move107194, price45373⟩

end Levine.RankThreeLowCharts.Chart1043
