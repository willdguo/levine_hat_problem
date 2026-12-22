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

private theorem move107083 : moveTest 107083 = true := by kernel_check_true
private theorem target107083 : target (flat 107083) = 45373 := of_decide_eq_true (by kernel_check_true)

private theorem move107084 : moveTest 107084 = true := by kernel_check_true
private theorem target107084 : target (flat 107084) = 45374 := of_decide_eq_true (by kernel_check_true)

private theorem move107085 : moveTest 107085 = true := by kernel_check_true
private theorem target107085 : target (flat 107085) = 45372 := of_decide_eq_true (by kernel_check_true)

private theorem move107086 : moveTest 107086 = true := by kernel_check_true
private theorem target107086 : target (flat 107086) = 45375 := of_decide_eq_true (by kernel_check_true)

private theorem move107087 : moveTest 107087 = true := by kernel_check_true
private theorem target107087 : target (flat 107087) = 45378 := of_decide_eq_true (by kernel_check_true)

private theorem move107088 : moveTest 107088 = true := by kernel_check_true
private theorem target107088 : target (flat 107088) = 45379 := of_decide_eq_true (by kernel_check_true)

private theorem move107089 : moveTest 107089 = true := by kernel_check_true
private theorem target107089 : target (flat 107089) = 45377 := of_decide_eq_true (by kernel_check_true)

private theorem move107090 : moveTest 107090 = true := by kernel_check_true
private theorem target107090 : target (flat 107090) = 45376 := of_decide_eq_true (by kernel_check_true)


theorem moves5 (a : ℕ) (lo : 107083 ≤ a) (hi : a < 107091) :
    CheckedAddress a := by
  have choice : a = 107083 ∨ a = 107084 ∨ a = 107085 ∨ a = 107086 ∨ a = 107087 ∨ a = 107088 ∨ a = 107089 ∨ a = 107090 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target107083]
    exact ⟨move107083, price45373⟩
  · unfold CheckedAddress
    rw [target107084]
    exact ⟨move107084, price45374⟩
  · unfold CheckedAddress
    rw [target107085]
    exact ⟨move107085, price45372⟩
  · unfold CheckedAddress
    rw [target107086]
    exact ⟨move107086, price45375⟩
  · unfold CheckedAddress
    rw [target107087]
    exact ⟨move107087, price45378⟩
  · unfold CheckedAddress
    rw [target107088]
    exact ⟨move107088, price45379⟩
  · unfold CheckedAddress
    rw [target107089]
    exact ⟨move107089, price45377⟩
  · unfold CheckedAddress
    rw [target107090]
    exact ⟨move107090, price45376⟩

end Levine.RankThreeLowCharts.Chart1043
