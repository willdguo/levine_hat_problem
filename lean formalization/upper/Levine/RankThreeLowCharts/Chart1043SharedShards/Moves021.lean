import Levine.RankThreeLowCharts.Chart1043SharedShards.Input
import Levine.RankThreeLowCharts.Chart1043SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart1043SharedShards.Prices002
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

private theorem move107211 : moveTest 107211 = true := by kernel_check_true
private theorem target107211 : target (flat 107211) = 45370 := of_decide_eq_true (by kernel_check_true)

private theorem move107212 : moveTest 107212 = true := by kernel_check_true
private theorem target107212 : target (flat 107212) = 45366 := of_decide_eq_true (by kernel_check_true)

private theorem move107213 : moveTest 107213 = true := by kernel_check_true
private theorem target107213 : target (flat 107213) = 45365 := of_decide_eq_true (by kernel_check_true)

private theorem move107214 : moveTest 107214 = true := by kernel_check_true
private theorem target107214 : target (flat 107214) = 45369 := of_decide_eq_true (by kernel_check_true)

private theorem move107215 : moveTest 107215 = true := by kernel_check_true
private theorem target107215 : target (flat 107215) = 45379 := of_decide_eq_true (by kernel_check_true)

private theorem move107216 : moveTest 107216 = true := by kernel_check_true
private theorem target107216 : target (flat 107216) = 45374 := of_decide_eq_true (by kernel_check_true)

private theorem move107217 : moveTest 107217 = true := by kernel_check_true
private theorem target107217 : target (flat 107217) = 45373 := of_decide_eq_true (by kernel_check_true)

private theorem move107218 : moveTest 107218 = true := by kernel_check_true
private theorem target107218 : target (flat 107218) = 45378 := of_decide_eq_true (by kernel_check_true)


theorem moves21 (a : ℕ) (lo : 107211 ≤ a) (hi : a < 107219) :
    CheckedAddress a := by
  have choice : a = 107211 ∨ a = 107212 ∨ a = 107213 ∨ a = 107214 ∨ a = 107215 ∨ a = 107216 ∨ a = 107217 ∨ a = 107218 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target107211]
    exact ⟨move107211, price45370⟩
  · unfold CheckedAddress
    rw [target107212]
    exact ⟨move107212, price45366⟩
  · unfold CheckedAddress
    rw [target107213]
    exact ⟨move107213, price45365⟩
  · unfold CheckedAddress
    rw [target107214]
    exact ⟨move107214, price45369⟩
  · unfold CheckedAddress
    rw [target107215]
    exact ⟨move107215, price45379⟩
  · unfold CheckedAddress
    rw [target107216]
    exact ⟨move107216, price45374⟩
  · unfold CheckedAddress
    rw [target107217]
    exact ⟨move107217, price45373⟩
  · unfold CheckedAddress
    rw [target107218]
    exact ⟨move107218, price45378⟩

end Levine.RankThreeLowCharts.Chart1043
