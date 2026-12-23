import Levine.RankThreeLowCharts.Chart67SharedShards.Input
import Levine.RankThreeLowCharts.Chart67SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart67SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart67SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart67SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart67SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart67SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart67SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart67SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart67SharedShards.Prices017

namespace Levine.RankThreeLowCharts.Chart67
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move27361 : moveTest 27361 = true := by kernel_check_true
private theorem target27361 : target (flat 27361) = 6550 := of_decide_eq_true (by kernel_check_true)

private theorem move27362 : moveTest 27362 = true := by kernel_check_true
private theorem target27362 : target (flat 27362) = 6554 := of_decide_eq_true (by kernel_check_true)

private theorem move27363 : moveTest 27363 = true := by kernel_check_true
private theorem target27363 : target (flat 27363) = 6578 := of_decide_eq_true (by kernel_check_true)

private theorem move27364 : moveTest 27364 = true := by kernel_check_true
private theorem target27364 : target (flat 27364) = 6574 := of_decide_eq_true (by kernel_check_true)

private theorem move27365 : moveTest 27365 = true := by kernel_check_true
private theorem target27365 : target (flat 27365) = 6558 := of_decide_eq_true (by kernel_check_true)

private theorem move27366 : moveTest 27366 = true := by kernel_check_true
private theorem target27366 : target (flat 27366) = 6582 := of_decide_eq_true (by kernel_check_true)

private theorem move27367 : moveTest 27367 = true := by kernel_check_true
private theorem target27367 : target (flat 27367) = 6598 := of_decide_eq_true (by kernel_check_true)

private theorem move27368 : moveTest 27368 = true := by kernel_check_true
private theorem target27368 : target (flat 27368) = 6652 := of_decide_eq_true (by kernel_check_true)

private theorem move27369 : moveTest 27369 = true := by kernel_check_true
private theorem target27369 : target (flat 27369) = 6638 := of_decide_eq_true (by kernel_check_true)

private theorem move27370 : moveTest 27370 = true := by kernel_check_true
private theorem target27370 : target (flat 27370) = 6622 := of_decide_eq_true (by kernel_check_true)

private theorem move27371 : moveTest 27371 = true := by kernel_check_true
private theorem target27371 : target (flat 27371) = 6606 := of_decide_eq_true (by kernel_check_true)

private theorem move27372 : moveTest 27372 = true := by kernel_check_true
private theorem target27372 : target (flat 27372) = 6559 := of_decide_eq_true (by kernel_check_true)

private theorem move27373 : moveTest 27373 = true := by kernel_check_true
private theorem target27373 : target (flat 27373) = 6583 := of_decide_eq_true (by kernel_check_true)

private theorem move27374 : moveTest 27374 = true := by kernel_check_true
private theorem target27374 : target (flat 27374) = 6639 := of_decide_eq_true (by kernel_check_true)

private theorem move27375 : moveTest 27375 = true := by kernel_check_true
private theorem target27375 : target (flat 27375) = 6623 := of_decide_eq_true (by kernel_check_true)

private theorem move27376 : moveTest 27376 = true := by kernel_check_true
private theorem target27376 : target (flat 27376) = 6602 := of_decide_eq_true (by kernel_check_true)

theorem moves1 (a : ℕ) (lo : 27361 ≤ a) (hi : a < 27377) :
    CheckedAddress a := by
  have choice : a = 27361 ∨ a = 27362 ∨ a = 27363 ∨ a = 27364 ∨ a = 27365 ∨ a = 27366 ∨ a = 27367 ∨ a = 27368 ∨ a = 27369 ∨ a = 27370 ∨ a = 27371 ∨ a = 27372 ∨ a = 27373 ∨ a = 27374 ∨ a = 27375 ∨ a = 27376 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target27361]
    exact ⟨move27361, price6550⟩
  · unfold CheckedAddress
    rw [target27362]
    exact ⟨move27362, price6554⟩
  · unfold CheckedAddress
    rw [target27363]
    exact ⟨move27363, price6578⟩
  · unfold CheckedAddress
    rw [target27364]
    exact ⟨move27364, price6574⟩
  · unfold CheckedAddress
    rw [target27365]
    exact ⟨move27365, price6558⟩
  · unfold CheckedAddress
    rw [target27366]
    exact ⟨move27366, price6582⟩
  · unfold CheckedAddress
    rw [target27367]
    exact ⟨move27367, price6598⟩
  · unfold CheckedAddress
    rw [target27368]
    exact ⟨move27368, price6652⟩
  · unfold CheckedAddress
    rw [target27369]
    exact ⟨move27369, price6638⟩
  · unfold CheckedAddress
    rw [target27370]
    exact ⟨move27370, price6622⟩
  · unfold CheckedAddress
    rw [target27371]
    exact ⟨move27371, price6606⟩
  · unfold CheckedAddress
    rw [target27372]
    exact ⟨move27372, price6559⟩
  · unfold CheckedAddress
    rw [target27373]
    exact ⟨move27373, price6583⟩
  · unfold CheckedAddress
    rw [target27374]
    exact ⟨move27374, price6639⟩
  · unfold CheckedAddress
    rw [target27375]
    exact ⟨move27375, price6623⟩
  · unfold CheckedAddress
    rw [target27376]
    exact ⟨move27376, price6602⟩

end Levine.RankThreeLowCharts.Chart67
