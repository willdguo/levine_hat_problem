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

private theorem move107043 : moveTest 107043 = true := by kernel_check_true
private theorem target107043 : target (flat 107043) = 45369 := of_decide_eq_true (by kernel_check_true)

private theorem move107044 : moveTest 107044 = true := by kernel_check_true
private theorem target107044 : target (flat 107044) = 45365 := of_decide_eq_true (by kernel_check_true)

private theorem move107045 : moveTest 107045 = true := by kernel_check_true
private theorem target107045 : target (flat 107045) = 45374 := of_decide_eq_true (by kernel_check_true)

private theorem move107046 : moveTest 107046 = true := by kernel_check_true
private theorem target107046 : target (flat 107046) = 45379 := of_decide_eq_true (by kernel_check_true)

private theorem move107047 : moveTest 107047 = true := by kernel_check_true
private theorem target107047 : target (flat 107047) = 45378 := of_decide_eq_true (by kernel_check_true)

private theorem move107048 : moveTest 107048 = true := by kernel_check_true
private theorem target107048 : target (flat 107048) = 45373 := of_decide_eq_true (by kernel_check_true)

private theorem move107049 : moveTest 107049 = true := by kernel_check_true
private theorem target107049 : target (flat 107049) = 45366 := of_decide_eq_true (by kernel_check_true)

private theorem move107050 : moveTest 107050 = true := by kernel_check_true
private theorem target107050 : target (flat 107050) = 45370 := of_decide_eq_true (by kernel_check_true)


theorem moves0 (a : ℕ) (lo : 107043 ≤ a) (hi : a < 107051) :
    CheckedAddress a := by
  have choice : a = 107043 ∨ a = 107044 ∨ a = 107045 ∨ a = 107046 ∨ a = 107047 ∨ a = 107048 ∨ a = 107049 ∨ a = 107050 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target107043]
    exact ⟨move107043, price45369⟩
  · unfold CheckedAddress
    rw [target107044]
    exact ⟨move107044, price45365⟩
  · unfold CheckedAddress
    rw [target107045]
    exact ⟨move107045, price45374⟩
  · unfold CheckedAddress
    rw [target107046]
    exact ⟨move107046, price45379⟩
  · unfold CheckedAddress
    rw [target107047]
    exact ⟨move107047, price45378⟩
  · unfold CheckedAddress
    rw [target107048]
    exact ⟨move107048, price45373⟩
  · unfold CheckedAddress
    rw [target107049]
    exact ⟨move107049, price45366⟩
  · unfold CheckedAddress
    rw [target107050]
    exact ⟨move107050, price45370⟩

end Levine.RankThreeLowCharts.Chart1043
