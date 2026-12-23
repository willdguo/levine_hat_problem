import Levine.RankThreeLowCharts.Chart312SharedShards.Input
import Levine.RankThreeLowCharts.Chart312SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart312SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart312SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart312SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart312SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart312SharedShards.Prices015
import Levine.RankThreeLowCharts.Chart312SharedShards.Prices017
import Levine.RankThreeLowCharts.Chart312SharedShards.Prices018
import Levine.RankThreeLowCharts.Chart312SharedShards.Prices020
import Levine.RankThreeLowCharts.Chart312SharedShards.Prices021

namespace Levine.RankThreeLowCharts.Chart312
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move61479 : moveTest 61479 = true := by kernel_check_true
private theorem target61479 : target (flat 61479) = 20585 := of_decide_eq_true (by kernel_check_true)

private theorem move61480 : moveTest 61480 = true := by kernel_check_true
private theorem target61480 : target (flat 61480) = 20501 := of_decide_eq_true (by kernel_check_true)

private theorem move61481 : moveTest 61481 = true := by kernel_check_true
private theorem target61481 : target (flat 61481) = 20591 := of_decide_eq_true (by kernel_check_true)

private theorem move61482 : moveTest 61482 = true := by kernel_check_true
private theorem target61482 : target (flat 61482) = 20572 := of_decide_eq_true (by kernel_check_true)

private theorem move61483 : moveTest 61483 = true := by kernel_check_true
private theorem target61483 : target (flat 61483) = 20540 := of_decide_eq_true (by kernel_check_true)

private theorem move61484 : moveTest 61484 = true := by kernel_check_true
private theorem target61484 : target (flat 61484) = 20560 := of_decide_eq_true (by kernel_check_true)

private theorem move61485 : moveTest 61485 = true := by kernel_check_true
private theorem target61485 : target (flat 61485) = 20528 := of_decide_eq_true (by kernel_check_true)

private theorem move61486 : moveTest 61486 = true := by kernel_check_true
private theorem target61486 : target (flat 61486) = 20497 := of_decide_eq_true (by kernel_check_true)

private theorem move61487 : moveTest 61487 = true := by kernel_check_true
private theorem target61487 : target (flat 61487) = 20586 := of_decide_eq_true (by kernel_check_true)

private theorem move61488 : moveTest 61488 = true := by kernel_check_true
private theorem target61488 : target (flat 61488) = 20549 := of_decide_eq_true (by kernel_check_true)

private theorem move61489 : moveTest 61489 = true := by kernel_check_true
private theorem target61489 : target (flat 61489) = 20555 := of_decide_eq_true (by kernel_check_true)

private theorem move61490 : moveTest 61490 = true := by kernel_check_true
private theorem target61490 : target (flat 61490) = 20571 := of_decide_eq_true (by kernel_check_true)

private theorem move61491 : moveTest 61491 = true := by kernel_check_true
private theorem target61491 : target (flat 61491) = 20539 := of_decide_eq_true (by kernel_check_true)

private theorem move61492 : moveTest 61492 = true := by kernel_check_true
private theorem target61492 : target (flat 61492) = 20559 := of_decide_eq_true (by kernel_check_true)

private theorem move61493 : moveTest 61493 = true := by kernel_check_true
private theorem target61493 : target (flat 61493) = 20527 := of_decide_eq_true (by kernel_check_true)

private theorem move61494 : moveTest 61494 = true := by kernel_check_true
private theorem target61494 : target (flat 61494) = 20578 := of_decide_eq_true (by kernel_check_true)

theorem moves0 (a : ℕ) (lo : 61479 ≤ a) (hi : a < 61495) :
    CheckedAddress a := by
  have choice : a = 61479 ∨ a = 61480 ∨ a = 61481 ∨ a = 61482 ∨ a = 61483 ∨ a = 61484 ∨ a = 61485 ∨ a = 61486 ∨ a = 61487 ∨ a = 61488 ∨ a = 61489 ∨ a = 61490 ∨ a = 61491 ∨ a = 61492 ∨ a = 61493 ∨ a = 61494 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target61479]
    exact ⟨move61479, price20585⟩
  · unfold CheckedAddress
    rw [target61480]
    exact ⟨move61480, price20501⟩
  · unfold CheckedAddress
    rw [target61481]
    exact ⟨move61481, price20591⟩
  · unfold CheckedAddress
    rw [target61482]
    exact ⟨move61482, price20572⟩
  · unfold CheckedAddress
    rw [target61483]
    exact ⟨move61483, price20540⟩
  · unfold CheckedAddress
    rw [target61484]
    exact ⟨move61484, price20560⟩
  · unfold CheckedAddress
    rw [target61485]
    exact ⟨move61485, price20528⟩
  · unfold CheckedAddress
    rw [target61486]
    exact ⟨move61486, price20497⟩
  · unfold CheckedAddress
    rw [target61487]
    exact ⟨move61487, price20586⟩
  · unfold CheckedAddress
    rw [target61488]
    exact ⟨move61488, price20549⟩
  · unfold CheckedAddress
    rw [target61489]
    exact ⟨move61489, price20555⟩
  · unfold CheckedAddress
    rw [target61490]
    exact ⟨move61490, price20571⟩
  · unfold CheckedAddress
    rw [target61491]
    exact ⟨move61491, price20539⟩
  · unfold CheckedAddress
    rw [target61492]
    exact ⟨move61492, price20559⟩
  · unfold CheckedAddress
    rw [target61493]
    exact ⟨move61493, price20527⟩
  · unfold CheckedAddress
    rw [target61494]
    exact ⟨move61494, price20578⟩

end Levine.RankThreeLowCharts.Chart312
