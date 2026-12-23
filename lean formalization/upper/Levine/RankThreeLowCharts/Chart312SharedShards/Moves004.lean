import Levine.RankThreeLowCharts.Chart312SharedShards.Input
import Levine.RankThreeLowCharts.Chart312SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart312SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart312SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart312SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart312SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart312SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart312SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart312SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart312SharedShards.Prices016
import Levine.RankThreeLowCharts.Chart312SharedShards.Prices017
import Levine.RankThreeLowCharts.Chart312SharedShards.Prices019
import Levine.RankThreeLowCharts.Chart312SharedShards.Prices020
import Levine.RankThreeLowCharts.Chart312SharedShards.Prices021
import Levine.RankThreeLowCharts.Chart312SharedShards.Prices022

namespace Levine.RankThreeLowCharts.Chart312
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move61543 : moveTest 61543 = true := by kernel_check_true
private theorem target61543 : target (flat 61543) = 20519 := of_decide_eq_true (by kernel_check_true)

private theorem move61544 : moveTest 61544 = true := by kernel_check_true
private theorem target61544 : target (flat 61544) = 20473 := of_decide_eq_true (by kernel_check_true)

private theorem move61545 : moveTest 61545 = true := by kernel_check_true
private theorem target61545 : target (flat 61545) = 20599 := of_decide_eq_true (by kernel_check_true)

private theorem move61546 : moveTest 61546 = true := by kernel_check_true
private theorem target61546 : target (flat 61546) = 20513 := of_decide_eq_true (by kernel_check_true)

private theorem move61547 : moveTest 61547 = true := by kernel_check_true
private theorem target61547 : target (flat 61547) = 20467 := of_decide_eq_true (by kernel_check_true)

private theorem move61548 : moveTest 61548 = true := by kernel_check_true
private theorem target61548 : target (flat 61548) = 20593 := of_decide_eq_true (by kernel_check_true)

private theorem move61549 : moveTest 61549 = true := by kernel_check_true
private theorem target61549 : target (flat 61549) = 20511 := of_decide_eq_true (by kernel_check_true)

private theorem move61550 : moveTest 61550 = true := by kernel_check_true
private theorem target61550 : target (flat 61550) = 20507 := of_decide_eq_true (by kernel_check_true)

private theorem move61551 : moveTest 61551 = true := by kernel_check_true
private theorem target61551 : target (flat 61551) = 20479 := of_decide_eq_true (by kernel_check_true)

private theorem move61552 : moveTest 61552 = true := by kernel_check_true
private theorem target61552 : target (flat 61552) = 20480 := of_decide_eq_true (by kernel_check_true)

private theorem move61553 : moveTest 61553 = true := by kernel_check_true
private theorem target61553 : target (flat 61553) = 20563 := of_decide_eq_true (by kernel_check_true)

private theorem move61554 : moveTest 61554 = true := by kernel_check_true
private theorem target61554 : target (flat 61554) = 20567 := of_decide_eq_true (by kernel_check_true)

private theorem move61555 : moveTest 61555 = true := by kernel_check_true
private theorem target61555 : target (flat 61555) = 20533 := of_decide_eq_true (by kernel_check_true)

private theorem move61556 : moveTest 61556 = true := by kernel_check_true
private theorem target61556 : target (flat 61556) = 20581 := of_decide_eq_true (by kernel_check_true)

private theorem move61557 : moveTest 61557 = true := by kernel_check_true
private theorem target61557 : target (flat 61557) = 20499 := of_decide_eq_true (by kernel_check_true)

private theorem move61558 : moveTest 61558 = true := by kernel_check_true
private theorem target61558 : target (flat 61558) = 20589 := of_decide_eq_true (by kernel_check_true)

theorem moves4 (a : ℕ) (lo : 61543 ≤ a) (hi : a < 61559) :
    CheckedAddress a := by
  have choice : a = 61543 ∨ a = 61544 ∨ a = 61545 ∨ a = 61546 ∨ a = 61547 ∨ a = 61548 ∨ a = 61549 ∨ a = 61550 ∨ a = 61551 ∨ a = 61552 ∨ a = 61553 ∨ a = 61554 ∨ a = 61555 ∨ a = 61556 ∨ a = 61557 ∨ a = 61558 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target61543]
    exact ⟨move61543, price20519⟩
  · unfold CheckedAddress
    rw [target61544]
    exact ⟨move61544, price20473⟩
  · unfold CheckedAddress
    rw [target61545]
    exact ⟨move61545, price20599⟩
  · unfold CheckedAddress
    rw [target61546]
    exact ⟨move61546, price20513⟩
  · unfold CheckedAddress
    rw [target61547]
    exact ⟨move61547, price20467⟩
  · unfold CheckedAddress
    rw [target61548]
    exact ⟨move61548, price20593⟩
  · unfold CheckedAddress
    rw [target61549]
    exact ⟨move61549, price20511⟩
  · unfold CheckedAddress
    rw [target61550]
    exact ⟨move61550, price20507⟩
  · unfold CheckedAddress
    rw [target61551]
    exact ⟨move61551, price20479⟩
  · unfold CheckedAddress
    rw [target61552]
    exact ⟨move61552, price20480⟩
  · unfold CheckedAddress
    rw [target61553]
    exact ⟨move61553, price20563⟩
  · unfold CheckedAddress
    rw [target61554]
    exact ⟨move61554, price20567⟩
  · unfold CheckedAddress
    rw [target61555]
    exact ⟨move61555, price20533⟩
  · unfold CheckedAddress
    rw [target61556]
    exact ⟨move61556, price20581⟩
  · unfold CheckedAddress
    rw [target61557]
    exact ⟨move61557, price20499⟩
  · unfold CheckedAddress
    rw [target61558]
    exact ⟨move61558, price20589⟩

end Levine.RankThreeLowCharts.Chart312
