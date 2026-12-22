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

private theorem move107051 : moveTest 107051 = true := by kernel_check_true
private theorem target107051 : target (flat 107051) = 45369 := of_decide_eq_true (by kernel_check_true)

private theorem move107052 : moveTest 107052 = true := by kernel_check_true
private theorem target107052 : target (flat 107052) = 45365 := of_decide_eq_true (by kernel_check_true)

private theorem move107053 : moveTest 107053 = true := by kernel_check_true
private theorem target107053 : target (flat 107053) = 45378 := of_decide_eq_true (by kernel_check_true)

private theorem move107054 : moveTest 107054 = true := by kernel_check_true
private theorem target107054 : target (flat 107054) = 45373 := of_decide_eq_true (by kernel_check_true)

private theorem move107055 : moveTest 107055 = true := by kernel_check_true
private theorem target107055 : target (flat 107055) = 45374 := of_decide_eq_true (by kernel_check_true)

private theorem move107056 : moveTest 107056 = true := by kernel_check_true
private theorem target107056 : target (flat 107056) = 45379 := of_decide_eq_true (by kernel_check_true)

private theorem move107057 : moveTest 107057 = true := by kernel_check_true
private theorem target107057 : target (flat 107057) = 45366 := of_decide_eq_true (by kernel_check_true)

private theorem move107058 : moveTest 107058 = true := by kernel_check_true
private theorem target107058 : target (flat 107058) = 45370 := of_decide_eq_true (by kernel_check_true)


theorem moves1 (a : ℕ) (lo : 107051 ≤ a) (hi : a < 107059) :
    CheckedAddress a := by
  have choice : a = 107051 ∨ a = 107052 ∨ a = 107053 ∨ a = 107054 ∨ a = 107055 ∨ a = 107056 ∨ a = 107057 ∨ a = 107058 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target107051]
    exact ⟨move107051, price45369⟩
  · unfold CheckedAddress
    rw [target107052]
    exact ⟨move107052, price45365⟩
  · unfold CheckedAddress
    rw [target107053]
    exact ⟨move107053, price45378⟩
  · unfold CheckedAddress
    rw [target107054]
    exact ⟨move107054, price45373⟩
  · unfold CheckedAddress
    rw [target107055]
    exact ⟨move107055, price45374⟩
  · unfold CheckedAddress
    rw [target107056]
    exact ⟨move107056, price45379⟩
  · unfold CheckedAddress
    rw [target107057]
    exact ⟨move107057, price45366⟩
  · unfold CheckedAddress
    rw [target107058]
    exact ⟨move107058, price45370⟩

end Levine.RankThreeLowCharts.Chart1043
