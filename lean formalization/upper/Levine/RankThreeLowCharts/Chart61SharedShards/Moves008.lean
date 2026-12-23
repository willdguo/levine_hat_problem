import Levine.RankThreeLowCharts.Chart61SharedShards.Input
import Levine.RankThreeLowCharts.Chart61SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart61SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart61SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart61SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart61SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart61SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart61SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart61SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart61SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart61SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart61SharedShards.Prices012

namespace Levine.RankThreeLowCharts.Chart61
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move27321 : moveTest 27321 = true := by kernel_check_true
private theorem target27321 : target (flat 27321) = 6518 := of_decide_eq_true (by kernel_check_true)

private theorem move27322 : moveTest 27322 = true := by kernel_check_true
private theorem target27322 : target (flat 27322) = 6549 := of_decide_eq_true (by kernel_check_true)

private theorem move27323 : moveTest 27323 = true := by kernel_check_true
private theorem target27323 : target (flat 27323) = 6482 := of_decide_eq_true (by kernel_check_true)

private theorem move27324 : moveTest 27324 = true := by kernel_check_true
private theorem target27324 : target (flat 27324) = 6527 := of_decide_eq_true (by kernel_check_true)

private theorem move27325 : moveTest 27325 = true := by kernel_check_true
private theorem target27325 : target (flat 27325) = 6509 := of_decide_eq_true (by kernel_check_true)

private theorem move27326 : moveTest 27326 = true := by kernel_check_true
private theorem target27326 : target (flat 27326) = 6544 := of_decide_eq_true (by kernel_check_true)

private theorem move27327 : moveTest 27327 = true := by kernel_check_true
private theorem target27327 : target (flat 27327) = 6514 := of_decide_eq_true (by kernel_check_true)

private theorem move27328 : moveTest 27328 = true := by kernel_check_true
private theorem target27328 : target (flat 27328) = 6481 := of_decide_eq_true (by kernel_check_true)

private theorem move27329 : moveTest 27329 = true := by kernel_check_true
private theorem target27329 : target (flat 27329) = 6526 := of_decide_eq_true (by kernel_check_true)

private theorem move27330 : moveTest 27330 = true := by kernel_check_true
private theorem target27330 : target (flat 27330) = 6485 := of_decide_eq_true (by kernel_check_true)

private theorem move27331 : moveTest 27331 = true := by kernel_check_true
private theorem target27331 : target (flat 27331) = 6530 := of_decide_eq_true (by kernel_check_true)

private theorem move27332 : moveTest 27332 = true := by kernel_check_true
private theorem target27332 : target (flat 27332) = 6475 := of_decide_eq_true (by kernel_check_true)

private theorem move27333 : moveTest 27333 = true := by kernel_check_true
private theorem target27333 : target (flat 27333) = 6520 := of_decide_eq_true (by kernel_check_true)

private theorem move27334 : moveTest 27334 = true := by kernel_check_true
private theorem target27334 : target (flat 27334) = 6496 := of_decide_eq_true (by kernel_check_true)

private theorem move27335 : moveTest 27335 = true := by kernel_check_true
private theorem target27335 : target (flat 27335) = 6488 := of_decide_eq_true (by kernel_check_true)

private theorem move27336 : moveTest 27336 = true := by kernel_check_true
private theorem target27336 : target (flat 27336) = 6533 := of_decide_eq_true (by kernel_check_true)

theorem moves8 (a : ℕ) (lo : 27321 ≤ a) (hi : a < 27337) :
    CheckedAddress a := by
  have choice : a = 27321 ∨ a = 27322 ∨ a = 27323 ∨ a = 27324 ∨ a = 27325 ∨ a = 27326 ∨ a = 27327 ∨ a = 27328 ∨ a = 27329 ∨ a = 27330 ∨ a = 27331 ∨ a = 27332 ∨ a = 27333 ∨ a = 27334 ∨ a = 27335 ∨ a = 27336 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target27321]
    exact ⟨move27321, price6518⟩
  · unfold CheckedAddress
    rw [target27322]
    exact ⟨move27322, price6549⟩
  · unfold CheckedAddress
    rw [target27323]
    exact ⟨move27323, price6482⟩
  · unfold CheckedAddress
    rw [target27324]
    exact ⟨move27324, price6527⟩
  · unfold CheckedAddress
    rw [target27325]
    exact ⟨move27325, price6509⟩
  · unfold CheckedAddress
    rw [target27326]
    exact ⟨move27326, price6544⟩
  · unfold CheckedAddress
    rw [target27327]
    exact ⟨move27327, price6514⟩
  · unfold CheckedAddress
    rw [target27328]
    exact ⟨move27328, price6481⟩
  · unfold CheckedAddress
    rw [target27329]
    exact ⟨move27329, price6526⟩
  · unfold CheckedAddress
    rw [target27330]
    exact ⟨move27330, price6485⟩
  · unfold CheckedAddress
    rw [target27331]
    exact ⟨move27331, price6530⟩
  · unfold CheckedAddress
    rw [target27332]
    exact ⟨move27332, price6475⟩
  · unfold CheckedAddress
    rw [target27333]
    exact ⟨move27333, price6520⟩
  · unfold CheckedAddress
    rw [target27334]
    exact ⟨move27334, price6496⟩
  · unfold CheckedAddress
    rw [target27335]
    exact ⟨move27335, price6488⟩
  · unfold CheckedAddress
    rw [target27336]
    exact ⟨move27336, price6533⟩

end Levine.RankThreeLowCharts.Chart61
