import Levine.RankThreeLowCharts.Chart73SharedShards.Input
import Levine.RankThreeLowCharts.Chart73SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart73SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart73SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart73SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart73SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart73SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart73SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart73SharedShards.Prices015
import Levine.RankThreeLowCharts.Chart73SharedShards.Prices016

namespace Levine.RankThreeLowCharts.Chart73
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move27591 : moveTest 27591 = true := by kernel_check_true
private theorem target27591 : target (flat 27591) = 6786 := of_decide_eq_true (by kernel_check_true)

private theorem move27592 : moveTest 27592 = true := by kernel_check_true
private theorem target27592 : target (flat 27592) = 6727 := of_decide_eq_true (by kernel_check_true)

private theorem move27593 : moveTest 27593 = true := by kernel_check_true
private theorem target27593 : target (flat 27593) = 6731 := of_decide_eq_true (by kernel_check_true)

private theorem move27594 : moveTest 27594 = true := by kernel_check_true
private theorem target27594 : target (flat 27594) = 6755 := of_decide_eq_true (by kernel_check_true)

private theorem move27595 : moveTest 27595 = true := by kernel_check_true
private theorem target27595 : target (flat 27595) = 6751 := of_decide_eq_true (by kernel_check_true)

private theorem move27596 : moveTest 27596 = true := by kernel_check_true
private theorem target27596 : target (flat 27596) = 6738 := of_decide_eq_true (by kernel_check_true)

private theorem move27597 : moveTest 27597 = true := by kernel_check_true
private theorem target27597 : target (flat 27597) = 6762 := of_decide_eq_true (by kernel_check_true)

private theorem move27598 : moveTest 27598 = true := by kernel_check_true
private theorem target27598 : target (flat 27598) = 6775 := of_decide_eq_true (by kernel_check_true)

private theorem move27599 : moveTest 27599 = true := by kernel_check_true
private theorem target27599 : target (flat 27599) = 6827 := of_decide_eq_true (by kernel_check_true)

private theorem move27600 : moveTest 27600 = true := by kernel_check_true
private theorem target27600 : target (flat 27600) = 6816 := of_decide_eq_true (by kernel_check_true)

private theorem move27601 : moveTest 27601 = true := by kernel_check_true
private theorem target27601 : target (flat 27601) = 6741 := of_decide_eq_true (by kernel_check_true)

private theorem move27602 : moveTest 27602 = true := by kernel_check_true
private theorem target27602 : target (flat 27602) = 6765 := of_decide_eq_true (by kernel_check_true)

private theorem move27603 : moveTest 27603 = true := by kernel_check_true
private theorem target27603 : target (flat 27603) = 6818 := of_decide_eq_true (by kernel_check_true)

private theorem move27604 : moveTest 27604 = true := by kernel_check_true
private theorem target27604 : target (flat 27604) = 6803 := of_decide_eq_true (by kernel_check_true)

private theorem move27605 : moveTest 27605 = true := by kernel_check_true
private theorem target27605 : target (flat 27605) = 6786 := of_decide_eq_true (by kernel_check_true)

private theorem move27606 : moveTest 27606 = true := by kernel_check_true
private theorem target27606 : target (flat 27606) = 6727 := of_decide_eq_true (by kernel_check_true)

theorem moves3 (a : ℕ) (lo : 27591 ≤ a) (hi : a < 27607) :
    CheckedAddress a := by
  have choice : a = 27591 ∨ a = 27592 ∨ a = 27593 ∨ a = 27594 ∨ a = 27595 ∨ a = 27596 ∨ a = 27597 ∨ a = 27598 ∨ a = 27599 ∨ a = 27600 ∨ a = 27601 ∨ a = 27602 ∨ a = 27603 ∨ a = 27604 ∨ a = 27605 ∨ a = 27606 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target27591]
    exact ⟨move27591, price6786⟩
  · unfold CheckedAddress
    rw [target27592]
    exact ⟨move27592, price6727⟩
  · unfold CheckedAddress
    rw [target27593]
    exact ⟨move27593, price6731⟩
  · unfold CheckedAddress
    rw [target27594]
    exact ⟨move27594, price6755⟩
  · unfold CheckedAddress
    rw [target27595]
    exact ⟨move27595, price6751⟩
  · unfold CheckedAddress
    rw [target27596]
    exact ⟨move27596, price6738⟩
  · unfold CheckedAddress
    rw [target27597]
    exact ⟨move27597, price6762⟩
  · unfold CheckedAddress
    rw [target27598]
    exact ⟨move27598, price6775⟩
  · unfold CheckedAddress
    rw [target27599]
    exact ⟨move27599, price6827⟩
  · unfold CheckedAddress
    rw [target27600]
    exact ⟨move27600, price6816⟩
  · unfold CheckedAddress
    rw [target27601]
    exact ⟨move27601, price6741⟩
  · unfold CheckedAddress
    rw [target27602]
    exact ⟨move27602, price6765⟩
  · unfold CheckedAddress
    rw [target27603]
    exact ⟨move27603, price6818⟩
  · unfold CheckedAddress
    rw [target27604]
    exact ⟨move27604, price6803⟩
  · unfold CheckedAddress
    rw [target27605]
    exact ⟨move27605, price6786⟩
  · unfold CheckedAddress
    rw [target27606]
    exact ⟨move27606, price6727⟩

end Levine.RankThreeLowCharts.Chart73
