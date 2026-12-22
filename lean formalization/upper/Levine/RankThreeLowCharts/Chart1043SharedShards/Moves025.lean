import Levine.RankThreeLowCharts.Chart1043SharedShards.Input
import Levine.RankThreeLowCharts.Chart1043SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart1043SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart1043SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart1043SharedShards.Prices004

namespace Levine.RankThreeLowCharts.Chart1043
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move107243 : moveTest 107243 = true := by kernel_check_true
private theorem target107243 : target (flat 107243) = 45362 := of_decide_eq_true (by kernel_check_true)

private theorem move107244 : moveTest 107244 = true := by kernel_check_true
private theorem target107244 : target (flat 107244) = 45367 := of_decide_eq_true (by kernel_check_true)

private theorem move107245 : moveTest 107245 = true := by kernel_check_true
private theorem target107245 : target (flat 107245) = 45370 := of_decide_eq_true (by kernel_check_true)

private theorem move107246 : moveTest 107246 = true := by kernel_check_true
private theorem target107246 : target (flat 107246) = 45369 := of_decide_eq_true (by kernel_check_true)

private theorem move107247 : moveTest 107247 = true := by kernel_check_true
private theorem target107247 : target (flat 107247) = 45370 := of_decide_eq_true (by kernel_check_true)

private theorem move107248 : moveTest 107248 = true := by kernel_check_true
private theorem target107248 : target (flat 107248) = 45369 := of_decide_eq_true (by kernel_check_true)

private theorem move107249 : moveTest 107249 = true := by kernel_check_true
private theorem target107249 : target (flat 107249) = 45370 := of_decide_eq_true (by kernel_check_true)

private theorem move107250 : moveTest 107250 = true := by kernel_check_true
private theorem target107250 : target (flat 107250) = 45369 := of_decide_eq_true (by kernel_check_true)

theorem moves25 (a : ℕ) (lo : 107243 ≤ a) (hi : a < 107251) :
    CheckedAddress a := by
  have choice : a = 107243 ∨ a = 107244 ∨ a = 107245 ∨ a = 107246 ∨ a = 107247 ∨ a = 107248 ∨ a = 107249 ∨ a = 107250 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target107243]
    exact ⟨move107243, price45362⟩
  · unfold CheckedAddress
    rw [target107244]
    exact ⟨move107244, price45367⟩
  · unfold CheckedAddress
    rw [target107245]
    exact ⟨move107245, price45370⟩
  · unfold CheckedAddress
    rw [target107246]
    exact ⟨move107246, price45369⟩
  · unfold CheckedAddress
    rw [target107247]
    exact ⟨move107247, price45370⟩
  · unfold CheckedAddress
    rw [target107248]
    exact ⟨move107248, price45369⟩
  · unfold CheckedAddress
    rw [target107249]
    exact ⟨move107249, price45370⟩
  · unfold CheckedAddress
    rw [target107250]
    exact ⟨move107250, price45369⟩

end Levine.RankThreeLowCharts.Chart1043
