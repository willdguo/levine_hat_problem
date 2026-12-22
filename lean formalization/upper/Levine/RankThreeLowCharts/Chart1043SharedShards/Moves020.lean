import Levine.RankThreeLowCharts.Chart1043SharedShards.Input
import Levine.RankThreeLowCharts.Chart1043SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart1043SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart1043SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart1043SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart1043SharedShards.Prices008

namespace Levine.RankThreeLowCharts.Chart1043
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move107203 : moveTest 107203 = true := by kernel_check_true
private theorem target107203 : target (flat 107203) = 45373 := of_decide_eq_true (by kernel_check_true)

private theorem move107204 : moveTest 107204 = true := by kernel_check_true
private theorem target107204 : target (flat 107204) = 45374 := of_decide_eq_true (by kernel_check_true)

private theorem move107205 : moveTest 107205 = true := by kernel_check_true
private theorem target107205 : target (flat 107205) = 45365 := of_decide_eq_true (by kernel_check_true)

private theorem move107206 : moveTest 107206 = true := by kernel_check_true
private theorem target107206 : target (flat 107206) = 45369 := of_decide_eq_true (by kernel_check_true)

private theorem move107207 : moveTest 107207 = true := by kernel_check_true
private theorem target107207 : target (flat 107207) = 45373 := of_decide_eq_true (by kernel_check_true)

private theorem move107208 : moveTest 107208 = true := by kernel_check_true
private theorem target107208 : target (flat 107208) = 45378 := of_decide_eq_true (by kernel_check_true)

private theorem move107209 : moveTest 107209 = true := by kernel_check_true
private theorem target107209 : target (flat 107209) = 45379 := of_decide_eq_true (by kernel_check_true)

private theorem move107210 : moveTest 107210 = true := by kernel_check_true
private theorem target107210 : target (flat 107210) = 45374 := of_decide_eq_true (by kernel_check_true)


theorem moves20 (a : ℕ) (lo : 107203 ≤ a) (hi : a < 107211) :
    CheckedAddress a := by
  have choice : a = 107203 ∨ a = 107204 ∨ a = 107205 ∨ a = 107206 ∨ a = 107207 ∨ a = 107208 ∨ a = 107209 ∨ a = 107210 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target107203]
    exact ⟨move107203, price45373⟩
  · unfold CheckedAddress
    rw [target107204]
    exact ⟨move107204, price45374⟩
  · unfold CheckedAddress
    rw [target107205]
    exact ⟨move107205, price45365⟩
  · unfold CheckedAddress
    rw [target107206]
    exact ⟨move107206, price45369⟩
  · unfold CheckedAddress
    rw [target107207]
    exact ⟨move107207, price45373⟩
  · unfold CheckedAddress
    rw [target107208]
    exact ⟨move107208, price45378⟩
  · unfold CheckedAddress
    rw [target107209]
    exact ⟨move107209, price45379⟩
  · unfold CheckedAddress
    rw [target107210]
    exact ⟨move107210, price45374⟩

end Levine.RankThreeLowCharts.Chart1043
