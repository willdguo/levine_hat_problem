import Levine.RankThreeLowCharts.Chart67SharedShards.Input
import Levine.RankThreeLowCharts.Chart67SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart67SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart67SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart67SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart67SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart67SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart67SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart67SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart67SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart67SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart67SharedShards.Prices015
import Levine.RankThreeLowCharts.Chart67SharedShards.Prices016

namespace Levine.RankThreeLowCharts.Chart67
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move27393 : moveTest 27393 = true := by kernel_check_true
private theorem target27393 : target (flat 27393) = 6563 := of_decide_eq_true (by kernel_check_true)

private theorem move27394 : moveTest 27394 = true := by kernel_check_true
private theorem target27394 : target (flat 27394) = 6587 := of_decide_eq_true (by kernel_check_true)

private theorem move27395 : moveTest 27395 = true := by kernel_check_true
private theorem target27395 : target (flat 27395) = 6642 := of_decide_eq_true (by kernel_check_true)

private theorem move27396 : moveTest 27396 = true := by kernel_check_true
private theorem target27396 : target (flat 27396) = 6627 := of_decide_eq_true (by kernel_check_true)

private theorem move27397 : moveTest 27397 = true := by kernel_check_true
private theorem target27397 : target (flat 27397) = 6607 := of_decide_eq_true (by kernel_check_true)

private theorem move27398 : moveTest 27398 = true := by kernel_check_true
private theorem target27398 : target (flat 27398) = 6568 := of_decide_eq_true (by kernel_check_true)

private theorem move27399 : moveTest 27399 = true := by kernel_check_true
private theorem target27399 : target (flat 27399) = 6592 := of_decide_eq_true (by kernel_check_true)

private theorem move27400 : moveTest 27400 = true := by kernel_check_true
private theorem target27400 : target (flat 27400) = 6632 := of_decide_eq_true (by kernel_check_true)

private theorem move27401 : moveTest 27401 = true := by kernel_check_true
private theorem target27401 : target (flat 27401) = 6613 := of_decide_eq_true (by kernel_check_true)

private theorem move27402 : moveTest 27402 = true := by kernel_check_true
private theorem target27402 : target (flat 27402) = 6614 := of_decide_eq_true (by kernel_check_true)

private theorem move27403 : moveTest 27403 = true := by kernel_check_true
private theorem target27403 : target (flat 27403) = 6572 := of_decide_eq_true (by kernel_check_true)

private theorem move27404 : moveTest 27404 = true := by kernel_check_true
private theorem target27404 : target (flat 27404) = 6596 := of_decide_eq_true (by kernel_check_true)

private theorem move27405 : moveTest 27405 = true := by kernel_check_true
private theorem target27405 : target (flat 27405) = 6650 := of_decide_eq_true (by kernel_check_true)

private theorem move27406 : moveTest 27406 = true := by kernel_check_true
private theorem target27406 : target (flat 27406) = 6636 := of_decide_eq_true (by kernel_check_true)

private theorem move27407 : moveTest 27407 = true := by kernel_check_true
private theorem target27407 : target (flat 27407) = 6618 := of_decide_eq_true (by kernel_check_true)

private theorem move27408 : moveTest 27408 = true := by kernel_check_true
private theorem target27408 : target (flat 27408) = 6619 := of_decide_eq_true (by kernel_check_true)

theorem moves3 (a : ℕ) (lo : 27393 ≤ a) (hi : a < 27409) :
    CheckedAddress a := by
  have choice : a = 27393 ∨ a = 27394 ∨ a = 27395 ∨ a = 27396 ∨ a = 27397 ∨ a = 27398 ∨ a = 27399 ∨ a = 27400 ∨ a = 27401 ∨ a = 27402 ∨ a = 27403 ∨ a = 27404 ∨ a = 27405 ∨ a = 27406 ∨ a = 27407 ∨ a = 27408 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target27393]
    exact ⟨move27393, price6563⟩
  · unfold CheckedAddress
    rw [target27394]
    exact ⟨move27394, price6587⟩
  · unfold CheckedAddress
    rw [target27395]
    exact ⟨move27395, price6642⟩
  · unfold CheckedAddress
    rw [target27396]
    exact ⟨move27396, price6627⟩
  · unfold CheckedAddress
    rw [target27397]
    exact ⟨move27397, price6607⟩
  · unfold CheckedAddress
    rw [target27398]
    exact ⟨move27398, price6568⟩
  · unfold CheckedAddress
    rw [target27399]
    exact ⟨move27399, price6592⟩
  · unfold CheckedAddress
    rw [target27400]
    exact ⟨move27400, price6632⟩
  · unfold CheckedAddress
    rw [target27401]
    exact ⟨move27401, price6613⟩
  · unfold CheckedAddress
    rw [target27402]
    exact ⟨move27402, price6614⟩
  · unfold CheckedAddress
    rw [target27403]
    exact ⟨move27403, price6572⟩
  · unfold CheckedAddress
    rw [target27404]
    exact ⟨move27404, price6596⟩
  · unfold CheckedAddress
    rw [target27405]
    exact ⟨move27405, price6650⟩
  · unfold CheckedAddress
    rw [target27406]
    exact ⟨move27406, price6636⟩
  · unfold CheckedAddress
    rw [target27407]
    exact ⟨move27407, price6618⟩
  · unfold CheckedAddress
    rw [target27408]
    exact ⟨move27408, price6619⟩

end Levine.RankThreeLowCharts.Chart67
