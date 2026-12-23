import Levine.RankThreeLowCharts.Chart170SharedShards.Input
import Levine.RankThreeLowCharts.Chart170SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart170SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart170SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart170SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart170SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart170SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart170SharedShards.Prices015

namespace Levine.RankThreeLowCharts.Chart170
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move40673 : moveTest 40673 = true := by kernel_check_true
private theorem target40673 : target (flat 40673) = 13417 := of_decide_eq_true (by kernel_check_true)

private theorem move40674 : moveTest 40674 = true := by kernel_check_true
private theorem target40674 : target (flat 40674) = 13391 := of_decide_eq_true (by kernel_check_true)

private theorem move40675 : moveTest 40675 = true := by kernel_check_true
private theorem target40675 : target (flat 40675) = 13403 := of_decide_eq_true (by kernel_check_true)

private theorem move40676 : moveTest 40676 = true := by kernel_check_true
private theorem target40676 : target (flat 40676) = 13401 := of_decide_eq_true (by kernel_check_true)

private theorem move40677 : moveTest 40677 = true := by kernel_check_true
private theorem target40677 : target (flat 40677) = 13392 := of_decide_eq_true (by kernel_check_true)

private theorem move40678 : moveTest 40678 = true := by kernel_check_true
private theorem target40678 : target (flat 40678) = 13421 := of_decide_eq_true (by kernel_check_true)

private theorem move40679 : moveTest 40679 = true := by kernel_check_true
private theorem target40679 : target (flat 40679) = 13408 := of_decide_eq_true (by kernel_check_true)

private theorem move40680 : moveTest 40680 = true := by kernel_check_true
private theorem target40680 : target (flat 40680) = 13390 := of_decide_eq_true (by kernel_check_true)

theorem moves8 (a : ℕ) (lo : 40673 ≤ a) (hi : a < 40681) :
    CheckedAddress a := by
  have choice : a = 40673 ∨ a = 40674 ∨ a = 40675 ∨ a = 40676 ∨ a = 40677 ∨ a = 40678 ∨ a = 40679 ∨ a = 40680 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target40673]
    exact ⟨move40673, price13417⟩
  · unfold CheckedAddress
    rw [target40674]
    exact ⟨move40674, price13391⟩
  · unfold CheckedAddress
    rw [target40675]
    exact ⟨move40675, price13403⟩
  · unfold CheckedAddress
    rw [target40676]
    exact ⟨move40676, price13401⟩
  · unfold CheckedAddress
    rw [target40677]
    exact ⟨move40677, price13392⟩
  · unfold CheckedAddress
    rw [target40678]
    exact ⟨move40678, price13421⟩
  · unfold CheckedAddress
    rw [target40679]
    exact ⟨move40679, price13408⟩
  · unfold CheckedAddress
    rw [target40680]
    exact ⟨move40680, price13390⟩

end Levine.RankThreeLowCharts.Chart170
