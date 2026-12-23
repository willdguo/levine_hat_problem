import Levine.RankThreeLowCharts.Chart155SharedShards.Input
import Levine.RankThreeLowCharts.Chart155SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart155SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart155SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart155SharedShards.Prices016
import Levine.RankThreeLowCharts.Chart155SharedShards.Prices018

namespace Levine.RankThreeLowCharts.Chart155
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move39671 : moveTest 39671 = true := by kernel_check_true
private theorem target39671 : target (flat 39671) = 12470 := of_decide_eq_true (by kernel_check_true)

private theorem move39672 : moveTest 39672 = true := by kernel_check_true
private theorem target39672 : target (flat 39672) = 12478 := of_decide_eq_true (by kernel_check_true)

private theorem move39673 : moveTest 39673 = true := by kernel_check_true
private theorem target39673 : target (flat 39673) = 12478 := of_decide_eq_true (by kernel_check_true)

private theorem move39674 : moveTest 39674 = true := by kernel_check_true
private theorem target39674 : target (flat 39674) = 12479 := of_decide_eq_true (by kernel_check_true)

private theorem move39675 : moveTest 39675 = true := by kernel_check_true
private theorem target39675 : target (flat 39675) = 12501 := of_decide_eq_true (by kernel_check_true)

private theorem move39676 : moveTest 39676 = true := by kernel_check_true
private theorem target39676 : target (flat 39676) = 12501 := of_decide_eq_true (by kernel_check_true)

private theorem move39677 : moveTest 39677 = true := by kernel_check_true
private theorem target39677 : target (flat 39677) = 12506 := of_decide_eq_true (by kernel_check_true)

private theorem move39678 : moveTest 39678 = true := by kernel_check_true
private theorem target39678 : target (flat 39678) = 12506 := of_decide_eq_true (by kernel_check_true)

theorem moves12 (a : ℕ) (lo : 39671 ≤ a) (hi : a < 39679) :
    CheckedAddress a := by
  have choice : a = 39671 ∨ a = 39672 ∨ a = 39673 ∨ a = 39674 ∨ a = 39675 ∨ a = 39676 ∨ a = 39677 ∨ a = 39678 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target39671]
    exact ⟨move39671, price12470⟩
  · unfold CheckedAddress
    rw [target39672]
    exact ⟨move39672, price12478⟩
  · unfold CheckedAddress
    rw [target39673]
    exact ⟨move39673, price12478⟩
  · unfold CheckedAddress
    rw [target39674]
    exact ⟨move39674, price12479⟩
  · unfold CheckedAddress
    rw [target39675]
    exact ⟨move39675, price12501⟩
  · unfold CheckedAddress
    rw [target39676]
    exact ⟨move39676, price12501⟩
  · unfold CheckedAddress
    rw [target39677]
    exact ⟨move39677, price12506⟩
  · unfold CheckedAddress
    rw [target39678]
    exact ⟨move39678, price12506⟩

end Levine.RankThreeLowCharts.Chart155
