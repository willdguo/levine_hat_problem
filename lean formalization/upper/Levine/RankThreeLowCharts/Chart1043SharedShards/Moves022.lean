import Levine.RankThreeLowCharts.Chart1043SharedShards.Input
import Levine.RankThreeLowCharts.Chart1043SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart1043SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart1043SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart1043SharedShards.Prices008

namespace Levine.RankThreeLowCharts.Chart1043
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move107219 : moveTest 107219 = true := by kernel_check_true
private theorem target107219 : target (flat 107219) = 45370 := of_decide_eq_true (by kernel_check_true)

private theorem move107220 : moveTest 107220 = true := by kernel_check_true
private theorem target107220 : target (flat 107220) = 45366 := of_decide_eq_true (by kernel_check_true)

private theorem move107221 : moveTest 107221 = true := by kernel_check_true
private theorem target107221 : target (flat 107221) = 45365 := of_decide_eq_true (by kernel_check_true)

private theorem move107222 : moveTest 107222 = true := by kernel_check_true
private theorem target107222 : target (flat 107222) = 45366 := of_decide_eq_true (by kernel_check_true)

private theorem move107223 : moveTest 107223 = true := by kernel_check_true
private theorem target107223 : target (flat 107223) = 45379 := of_decide_eq_true (by kernel_check_true)

private theorem move107224 : moveTest 107224 = true := by kernel_check_true
private theorem target107224 : target (flat 107224) = 45378 := of_decide_eq_true (by kernel_check_true)

private theorem move107225 : moveTest 107225 = true := by kernel_check_true
private theorem target107225 : target (flat 107225) = 45366 := of_decide_eq_true (by kernel_check_true)

private theorem move107226 : moveTest 107226 = true := by kernel_check_true
private theorem target107226 : target (flat 107226) = 45365 := of_decide_eq_true (by kernel_check_true)


theorem moves22 (a : ℕ) (lo : 107219 ≤ a) (hi : a < 107227) :
    CheckedAddress a := by
  have choice : a = 107219 ∨ a = 107220 ∨ a = 107221 ∨ a = 107222 ∨ a = 107223 ∨ a = 107224 ∨ a = 107225 ∨ a = 107226 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target107219]
    exact ⟨move107219, price45370⟩
  · unfold CheckedAddress
    rw [target107220]
    exact ⟨move107220, price45366⟩
  · unfold CheckedAddress
    rw [target107221]
    exact ⟨move107221, price45365⟩
  · unfold CheckedAddress
    rw [target107222]
    exact ⟨move107222, price45366⟩
  · unfold CheckedAddress
    rw [target107223]
    exact ⟨move107223, price45379⟩
  · unfold CheckedAddress
    rw [target107224]
    exact ⟨move107224, price45378⟩
  · unfold CheckedAddress
    rw [target107225]
    exact ⟨move107225, price45366⟩
  · unfold CheckedAddress
    rw [target107226]
    exact ⟨move107226, price45365⟩

end Levine.RankThreeLowCharts.Chart1043
