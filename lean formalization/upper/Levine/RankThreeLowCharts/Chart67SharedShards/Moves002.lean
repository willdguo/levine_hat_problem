import Levine.RankThreeLowCharts.Chart67SharedShards.Input
import Levine.RankThreeLowCharts.Chart67SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart67SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart67SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart67SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart67SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart67SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart67SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart67SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart67SharedShards.Prices015
import Levine.RankThreeLowCharts.Chart67SharedShards.Prices017

namespace Levine.RankThreeLowCharts.Chart67
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move27377 : moveTest 27377 = true := by kernel_check_true
private theorem target27377 : target (flat 27377) = 6565 := of_decide_eq_true (by kernel_check_true)

private theorem move27378 : moveTest 27378 = true := by kernel_check_true
private theorem target27378 : target (flat 27378) = 6589 := of_decide_eq_true (by kernel_check_true)

private theorem move27379 : moveTest 27379 = true := by kernel_check_true
private theorem target27379 : target (flat 27379) = 6644 := of_decide_eq_true (by kernel_check_true)

private theorem move27380 : moveTest 27380 = true := by kernel_check_true
private theorem target27380 : target (flat 27380) = 6629 := of_decide_eq_true (by kernel_check_true)

private theorem move27381 : moveTest 27381 = true := by kernel_check_true
private theorem target27381 : target (flat 27381) = 6610 := of_decide_eq_true (by kernel_check_true)

private theorem move27382 : moveTest 27382 = true := by kernel_check_true
private theorem target27382 : target (flat 27382) = 6551 := of_decide_eq_true (by kernel_check_true)

private theorem move27383 : moveTest 27383 = true := by kernel_check_true
private theorem target27383 : target (flat 27383) = 6555 := of_decide_eq_true (by kernel_check_true)

private theorem move27384 : moveTest 27384 = true := by kernel_check_true
private theorem target27384 : target (flat 27384) = 6579 := of_decide_eq_true (by kernel_check_true)

private theorem move27385 : moveTest 27385 = true := by kernel_check_true
private theorem target27385 : target (flat 27385) = 6575 := of_decide_eq_true (by kernel_check_true)

private theorem move27386 : moveTest 27386 = true := by kernel_check_true
private theorem target27386 : target (flat 27386) = 6562 := of_decide_eq_true (by kernel_check_true)

private theorem move27387 : moveTest 27387 = true := by kernel_check_true
private theorem target27387 : target (flat 27387) = 6586 := of_decide_eq_true (by kernel_check_true)

private theorem move27388 : moveTest 27388 = true := by kernel_check_true
private theorem target27388 : target (flat 27388) = 6599 := of_decide_eq_true (by kernel_check_true)

private theorem move27389 : moveTest 27389 = true := by kernel_check_true
private theorem target27389 : target (flat 27389) = 6653 := of_decide_eq_true (by kernel_check_true)

private theorem move27390 : moveTest 27390 = true := by kernel_check_true
private theorem target27390 : target (flat 27390) = 6641 := of_decide_eq_true (by kernel_check_true)

private theorem move27391 : moveTest 27391 = true := by kernel_check_true
private theorem target27391 : target (flat 27391) = 6626 := of_decide_eq_true (by kernel_check_true)

private theorem move27392 : moveTest 27392 = true := by kernel_check_true
private theorem target27392 : target (flat 27392) = 6611 := of_decide_eq_true (by kernel_check_true)

theorem moves2 (a : ℕ) (lo : 27377 ≤ a) (hi : a < 27393) :
    CheckedAddress a := by
  have choice : a = 27377 ∨ a = 27378 ∨ a = 27379 ∨ a = 27380 ∨ a = 27381 ∨ a = 27382 ∨ a = 27383 ∨ a = 27384 ∨ a = 27385 ∨ a = 27386 ∨ a = 27387 ∨ a = 27388 ∨ a = 27389 ∨ a = 27390 ∨ a = 27391 ∨ a = 27392 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target27377]
    exact ⟨move27377, price6565⟩
  · unfold CheckedAddress
    rw [target27378]
    exact ⟨move27378, price6589⟩
  · unfold CheckedAddress
    rw [target27379]
    exact ⟨move27379, price6644⟩
  · unfold CheckedAddress
    rw [target27380]
    exact ⟨move27380, price6629⟩
  · unfold CheckedAddress
    rw [target27381]
    exact ⟨move27381, price6610⟩
  · unfold CheckedAddress
    rw [target27382]
    exact ⟨move27382, price6551⟩
  · unfold CheckedAddress
    rw [target27383]
    exact ⟨move27383, price6555⟩
  · unfold CheckedAddress
    rw [target27384]
    exact ⟨move27384, price6579⟩
  · unfold CheckedAddress
    rw [target27385]
    exact ⟨move27385, price6575⟩
  · unfold CheckedAddress
    rw [target27386]
    exact ⟨move27386, price6562⟩
  · unfold CheckedAddress
    rw [target27387]
    exact ⟨move27387, price6586⟩
  · unfold CheckedAddress
    rw [target27388]
    exact ⟨move27388, price6599⟩
  · unfold CheckedAddress
    rw [target27389]
    exact ⟨move27389, price6653⟩
  · unfold CheckedAddress
    rw [target27390]
    exact ⟨move27390, price6641⟩
  · unfold CheckedAddress
    rw [target27391]
    exact ⟨move27391, price6626⟩
  · unfold CheckedAddress
    rw [target27392]
    exact ⟨move27392, price6611⟩

end Levine.RankThreeLowCharts.Chart67
