import Levine.RankThreeLowCharts.Chart67SharedShards.Input
import Levine.RankThreeLowCharts.Chart67SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart67SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart67SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart67SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart67SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart67SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart67SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart67SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart67SharedShards.Prices015

namespace Levine.RankThreeLowCharts.Chart67
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move27345 : moveTest 27345 = true := by kernel_check_true
private theorem target27345 : target (flat 27345) = 6560 := of_decide_eq_true (by kernel_check_true)

private theorem move27346 : moveTest 27346 = true := by kernel_check_true
private theorem target27346 : target (flat 27346) = 6584 := of_decide_eq_true (by kernel_check_true)

private theorem move27347 : moveTest 27347 = true := by kernel_check_true
private theorem target27347 : target (flat 27347) = 6624 := of_decide_eq_true (by kernel_check_true)

private theorem move27348 : moveTest 27348 = true := by kernel_check_true
private theorem target27348 : target (flat 27348) = 6603 := of_decide_eq_true (by kernel_check_true)

private theorem move27349 : moveTest 27349 = true := by kernel_check_true
private theorem target27349 : target (flat 27349) = 6604 := of_decide_eq_true (by kernel_check_true)

private theorem move27350 : moveTest 27350 = true := by kernel_check_true
private theorem target27350 : target (flat 27350) = 6564 := of_decide_eq_true (by kernel_check_true)

private theorem move27351 : moveTest 27351 = true := by kernel_check_true
private theorem target27351 : target (flat 27351) = 6588 := of_decide_eq_true (by kernel_check_true)

private theorem move27352 : moveTest 27352 = true := by kernel_check_true
private theorem target27352 : target (flat 27352) = 6643 := of_decide_eq_true (by kernel_check_true)

private theorem move27353 : moveTest 27353 = true := by kernel_check_true
private theorem target27353 : target (flat 27353) = 6628 := of_decide_eq_true (by kernel_check_true)

private theorem move27354 : moveTest 27354 = true := by kernel_check_true
private theorem target27354 : target (flat 27354) = 6608 := of_decide_eq_true (by kernel_check_true)

private theorem move27355 : moveTest 27355 = true := by kernel_check_true
private theorem target27355 : target (flat 27355) = 6609 := of_decide_eq_true (by kernel_check_true)

private theorem move27356 : moveTest 27356 = true := by kernel_check_true
private theorem target27356 : target (flat 27356) = 6561 := of_decide_eq_true (by kernel_check_true)

private theorem move27357 : moveTest 27357 = true := by kernel_check_true
private theorem target27357 : target (flat 27357) = 6585 := of_decide_eq_true (by kernel_check_true)

private theorem move27358 : moveTest 27358 = true := by kernel_check_true
private theorem target27358 : target (flat 27358) = 6640 := of_decide_eq_true (by kernel_check_true)

private theorem move27359 : moveTest 27359 = true := by kernel_check_true
private theorem target27359 : target (flat 27359) = 6625 := of_decide_eq_true (by kernel_check_true)

private theorem move27360 : moveTest 27360 = true := by kernel_check_true
private theorem target27360 : target (flat 27360) = 6605 := of_decide_eq_true (by kernel_check_true)

theorem moves0 (a : ℕ) (lo : 27345 ≤ a) (hi : a < 27361) :
    CheckedAddress a := by
  have choice : a = 27345 ∨ a = 27346 ∨ a = 27347 ∨ a = 27348 ∨ a = 27349 ∨ a = 27350 ∨ a = 27351 ∨ a = 27352 ∨ a = 27353 ∨ a = 27354 ∨ a = 27355 ∨ a = 27356 ∨ a = 27357 ∨ a = 27358 ∨ a = 27359 ∨ a = 27360 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target27345]
    exact ⟨move27345, price6560⟩
  · unfold CheckedAddress
    rw [target27346]
    exact ⟨move27346, price6584⟩
  · unfold CheckedAddress
    rw [target27347]
    exact ⟨move27347, price6624⟩
  · unfold CheckedAddress
    rw [target27348]
    exact ⟨move27348, price6603⟩
  · unfold CheckedAddress
    rw [target27349]
    exact ⟨move27349, price6604⟩
  · unfold CheckedAddress
    rw [target27350]
    exact ⟨move27350, price6564⟩
  · unfold CheckedAddress
    rw [target27351]
    exact ⟨move27351, price6588⟩
  · unfold CheckedAddress
    rw [target27352]
    exact ⟨move27352, price6643⟩
  · unfold CheckedAddress
    rw [target27353]
    exact ⟨move27353, price6628⟩
  · unfold CheckedAddress
    rw [target27354]
    exact ⟨move27354, price6608⟩
  · unfold CheckedAddress
    rw [target27355]
    exact ⟨move27355, price6609⟩
  · unfold CheckedAddress
    rw [target27356]
    exact ⟨move27356, price6561⟩
  · unfold CheckedAddress
    rw [target27357]
    exact ⟨move27357, price6585⟩
  · unfold CheckedAddress
    rw [target27358]
    exact ⟨move27358, price6640⟩
  · unfold CheckedAddress
    rw [target27359]
    exact ⟨move27359, price6625⟩
  · unfold CheckedAddress
    rw [target27360]
    exact ⟨move27360, price6605⟩

end Levine.RankThreeLowCharts.Chart67
