import Levine.RankThreeLowCharts.Chart312SharedShards.Input
import Levine.RankThreeLowCharts.Chart312SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart312SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart312SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart312SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart312SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart312SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart312SharedShards.Prices016
import Levine.RankThreeLowCharts.Chart312SharedShards.Prices018
import Levine.RankThreeLowCharts.Chart312SharedShards.Prices019
import Levine.RankThreeLowCharts.Chart312SharedShards.Prices020

namespace Levine.RankThreeLowCharts.Chart312
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move61591 : moveTest 61591 = true := by kernel_check_true
private theorem target61591 : target (flat 61591) = 20590 := of_decide_eq_true (by kernel_check_true)

private theorem move61592 : moveTest 61592 = true := by kernel_check_true
private theorem target61592 : target (flat 61592) = 20553 := of_decide_eq_true (by kernel_check_true)

private theorem move61593 : moveTest 61593 = true := by kernel_check_true
private theorem target61593 : target (flat 61593) = 20487 := of_decide_eq_true (by kernel_check_true)

private theorem move61594 : moveTest 61594 = true := by kernel_check_true
private theorem target61594 : target (flat 61594) = 20574 := of_decide_eq_true (by kernel_check_true)

private theorem move61595 : moveTest 61595 = true := by kernel_check_true
private theorem target61595 : target (flat 61595) = 20542 := of_decide_eq_true (by kernel_check_true)

private theorem move61596 : moveTest 61596 = true := by kernel_check_true
private theorem target61596 : target (flat 61596) = 20566 := of_decide_eq_true (by kernel_check_true)

private theorem move61597 : moveTest 61597 = true := by kernel_check_true
private theorem target61597 : target (flat 61597) = 20532 := of_decide_eq_true (by kernel_check_true)

private theorem move61598 : moveTest 61598 = true := by kernel_check_true
private theorem target61598 : target (flat 61598) = 20536 := of_decide_eq_true (by kernel_check_true)

private theorem move61599 : moveTest 61599 = true := by kernel_check_true
private theorem target61599 : target (flat 61599) = 20496 := of_decide_eq_true (by kernel_check_true)

private theorem move61600 : moveTest 61600 = true := by kernel_check_true
private theorem target61600 : target (flat 61600) = 20584 := of_decide_eq_true (by kernel_check_true)

private theorem move61601 : moveTest 61601 = true := by kernel_check_true
private theorem target61601 : target (flat 61601) = 20548 := of_decide_eq_true (by kernel_check_true)

private theorem move61602 : moveTest 61602 = true := by kernel_check_true
private theorem target61602 : target (flat 61602) = 20554 := of_decide_eq_true (by kernel_check_true)

private theorem move61603 : moveTest 61603 = true := by kernel_check_true
private theorem target61603 : target (flat 61603) = 20485 := of_decide_eq_true (by kernel_check_true)

private theorem move61604 : moveTest 61604 = true := by kernel_check_true
private theorem target61604 : target (flat 61604) = 20486 := of_decide_eq_true (by kernel_check_true)

private theorem move61605 : moveTest 61605 = true := by kernel_check_true
private theorem target61605 : target (flat 61605) = 20484 := of_decide_eq_true (by kernel_check_true)

private theorem move61606 : moveTest 61606 = true := by kernel_check_true
private theorem target61606 : target (flat 61606) = 20573 := of_decide_eq_true (by kernel_check_true)

theorem moves7 (a : ℕ) (lo : 61591 ≤ a) (hi : a < 61607) :
    CheckedAddress a := by
  have choice : a = 61591 ∨ a = 61592 ∨ a = 61593 ∨ a = 61594 ∨ a = 61595 ∨ a = 61596 ∨ a = 61597 ∨ a = 61598 ∨ a = 61599 ∨ a = 61600 ∨ a = 61601 ∨ a = 61602 ∨ a = 61603 ∨ a = 61604 ∨ a = 61605 ∨ a = 61606 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target61591]
    exact ⟨move61591, price20590⟩
  · unfold CheckedAddress
    rw [target61592]
    exact ⟨move61592, price20553⟩
  · unfold CheckedAddress
    rw [target61593]
    exact ⟨move61593, price20487⟩
  · unfold CheckedAddress
    rw [target61594]
    exact ⟨move61594, price20574⟩
  · unfold CheckedAddress
    rw [target61595]
    exact ⟨move61595, price20542⟩
  · unfold CheckedAddress
    rw [target61596]
    exact ⟨move61596, price20566⟩
  · unfold CheckedAddress
    rw [target61597]
    exact ⟨move61597, price20532⟩
  · unfold CheckedAddress
    rw [target61598]
    exact ⟨move61598, price20536⟩
  · unfold CheckedAddress
    rw [target61599]
    exact ⟨move61599, price20496⟩
  · unfold CheckedAddress
    rw [target61600]
    exact ⟨move61600, price20584⟩
  · unfold CheckedAddress
    rw [target61601]
    exact ⟨move61601, price20548⟩
  · unfold CheckedAddress
    rw [target61602]
    exact ⟨move61602, price20554⟩
  · unfold CheckedAddress
    rw [target61603]
    exact ⟨move61603, price20485⟩
  · unfold CheckedAddress
    rw [target61604]
    exact ⟨move61604, price20486⟩
  · unfold CheckedAddress
    rw [target61605]
    exact ⟨move61605, price20484⟩
  · unfold CheckedAddress
    rw [target61606]
    exact ⟨move61606, price20573⟩

end Levine.RankThreeLowCharts.Chart312
