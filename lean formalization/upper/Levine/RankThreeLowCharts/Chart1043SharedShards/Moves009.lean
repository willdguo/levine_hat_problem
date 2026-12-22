import Levine.RankThreeLowCharts.Chart1043SharedShards.Input
import Levine.RankThreeLowCharts.Chart1043SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart1043SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart1043SharedShards.Prices006

namespace Levine.RankThreeLowCharts.Chart1043
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move107115 : moveTest 107115 = true := by kernel_check_true
private theorem target107115 : target (flat 107115) = 45373 := of_decide_eq_true (by kernel_check_true)

private theorem move107116 : moveTest 107116 = true := by kernel_check_true
private theorem target107116 : target (flat 107116) = 45374 := of_decide_eq_true (by kernel_check_true)

private theorem move107117 : moveTest 107117 = true := by kernel_check_true
private theorem target107117 : target (flat 107117) = 45372 := of_decide_eq_true (by kernel_check_true)

private theorem move107118 : moveTest 107118 = true := by kernel_check_true
private theorem target107118 : target (flat 107118) = 45371 := of_decide_eq_true (by kernel_check_true)

private theorem move107119 : moveTest 107119 = true := by kernel_check_true
private theorem target107119 : target (flat 107119) = 45374 := of_decide_eq_true (by kernel_check_true)

private theorem move107120 : moveTest 107120 = true := by kernel_check_true
private theorem target107120 : target (flat 107120) = 45373 := of_decide_eq_true (by kernel_check_true)

private theorem move107121 : moveTest 107121 = true := by kernel_check_true
private theorem target107121 : target (flat 107121) = 45372 := of_decide_eq_true (by kernel_check_true)

private theorem move107122 : moveTest 107122 = true := by kernel_check_true
private theorem target107122 : target (flat 107122) = 45373 := of_decide_eq_true (by kernel_check_true)


theorem moves9 (a : ℕ) (lo : 107115 ≤ a) (hi : a < 107123) :
    CheckedAddress a := by
  have choice : a = 107115 ∨ a = 107116 ∨ a = 107117 ∨ a = 107118 ∨ a = 107119 ∨ a = 107120 ∨ a = 107121 ∨ a = 107122 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target107115]
    exact ⟨move107115, price45373⟩
  · unfold CheckedAddress
    rw [target107116]
    exact ⟨move107116, price45374⟩
  · unfold CheckedAddress
    rw [target107117]
    exact ⟨move107117, price45372⟩
  · unfold CheckedAddress
    rw [target107118]
    exact ⟨move107118, price45371⟩
  · unfold CheckedAddress
    rw [target107119]
    exact ⟨move107119, price45374⟩
  · unfold CheckedAddress
    rw [target107120]
    exact ⟨move107120, price45373⟩
  · unfold CheckedAddress
    rw [target107121]
    exact ⟨move107121, price45372⟩
  · unfold CheckedAddress
    rw [target107122]
    exact ⟨move107122, price45373⟩

end Levine.RankThreeLowCharts.Chart1043
