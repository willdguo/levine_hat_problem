import Levine.RankThreeLowCharts.Chart509SharedShards.Input
import Levine.RankThreeLowCharts.Chart509SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart509SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart509SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart509SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart509SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart509SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart509SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart509SharedShards.Prices009

namespace Levine.RankThreeLowCharts.Chart509
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move80328 : moveTest 80328 = true := by kernel_check_true
private theorem target80328 : target (flat 80328) = 30739 := of_decide_eq_true (by kernel_check_true)

private theorem move80329 : moveTest 80329 = true := by kernel_check_true
private theorem target80329 : target (flat 80329) = 30787 := of_decide_eq_true (by kernel_check_true)

private theorem move80330 : moveTest 80330 = true := by kernel_check_true
private theorem target80330 : target (flat 80330) = 30785 := of_decide_eq_true (by kernel_check_true)

private theorem move80331 : moveTest 80331 = true := by kernel_check_true
private theorem target80331 : target (flat 80331) = 30758 := of_decide_eq_true (by kernel_check_true)

private theorem move80332 : moveTest 80332 = true := by kernel_check_true
private theorem target80332 : target (flat 80332) = 30732 := of_decide_eq_true (by kernel_check_true)

private theorem move80333 : moveTest 80333 = true := by kernel_check_true
private theorem target80333 : target (flat 80333) = 30737 := of_decide_eq_true (by kernel_check_true)

private theorem move80334 : moveTest 80334 = true := by kernel_check_true
private theorem target80334 : target (flat 80334) = 30769 := of_decide_eq_true (by kernel_check_true)

private theorem move80335 : moveTest 80335 = true := by kernel_check_true
private theorem target80335 : target (flat 80335) = 30760 := of_decide_eq_true (by kernel_check_true)

private theorem move80336 : moveTest 80336 = true := by kernel_check_true
private theorem target80336 : target (flat 80336) = 30782 := of_decide_eq_true (by kernel_check_true)

private theorem move80337 : moveTest 80337 = true := by kernel_check_true
private theorem target80337 : target (flat 80337) = 30755 := of_decide_eq_true (by kernel_check_true)

private theorem move80338 : moveTest 80338 = true := by kernel_check_true
private theorem target80338 : target (flat 80338) = 30780 := of_decide_eq_true (by kernel_check_true)

private theorem move80339 : moveTest 80339 = true := by kernel_check_true
private theorem target80339 : target (flat 80339) = 30781 := of_decide_eq_true (by kernel_check_true)

private theorem move80340 : moveTest 80340 = true := by kernel_check_true
private theorem target80340 : target (flat 80340) = 30754 := of_decide_eq_true (by kernel_check_true)

private theorem move80341 : moveTest 80341 = true := by kernel_check_true
private theorem target80341 : target (flat 80341) = 30778 := of_decide_eq_true (by kernel_check_true)

private theorem move80342 : moveTest 80342 = true := by kernel_check_true
private theorem target80342 : target (flat 80342) = 30773 := of_decide_eq_true (by kernel_check_true)

private theorem move80343 : moveTest 80343 = true := by kernel_check_true
private theorem target80343 : target (flat 80343) = 30740 := of_decide_eq_true (by kernel_check_true)

theorem moves7 (a : ℕ) (lo : 80328 ≤ a) (hi : a < 80344) :
    CheckedAddress a := by
  have choice : a = 80328 ∨ a = 80329 ∨ a = 80330 ∨ a = 80331 ∨ a = 80332 ∨ a = 80333 ∨ a = 80334 ∨ a = 80335 ∨ a = 80336 ∨ a = 80337 ∨ a = 80338 ∨ a = 80339 ∨ a = 80340 ∨ a = 80341 ∨ a = 80342 ∨ a = 80343 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target80328]
    exact ⟨move80328, price30739⟩
  · unfold CheckedAddress
    rw [target80329]
    exact ⟨move80329, price30787⟩
  · unfold CheckedAddress
    rw [target80330]
    exact ⟨move80330, price30785⟩
  · unfold CheckedAddress
    rw [target80331]
    exact ⟨move80331, price30758⟩
  · unfold CheckedAddress
    rw [target80332]
    exact ⟨move80332, price30732⟩
  · unfold CheckedAddress
    rw [target80333]
    exact ⟨move80333, price30737⟩
  · unfold CheckedAddress
    rw [target80334]
    exact ⟨move80334, price30769⟩
  · unfold CheckedAddress
    rw [target80335]
    exact ⟨move80335, price30760⟩
  · unfold CheckedAddress
    rw [target80336]
    exact ⟨move80336, price30782⟩
  · unfold CheckedAddress
    rw [target80337]
    exact ⟨move80337, price30755⟩
  · unfold CheckedAddress
    rw [target80338]
    exact ⟨move80338, price30780⟩
  · unfold CheckedAddress
    rw [target80339]
    exact ⟨move80339, price30781⟩
  · unfold CheckedAddress
    rw [target80340]
    exact ⟨move80340, price30754⟩
  · unfold CheckedAddress
    rw [target80341]
    exact ⟨move80341, price30778⟩
  · unfold CheckedAddress
    rw [target80342]
    exact ⟨move80342, price30773⟩
  · unfold CheckedAddress
    rw [target80343]
    exact ⟨move80343, price30740⟩

end Levine.RankThreeLowCharts.Chart509
