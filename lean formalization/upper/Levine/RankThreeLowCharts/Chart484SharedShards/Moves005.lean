import Levine.RankThreeLowCharts.Chart484SharedShards.Input
import Levine.RankThreeLowCharts.Chart484SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart484SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart484SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart484SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart484SharedShards.Prices015
import Levine.RankThreeLowCharts.Chart484SharedShards.Prices019

namespace Levine.RankThreeLowCharts.Chart484
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move77671 : moveTest 77671 = true := by kernel_check_true
private theorem target77671 : target (flat 77671) = 29699 := of_decide_eq_true (by kernel_check_true)

private theorem move77672 : moveTest 77672 = true := by kernel_check_true
private theorem target77672 : target (flat 77672) = 29674 := of_decide_eq_true (by kernel_check_true)

private theorem move77673 : moveTest 77673 = true := by kernel_check_true
private theorem target77673 : target (flat 77673) = 29675 := of_decide_eq_true (by kernel_check_true)

private theorem move77674 : moveTest 77674 = true := by kernel_check_true
private theorem target77674 : target (flat 77674) = 29710 := of_decide_eq_true (by kernel_check_true)

private theorem move77675 : moveTest 77675 = true := by kernel_check_true
private theorem target77675 : target (flat 77675) = 29694 := of_decide_eq_true (by kernel_check_true)

private theorem move77676 : moveTest 77676 = true := by kernel_check_true
private theorem target77676 : target (flat 77676) = 29702 := of_decide_eq_true (by kernel_check_true)

private theorem move77677 : moveTest 77677 = true := by kernel_check_true
private theorem target77677 : target (flat 77677) = 29703 := of_decide_eq_true (by kernel_check_true)

private theorem move77678 : moveTest 77678 = true := by kernel_check_true
private theorem target77678 : target (flat 77678) = 29693 := of_decide_eq_true (by kernel_check_true)

theorem moves5 (a : ℕ) (lo : 77671 ≤ a) (hi : a < 77679) :
    CheckedAddress a := by
  have choice : a = 77671 ∨ a = 77672 ∨ a = 77673 ∨ a = 77674 ∨ a = 77675 ∨ a = 77676 ∨ a = 77677 ∨ a = 77678 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target77671]
    exact ⟨move77671, price29699⟩
  · unfold CheckedAddress
    rw [target77672]
    exact ⟨move77672, price29674⟩
  · unfold CheckedAddress
    rw [target77673]
    exact ⟨move77673, price29675⟩
  · unfold CheckedAddress
    rw [target77674]
    exact ⟨move77674, price29710⟩
  · unfold CheckedAddress
    rw [target77675]
    exact ⟨move77675, price29694⟩
  · unfold CheckedAddress
    rw [target77676]
    exact ⟨move77676, price29702⟩
  · unfold CheckedAddress
    rw [target77677]
    exact ⟨move77677, price29703⟩
  · unfold CheckedAddress
    rw [target77678]
    exact ⟨move77678, price29693⟩

end Levine.RankThreeLowCharts.Chart484
